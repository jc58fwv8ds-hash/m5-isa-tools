#!/usr/bin/env python3
"""isaloop: the M5 GPU machine-code probing loop (observation and records only; interpretation stays with the reviewer).

One cycle: take the next queued probe -> build its kernels (a base and variants differing in one thing) -> compile on
this GPU into binary archives -> extract machine code, registers, stack and the metadata words -> diff each variant
against the base -> write probes/<date>-<nnnn>/ (record.json, record.md, kernels.metal, repro.sh) -> update the
ledger and the heartbeat. Facts and estimates are kept apart; the loop writes no estimate beyond what a rule computes.

    isaloop.py seed            make queue.json from the templates (keeps done items)
    isaloop.py run [-n N]      run N probes (default: until the queue is empty), yielding to heavy measurements
    isaloop.py ledger          rebuild PROGRESS.md from the records

Safety (design 2026-11-30): writes only under this directory tree; yields while llama-server / llama-bench /
llama-perplexity / kb harness processes run; stops below MIN_FREE_GB of free disk; keeps no archives (machine code
extracts only), and the probes tree under MAX_PROBES_MB.
"""
import datetime, difflib, hashlib, json, os, shutil, struct, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
ISA = os.path.dirname(HERE)
PROBES = os.path.join(ISA, 'probes')
QUEUE = os.path.join(HERE, 'queue.json')
HEART = os.path.join(HERE, 'heartbeat.txt')
LEDGER_MD = os.path.join(ISA, 'PROGRESS.md')
HARVEST_SRC = os.path.join(ISA, 'calib', 'harvest_all.m')
HARVEST = os.path.join(HERE, 'harvest_all')
AGXMC = os.path.join(ISA, 'agxdis', 'agxmc')   # decoder on the OS GPU compiler (11/30): opcode numbers and lengths
MIN_FREE_GB = float(os.environ.get('ISALOOP_MIN_FREE_GB', '25'))
MAX_PROBES_MB = float(os.environ.get('ISALOOP_MAX_PROBES_MB', '2000'))

sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections, regs_stack   # noqa: E402

# ----------------------------------------------------------------------------------------------- environment

def log(msg):
    line = '%s %s' % (datetime.datetime.now().strftime('%m-%d %H:%M:%S'), msg)
    print(line, flush=True)
    with open(os.path.join(HERE, 'loop.log'), 'a') as f:
        f.write(line + '\n')

def heartbeat(state, probe=''):
    with open(HEART + '.part', 'w') as f:
        f.write('%s %s %s\n' % (datetime.datetime.now().isoformat(timespec='seconds'), state, probe))
    os.replace(HEART + '.part', HEART)

def free_gb():
    st = os.statvfs(os.path.expanduser('~'))
    return st.f_bavail * st.f_frsize / 1e9

def env_snapshot():
    """Swap, free disk and the thermal state as macOS reports it (pmset -g therm), for every record."""
    out = {'free_gb': round(free_gb(), 1)}
    try:
        sw = subprocess.run(['sysctl', '-n', 'vm.swapusage'], capture_output=True, text=True, timeout=5).stdout
        out['swap'] = sw.strip()
    except Exception:
        pass
    try:
        th = subprocess.run(['pmset', '-g', 'therm'], capture_output=True, text=True, timeout=5).stdout
        out['therm'] = ' '.join(l.strip() for l in th.splitlines() if 'CPU_Speed_Limit' in l or 'warning' in l.lower())[:200]
    except Exception:
        pass
    return out

def heavy_running():
    """The command line of a heavy measurement in progress (exact executable names), or None."""
    names = {'llama-server', 'llama-bench', 'llama-perplexity', 'kb', 'appllama-opprof', 'xctrace', 'llama-cli'}
    for line in subprocess.run(['ps', '-axo', 'command'], capture_output=True, text=True).stdout.splitlines():
        exe = line.split(' ')[0].rsplit('/', 1)[-1]
        if exe in names:
            return line[:120]
    return None

def dir_mb(p):
    total = 0
    for root, _, files in os.walk(p):
        for f in files:
            try:
                total += os.path.getsize(os.path.join(root, f))
            except OSError:
                pass
    return total / 1e6

# ----------------------------------------------------------------------------------------------- compile and read

