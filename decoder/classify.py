#!/usr/bin/env python3
"""Scope 1b: classify every opcode the G17 decoder knows (agxdis/map/g17_decoder_opcodes.json, from the neigh sweep)
as production (in the production pipelines, prod/inventory.json), compiler-emittable (in any pipeline compiled here:
probes, review batches, the copied ggml kernels, OS libraries: sweep/*/*/ops.json, prod/cur/bin), or decoder-only.
Writes decoder/classes.json and decoder/CLASSES.md."""
import collections, glob, json, os, subprocess, sys, tempfile
ISA = os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0, ISA)
from agxdump import gpu_slice, sections
dec = {int(k): v for k, v in json.load(open(os.path.join(ISA, 'agxdis/map/g17_decoder_opcodes.json'))).items()}
table = {t['opcode']: t for t in json.load(open(os.path.join(ISA, 'opcodes_g17.json')))}
prod = {o['opcode']: o['static_count'] for o in json.load(open(os.path.join(ISA, 'prod/inventory.json')))['opcodes']}
src = collections.defaultdict(collections.Counter)   # opcode -> source -> count
ex = {}
def agx(b):
    with tempfile.NamedTemporaryFile(suffix='.text', delete=False) as t: t.write(b); p = t.name
    out = subprocess.run([os.path.join(ISA, 'agxdis', 'agxmc'), p], capture_output=True, text=True).stdout.splitlines(); os.unlink(p)
    c = collections.Counter(int(l.split()[3]) for l in out if len(l.split()) > 3 and l.split()[2] == 'op'); c.pop(14404, None); return c
# probes (isaloop records)
for f in glob.glob(os.path.join(ISA, 'probes/*/record.json')):
    r = json.load(open(f))
    for role, k in r.get('kernels', {}).items():
        if k.get('body_hex'):
            for o, n in agx(bytes.fromhex(k['body_hex'])).items(): src[o]['probes'] += n; ex.setdefault(o, 'probe ' + r['item'])
# review batches (added opcodes only)
for name, v in json.load(open(os.path.join(ISA, 'review/results.json'))).items():
    for var, ops in v.get('added', {}).items():
        for o in ops: src[o]['review'] += 1; ex.setdefault(o, 'review %s %s' % (name, var))
# sweeps
for f in glob.glob(os.path.join(ISA, 'sweep/*/*/ops.json')):
    lib = '/'.join(f.split('/')[-3:-1]); d = json.load(open(f))
    for o, (n, nk, e) in d['ops'].items(): src[int(o)][lib] += n; ex.setdefault(int(o), '%s %s' % (lib, e))
# rebuilt current kernels
for f in glob.glob(os.path.join(ISA, 'prod/cur/bin/*.bin')):
    inner = sections(sections(gpu_slice(open(f, 'rb').read()))[('__TEXT', '__compute')])
    for o, n in agx(inner[('__TEXT', '__text')]).items(): src[o]['prod/cur'] += n
# 12-07 work: targeted probes, matrix-unit probes, grid sweeps, rebuilt production kernels with line tables
seen_bins = set()
for f in sorted(glob.glob(os.path.join(ISA, 'supervision/work/**/*.bin'), recursive=True)):
    try:
        data = open(f, 'rb').read(); h = hash(data)
        if h in seen_bins: continue
        seen_bins.add(h)
        inner = sections(sections(gpu_slice(data))[('__TEXT', '__compute')])
        lab = 'work/' + f.split('supervision/work/')[1].split('/')[0]
        for o, n in agx(inner[('__TEXT', '__text')]).items(): src[o][lab] += n; ex.setdefault(o, lab + ' ' + os.path.basename(f))
    except Exception:
        pass
compiled = set(src) | set(prod)
cls = {}
for o in sorted(set(dec) | compiled):
    c = 'production' if o in prod else 'compiler' if o in compiled else 'decoder-only'
    cls[o] = {'class': c, 'in_decoder': o in dec, 'prod_count': prod.get(o, 0), 'sources': dict(src.get(o, {})),
              'example': ex.get(o, ''), 'status': table[o]['status'] if o in table else 'unknown', 'meaning': table[o]['meaning'] if o in table else ''}
json.dump({str(k): v for k, v in cls.items()}, open(os.path.join(ISA, 'decoder/classes.json'), 'w'), indent=0)
n = collections.Counter(v['class'] for v in cls.values())
nd = collections.Counter(v['class'] for o, v in cls.items() if v['in_decoder'])
notdec = [o for o, v in cls.items() if not v['in_decoder']]
libs = collections.Counter(s for v in cls.values() if v['class'] == 'compiler' for s in v['sources'])
first = collections.Counter()
for o, v in cls.items():
    if v['class'] == 'compiler':
        s = [k for k in v['sources'] if not k.startswith('sys/')]
        first['ggml・実験で出る' if s else 'OS ライブラリでだけ出る'] += 1
L = ['# 範囲①b 解読器側の分類', '',
     '解読器が知る命令番号 %d 種（neigh 掃引で飽和）。コンパイル済みの出力で見た番号は合計 %d 種。' % (len(dec), len(compiled)), '',
     '| 分類 | 種類（解読器の中） | 説明 |', '|---|---|---|',
     '| 本番 | %d | appllama 本番のパイプライン 151 本に現れる |' % nd['production'],
     '| コンパイラが出しうる | %d | 本番には無いが、ここでコンパイルしたもの（実験・ggml 全カーネル・OS のライブラリ）に現れる |' % nd['compiler'],
     '| 解読器でだけ読める | %d | どのコンパイル出力にも現れない（グラフィックス・別段階の命令、未使用の符号化を含む見込み） |' % nd['decoder-only'], '',
     'コンパイラが出しうる %d 種の内訳：%s。' % (nd['compiler'], '、'.join('%s %d' % kv for kv in first.items())),
     'コンパイル出力に現れたのに解読器の表に無い番号：%d 種 %s。' % (len(notdec), notdec[:20]), '',
     '出典ごとの番号数（コンパイラが出しうる分類のうち、その出典に現れたもの）：' + '、'.join('%s %d' % kv for kv in libs.most_common()), '']
L += ['## コンパイラが出しうる番号（出現数の多い順、上位 60）', '', '| 番号 | 出現数 | 出典 | 例 | 状態 | 意味 |', '|---|---|---|---|---|---|']
comp = sorted((o for o, v in cls.items() if v['class'] == 'compiler'), key=lambda o: -sum(cls[o]['sources'].values()))
for o in comp[:60]:
    v = cls[o]; L.append('| %d | %d | %s | %s | %s | %s |' % (o, sum(v['sources'].values()), ','.join(sorted(v['sources']))[:60], v['example'][:50], v['status'], v['meaning'][:60]))
open(os.path.join(ISA, 'decoder/CLASSES.md'), 'w').write('\n'.join(L) + '\n')
print(dict(nd), 'compiled', len(compiled), 'not in decoder', len(notdec), dict(first))
