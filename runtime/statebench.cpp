// statebench: scope 4 engine/state_save_restore. For each prompt length N: decode N tokens, then time
//   seq_get_size / seq_get_data (to RAM) / seq_save_file (to disk) / seq_set_data (RAM -> context) / seq_load_file,
// and compare with recomputing the prompt. Correctness: the logits of one more token after a restore against the
// logits after the original prompt (max |diff|). One JSON object on stdout.
//   statebench MODEL N[,N...] [DIR]      DIR: where the state file goes (default the scratch folder given by TMPDIR)
#include "llama.h"
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>
static double now_ms() { return std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now().time_since_epoch()).count(); }
static void quiet(ggml_log_level, const char *, void *) {}
static bool decode(llama_context * ctx, const std::vector<llama_token> & t, int pos0) {
    const int nb = llama_n_batch(ctx);
    for (int i = 0; i < (int) t.size(); i += nb) {
        const int n = std::min(nb, (int) t.size() - i);
        llama_batch b = llama_batch_init(n, 0, 1);
        for (int k = 0; k < n; k++) { b.token[k] = t[i + k]; b.pos[k] = pos0 + i + k; b.n_seq_id[k] = 1; b.seq_id[k][0] = 0; b.logits[k] = (i + k == (int) t.size() - 1); }
        b.n_tokens = n; const int rc = llama_decode(ctx, b); llama_batch_free(b); if (rc) return false;
    }
    return true;
}
int main(int argc, char ** argv) {
    if (argc < 3) { fprintf(stderr, "usage: statebench MODEL N[,N...] [DIR]\n"); return 1; }
    llama_log_set(quiet, nullptr); llama_backend_init();
    std::vector<int> Ns; for (char * s = strtok(argv[2], ","); s; s = strtok(nullptr, ",")) Ns.push_back(atoi(s));
    const std::string dir = argc > 3 ? argv[3] : (getenv("TMPDIR") ? getenv("TMPDIR") : "/tmp");
    int nmax = 0; for (int n : Ns) nmax = std::max(nmax, n);
    llama_model_params mp = llama_model_default_params(); mp.n_gpu_layers = 99;
    double t0 = now_ms(); llama_model * model = llama_model_load_from_file(argv[1], mp); if (!model) { fprintf(stderr, "load failed\n"); return 1; }
    const double load_ms = now_ms() - t0;
    llama_context_params cp = llama_context_default_params(); cp.n_ctx = nmax + 64; cp.n_batch = 512; cp.n_ubatch = 512;
    cp.flash_attn_type = LLAMA_FLASH_ATTN_TYPE_ENABLED;
    llama_context * ctx = llama_init_from_model(model, cp); if (!ctx) { fprintf(stderr, "context failed\n"); return 1; }
    const llama_vocab * voc = llama_model_get_vocab(model); const int nv = llama_vocab_n_tokens(voc);
    std::string js = "{\"cmd\":\"statebench\",\"model\":\"" + std::string(strrchr(argv[1], '/') ? strrchr(argv[1], '/') + 1 : argv[1]) +
                     "\",\"load_ms\":" + std::to_string(load_ms) + ",\"n_ctx\":" + std::to_string(cp.n_ctx) + ",\"runs\":[";
    srand(1234);
    for (size_t r = 0; r < Ns.size(); r++) {
        const int N = Ns[r]; std::vector<llama_token> t(N); for (auto & x : t) x = 100 + rand() % (nv - 200);
        const llama_token nxt = 100 + rand() % (nv - 200);
        llama_memory_t mem = llama_get_memory(ctx);
        // warm-up and reference: prompt, then one more token
        llama_memory_clear(mem, true); decode(ctx, t, 0);
        llama_memory_clear(mem, true); double a = now_ms(); decode(ctx, t, 0); llama_synchronize(ctx); const double recompute_ms = now_ms() - a;
        a = now_ms(); const size_t sz = llama_state_seq_get_size(ctx, 0); const double size_ms = now_ms() - a;
        std::vector<uint8_t> buf(sz);
        a = now_ms(); const size_t got = llama_state_seq_get_data(ctx, buf.data(), buf.size(), 0); const double get_ms = now_ms() - a;
        const std::string path = dir + "/statebench_" + std::to_string(N) + ".bin";
        a = now_ms(); const size_t saved = llama_state_seq_save_file(ctx, path.c_str(), 0, t.data(), t.size()); const double save_ms = now_ms() - a;
        decode(ctx, {nxt}, N); std::vector<float> ref(llama_get_logits_ith(ctx, -1), llama_get_logits_ith(ctx, -1) + nv);
        // restore from RAM
        llama_memory_clear(mem, true);
        a = now_ms(); const size_t set = llama_state_seq_set_data(ctx, buf.data(), got, 0); llama_synchronize(ctx); const double set_ms = now_ms() - a;
        decode(ctx, {nxt}, N); float d1 = 0; { const float * l = llama_get_logits_ith(ctx, -1); for (int i = 0; i < nv; i++) d1 = std::max(d1, std::fabs(l[i] - ref[i])); }
        // restore from disk
        llama_memory_clear(mem, true); std::vector<llama_token> back(N + 8); size_t nb = 0;
        a = now_ms(); const size_t loaded = llama_state_seq_load_file(ctx, path.c_str(), 0, back.data(), back.size(), &nb); llama_synchronize(ctx); const double load_file_ms = now_ms() - a;
        decode(ctx, {nxt}, N); float d2 = 0; { const float * l = llama_get_logits_ith(ctx, -1); for (int i = 0; i < nv; i++) d2 = std::max(d2, std::fabs(l[i] - ref[i])); }
        remove(path.c_str());
        char line[1024];
        snprintf(line, sizeof line, "%s{\"n\":%d,\"state_bytes\":%zu,\"file_bytes\":%zu,\"recompute_ms\":%.3f,\"get_size_ms\":%.3f,\"get_data_ms\":%.3f,"
                 "\"save_file_ms\":%.3f,\"set_data_ms\":%.3f,\"load_file_ms\":%.3f,\"set_ok\":%d,\"load_ok\":%d,\"tokens_back\":%zu,"
                 "\"max_abs_logit_diff_ram\":%.6g,\"max_abs_logit_diff_disk\":%.6g}",
                 r ? "," : "", N, sz, saved, recompute_ms, size_ms, get_ms, save_ms, set_ms, load_file_ms, set == got, loaded > 0, nb, d1, d2);
        js += line;
    }
    js += "]}"; printf("%s\n", js.c_str());
    llama_free(ctx); llama_model_free(model); llama_backend_free(); return 0;
}