def ensure_harvester():
    if not os.path.exists(HARVEST) or os.path.getmtime(HARVEST) < os.path.getmtime(HARVEST_SRC):
        subprocess.run(['clang', '-fobjc-arc', '-framework', 'Foundation', '-framework', 'Metal', HARVEST_SRC, '-o', HARVEST],
                       check=True)

def meta_words(meta):
    return list(struct.unpack('<%dI' % (len(meta) // 4), meta[:len(meta) // 4 * 4]))

def read_archive(path):
    gpu = gpu_slice(open(path, 'rb').read())
    inner = sections(sections(gpu)[('__TEXT', '__compute')])
    text = inner.get(('__TEXT', '__text'), b'')
    meta = inner.get(('__GPU_METADATA', '__compute'), b'')
    regs, stack = regs_stack(meta)
    # the body: skip the 0x0006 padding run after the first instruction word
    i = 8
    while i + 2 <= len(text) and text[i:i + 2] == b'\x06\x00':
        i += 2
    return {'text': text, 'body': text[i:], 'meta': meta, 'regs': regs, 'stack': stack, 'instrs': decode(text)}

def decode(text):
    """[(offset, opcode, length, operands)] of the whole __text via agxmc; [] if the decoder is missing."""
    if not os.path.exists(AGXMC):
        return []
    import tempfile
    with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as f:
        f.write(text); p = f.name
    try:
        out = subprocess.run([AGXMC, p], capture_output=True, text=True, timeout=120).stdout.splitlines()
    finally:
        os.unlink(p)
    res = []
    for line in out:
        parts = line.split()
        if len(parts) >= 6 and parts[2] == 'op':
            res.append((int(parts[0].rstrip(':'), 16), int(parts[3]), int(parts[5]), ' '.join(parts[6:])))
        elif '<fail' in line:
            res.append((int(parts[0].rstrip(':'), 16), -1, 2, 'undecoded'))
    return res

def word_diff(a, b):
    """16-bit word diff of two machine-code bodies: the spans that differ, as hex."""
    wa = [a[i:i + 2].hex() for i in range(0, len(a) - 1, 2)]
    wb = [b[i:i + 2].hex() for i in range(0, len(b) - 1, 2)]
    sm = difflib.SequenceMatcher(None, wa, wb, autojunk=False)
    spans = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag != 'equal':
            spans.append({'op': tag, 'base_at': i1 * 2, 'base': ' '.join(wa[i1:i2]), 'variant_at': j1 * 2, 'variant': ' '.join(wb[j1:j2])})
    return spans, round(sm.ratio(), 3)

def meta_diff(ma, mb):
    wa, wb = meta_words(ma), meta_words(mb)
    if len(wa) != len(wb):
        return {'size': [len(ma), len(mb)]}
    return {'words': [[i * 4, wa[i], wb[i]] for i in range(len(wa)) if wa[i] != wb[i]][:40]}

# ----------------------------------------------------------------------------------------------- a probe

def run_probe(p):
    day = datetime.date.today().strftime('%Y%m%d')
    n = 1 + max([int(d.split('-')[1]) for d in os.listdir(PROBES) if d.startswith(day + '-')] or [0])
    pid = '%s-%04d' % (day, n)
    out = os.path.join(PROBES, pid)
    tmp = out + '.part'
    shutil.rmtree(tmp, ignore_errors=True)
    os.makedirs(tmp)
    src = p['header'] + '\n' + '\n'.join(k['src'] for k in p['kernels']) + '\n'
    with open(os.path.join(tmp, 'kernels.metal'), 'w') as f:
        f.write(src)
    arch = os.path.join(tmp, 'archives')
    os.makedirs(arch)
    t0 = time.time()
    r = subprocess.run([HARVEST, os.path.join(tmp, 'kernels.metal'), arch], capture_output=True, text=True, timeout=600)
    rec = {'id': pid, 'item': p['item'], 'family': p['family'], 'target': p['target'], 'hypothesis': p['hypothesis'],
           'how': p['how'], 'time': datetime.datetime.now().isoformat(timespec='seconds'), 'env': env_snapshot(),
           'compile_sec': round(time.time() - t0, 2), 'kernels': {}, 'diffs': {}, 'facts': [], 'estimates': [],
           'next': p.get('next', [])}
    if r.returncode != 0 or not os.listdir(arch):
        rec['facts'].append('compile failed: ' + (r.stderr or r.stdout)[-800:])
    else:
        got = {}
        for k in p['kernels']:
            fn = os.path.join(arch, k['name'] + '.bin')
            if not os.path.exists(fn):
                rec['facts'].append('%s: no archive' % k['name'])
                continue
            d = read_archive(fn)
            got[k['name']] = d
            rec['kernels'][k['name']] = {'role': k['role'], 'code_bytes': len(d['text']), 'body_bytes': len(d['body']),
                                         'regs': d['regs'], 'stack': d['stack'], 'meta_bytes': len(d['meta']),
                                         'body_hex': d['body'].hex() if len(d['body']) <= 4096 else None,
                                         'body_sha1': hashlib.sha1(d['body']).hexdigest()[:12],
                                         'instrs': [[o, op, ln, ops] for o, op, ln, ops in d['instrs']]}
        base = next((k['name'] for k in p['kernels'] if k['role'] == 'base'), None)
        for k in p['kernels']:
            if k['role'] == 'base' or k['name'] not in got or base not in got:
                continue
            spans, ratio = word_diff(got[base]['body'], got[k['name']]['body'])
            rec['diffs'][k['name']] = {'similarity': ratio, 'spans': spans[:24], 'n_spans': len(spans),
                                       'meta': meta_diff(got[base]['meta'], got[k['name']]['meta'])}
            import collections
            cb = collections.Counter(op for _, op, _, _ in got[base]['instrs'] if op != 14404)
            cv = collections.Counter(op for _, op, _, _ in got[k['name']]['instrs'] if op != 14404)
            rec['diffs'][k['name']]['opcodes_added'] = sorted((cv - cb).elements())
            rec['diffs'][k['name']]['opcodes_removed'] = sorted((cb - cv).elements())
            kb, kv = rec['kernels'][base], rec['kernels'][k['name']]
            rec['facts'].append('%s vs %s: body %d -> %d bytes, %d differing spans, regs %s -> %s, stack %s -> %s%s' % (
                k['name'], base, kb['body_bytes'], kv['body_bytes'], len(spans), kb['regs'], kv['regs'], kb['stack'], kv['stack'],
                ', identical machine code' if got[base]['body'] == got[k['name']]['body'] else '') +
                '; opcodes added %s removed %s' % (rec['diffs'][k['name']]['opcodes_added'], rec['diffs'][k['name']]['opcodes_removed']))
    shutil.rmtree(arch, ignore_errors=True)   # archives are rebuilt by repro.sh; only extracts are kept
    with open(os.path.join(tmp, 'repro.sh'), 'w') as f:
        f.write('#!/bin/zsh\n# rebuilds the archives of this probe and prints what agxdump reads (run from anywhere)\n'
                'set -e; D=${0:a:h}; ISA=${D:h:h}\nmkdir -p $D/archives\n$ISA/loop/harvest_all $D/kernels.metal $D/archives\n'
                'python3 $ISA/agxdump.py $D/archives/*.bin\n')
    os.chmod(os.path.join(tmp, 'repro.sh'), 0o755)
    with open(os.path.join(tmp, 'record.json'), 'w') as f:
        json.dump(rec, f, ensure_ascii=False, indent=1)
    with open(os.path.join(tmp, 'record.md'), 'w') as f:
        f.write(render_md(rec))
    os.replace(tmp, out)   # a probe appears whole or not at all
    return pid, rec

def render_md(rec):
    L = ['# %s  %s' % (rec['id'], rec['item']), '',
         '- 日時: %s' % rec['time'], '- 系統: %s / 対象: %s' % (rec['family'], rec['target']),
         '- 仮説: %s' % rec['hypothesis'], '- 変種の作り方: %s' % rec['how'],
         '- 環境: %s' % json.dumps(rec['env'], ensure_ascii=False), '', '## カーネル', '',
         '| 名前 | 役 | 本体バイト | レジスタ | スタック |', '|---|---|---|---|---|']
    for n, k in rec['kernels'].items():
        L.append('| %s | %s | %d | %s | %s |' % (n, k['role'], k['body_bytes'], k['regs'], k['stack']))
    L += ['', '## 機械語の差分（16ビット語単位）', '']
    for n, d in rec['diffs'].items():
        L.append('### %s（類似度 %.3f、差分 %d 箇所）' % (n, d['similarity'], d['n_spans']))
        for s in d['spans'][:8]:
            L.append('- %s @%d: `%s` → `%s`' % (s['op'], s['base_at'], s['base'] or '-', s['variant'] or '-'))
        if 'opcodes_added' in d:
            L.append('- 増えた命令（番号）: %s / 減った命令: %s' % (d['opcodes_added'] or '-', d['opcodes_removed'] or '-'))
        if d['meta'].get('words'):
            L.append('- メタデータの変わった語: ' + ', '.join('@%d %d→%d' % tuple(w) for w in d['meta']['words'][:10]))
        L.append('')
    L += ['## 観測事実', ''] + ['- ' + x for x in rec['facts']] + ['', '## 推定', '']
    L += ['- ' + x for x in rec['estimates']] or ['- なし（ループは解釈しない）']
    L += ['', '## 次の候補', ''] + (['- ' + x for x in rec['next']] or ['- なし']) + ['', '再現: `./repro.sh`', '']
    return '\n'.join(L)

# ----------------------------------------------------------------------------------------------- queue and ledger

def load_queue():
    return json.load(open(QUEUE)) if os.path.exists(QUEUE) else []

def save_queue(q):
    with open(QUEUE + '.part', 'w') as f:
        json.dump(q, f, ensure_ascii=False, indent=1)
    os.replace(QUEUE + '.part', QUEUE)

def ledger():
    items = {}
    for p in load_queue():
        items.setdefault(p['item'], {'family': p['family'], 'status': '未着手', 'probes': []})
    for d in sorted(os.listdir(PROBES)):
        fn = os.path.join(PROBES, d, 'record.json')
        if not os.path.exists(fn):
            continue
        r = json.load(open(fn))
        it = items.setdefault(r['item'], {'family': r['family'], 'status': '未着手', 'probes': []})
        it['probes'].append(d)
        ok = r['kernels'] and not any(f.startswith('compile failed') for f in r['facts'])
        if ok and it['status'] == '未着手':
            it['status'] = '観測済み'
    confirmed = os.path.join(HERE, 'confirmed.json')   # written by the reviewer only
    for k in (json.load(open(confirmed)) if os.path.exists(confirmed) else []):
        if k in items:
            items[k]['status'] = '確定'
    n = len(items)
    obs = sum(1 for v in items.values() if v['status'] != '未着手')
    conf = sum(1 for v in items.values() if v['status'] == '確定')
    L = ['# M5 機械語解析 台帳（isaloop が自動生成、手で書き換えない）', '',
         '更新: %s。項目 %d、観測済み以上 %d（%.0f%%）、確定 %d（%.0f%%）。' % (
             datetime.datetime.now().isoformat(timespec='seconds'), n, obs, 100 * obs / max(n, 1), conf, 100 * conf / max(n, 1)),
         '「確定」はレビュー側が loop/confirmed.json に書いた項目だけ。ループは「観測済み」までしか付けない。', '',
         '| 系統 | 項目 | 状態 | 記録 |', '|---|---|---|---|']
    for k, v in sorted(items.items(), key=lambda kv: (kv[1]['family'], kv[0])):
        L.append('| %s | %s | %s | %s |' % (v['family'], k, v['status'], ', '.join(v['probes'][-3:])))
    L = L[:4] + scope_lines(items) + [''] + L[4:]
    with open(LEDGER_MD + '.part', 'w') as f:
        f.write('\n'.join(L) + '\n')
    os.replace(LEDGER_MD + '.part', LEDGER_MD)


def scope_lines(items):
    """The four completion scopes (2026-11-30): denominators and coverage, from the files that hold them."""
    L = ['## 完了条件の範囲別の被覆率', '', '| 範囲 | 母数 | 確定 | 推定を含む | 出典 |', '|---|---|---|---|---|']
    table = {}
    tp = os.path.join(ISA, 'opcodes_g17.json')
    if os.path.exists(tp):
        table = {t['opcode']: t['status'] for t in json.load(open(tp))}
    conf = {k for k, v in table.items() if v == 'confirmed'}
    inv = os.path.join(ISA, 'prod', 'inventory.json')
    if os.path.exists(inv):
        ops = {o['opcode']: o['static_count'] for o in json.load(open(inv))['opcodes']}
        tot = sum(ops.values())
        L.append('| ①a 本番層（本番で現れる命令番号） | %d 種（出現 %d） | %d 種（%.0f%%）・出現 %.0f%% | %d 種（%.0f%%） | prod/INVENTORY.md |' % (
            len(ops), tot, len(conf & set(ops)), 100 * len(conf & set(ops)) / len(ops), 100 * sum(ops[k] for k in conf if k in ops) / tot,
            len(set(table) & set(ops)), 100 * len(set(table) & set(ops)) / len(ops)))
    dec = os.path.join(ISA, 'agxdis', 'map', 'g17_decoder_opcodes.json')
    if os.path.exists(dec):
        d = json.load(open(dec))
        L.append('| ①b 解読器側（G17 で解読できる命令番号、neigh で飽和: 12-02 以降増えず） | %d 種（全命令記述 17,649） | %d 種 | %d 種 | agxdis/map/ |' % (
            len(d), len(conf & {int(k) for k in d}), len(set(table) & {int(k) for k in d})))
    s2 = os.path.join(HERE, 'scope2.json')
    if os.path.exists(s2):
        for fam in json.load(open(s2)):
            L.append('| ② %s | %d | %d | %d | %s |' % (fam['name'], len(fam['members']), sum(1 for m in fam['members'] if m in conf or m in fam.get('confirmed', []) or str(m) in items and items[str(m)]['status'] == '確定'),
                     sum(1 for m in fam['members'] if m in table or str(m) in fam.get('meaning', {})), fam['source']))
    n = len(items); obs = sum(1 for v in items.values() if v['status'] != '未着手'); cf = sum(1 for v in items.values() if v['status'] == '確定')
    L.append('| ③ 現行キュー | %d 項目 | %d（%.0f%%） | 観測済み以上 %d（%.0f%%） | 下の表 |' % (n, cf, 100 * cf / max(n, 1), obs, 100 * obs / max(n, 1)))
    s4 = os.path.join(HERE, 'scope4.json')
    if os.path.exists(s4):
        s4d = json.load(open(s4)); n4 = sum(1 for x in s4d if x.get('status') == '観測済み')
        L.append('| ④ ランタイム層 | %d 項目 | 実測（検証済み）%d | | runtime/records, loop/scope4.json |' % (len(s4d), n4))
    else:
        L.append('| ④ ランタイム層 | 未作成（実行を伴う測定の道具が要る） | | | loop/scope4.json |')
    return L

def run(n_max=None):
    ensure_harvester()
    done = 0
    while n_max is None or done < n_max:
        q = load_queue()
        nxt = next((p for p in q if not p.get('done')), None)
        if nxt is None:
            heartbeat('idle-queue-empty'); log('queue empty'); break
        if free_gb() < MIN_FREE_GB:
            heartbeat('stopped-disk'); log('stopped: free disk %.1f GB < %.0f' % (free_gb(), MIN_FREE_GB)); break
        if dir_mb(PROBES) > MAX_PROBES_MB:
            heartbeat('stopped-probes-size'); log('stopped: probes tree over %.0f MB' % MAX_PROBES_MB); break
        h = heavy_running()
        if h:
            heartbeat('yield', h); log('yield to: ' + h); time.sleep(60); continue
        heartbeat('running', nxt['key'])
        try:
            pid, rec = run_probe(nxt)
            log('%s %s: %s' % (pid, nxt['key'], '; '.join(rec['facts'])[:300]))
            nxt['done'] = pid
        except Exception as e:   # a failed probe is recorded in the queue and skipped, the loop goes on
            log('%s failed: %r' % (nxt['key'], e)); nxt['done'] = 'error: %r' % e
        q = load_queue()
        for p in q:
            if p['key'] == nxt['key']:
                p['done'] = nxt['done']
        save_queue(q)
        ledger()
        done += 1
    heartbeat('stopped' if n_max else 'idle')

if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'run'
    if cmd == 'seed':
        from seed import seed
        old = {p['key']: p for p in load_queue()}
        q = seed()
        for p in q:
            if p['key'] in old and old[p['key']].get('done'):
                p['done'] = old[p['key']]['done']
        save_queue(q); ledger(); print('queue', len(q), 'probes;', sum(1 for p in q if p.get('done')), 'done')
    elif cmd == 'run':
        n = int(sys.argv[sys.argv.index('-n') + 1]) if '-n' in sys.argv else None
        run(n)
    elif cmd == 'ledger':
        ledger()
    elif cmd == 'requeue-all':   # 11/30: decoder added; probes run again so every record carries instruction lists
        q = load_queue()
        for p in q:
            p.pop('done', None)
        save_queue(q); print('requeued', len(q))
