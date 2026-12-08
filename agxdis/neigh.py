#!/usr/bin/env python3
"""Supervisor-side neighborhood exploration for the G17 decoder map (added 2026-11-30 at the PA session's request).
Saturates the decoder-side denominator two ways, GPU-free, in bounded chunks:
  seed:   enumerate instruction prefixes (first 3 bytes) with random tails, harvest one example encoding per opcode
  expand: flip each bit of every harvested example (within its length + 1 byte); new opcodes join the frontier
State lives in neigh/state.json; every run appends one summary line to neigh/neigh.log and stops within its budget."""
import json, os, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
DIR = os.path.join(HERE, 'neigh')
STATE = os.path.join(DIR, 'state.json')
LOG = os.path.join(DIR, 'neigh.log')
FUZZ = os.path.join(HERE, 'fuzzdec.py')
SEED_N = 2000000          # seed candidates per run
EXPAND_SEEDS = 8000       # frontier encodings expanded per run (x up to 128 neighbors)
NPREFIX = 1 << 24

def log(msg):
    line = '%s %s' % (time.strftime('%Y-%m-%dT%H:%M:%S'), msg)
    with open(LOG, 'a') as f:
        f.write(line + '\n')
    print(line)

def load():
    if os.path.exists(STATE):
        with open(STATE) as f:
            return json.load(f)
    return {'next_prefix': 0, 'passes': 0, 'seeded': 0, 'expanded': 0,
            'found': {}, 'examples': {}, 'frontier': []}

def save(st):
    tmp = STATE + '.tmp'
    with open(tmp, 'w') as f:
        json.dump(st, f)
    os.replace(tmp, STATE)

def decode(cands):
    """cands: list of 16-byte bytes. Returns list of (opcode:int|None, length:int) aligned with cands."""
    binp = os.path.join(DIR, 'tmp.bin'); tsvp = os.path.join(DIR, 'tmp.tsv')
    with open(binp, 'wb') as f:
        for c in cands:
            f.write(c)
    subprocess.run([sys.executable, FUZZ, binp, tsvp], capture_output=True, text=True)
    res = [(None, 0)] * len(cands)
    with open(tsvp) as f:
        for line in f:
            p = line.split()
            if len(p) != 3:
                continue
            i = int(p[0])
            if p[1] in ('-', 'abort'):
                res[i] = (None, 0)
            else:
                res[i] = (int(p[1]), int(p[2]))
    os.remove(binp); os.remove(tsvp)
    return res

def harvest(st, cands, res):
    new = 0
    for cand, (op, ln) in zip(cands, res):
        if op is None:
            continue
        k = str(op)
        e = st['found'].setdefault(k, {'n': 0, 'len': {}})
        e['n'] += 1
        e['len'][str(ln)] = e['len'].get(str(ln), 0) + 1
        if k not in st['examples']:
            hx = cand.hex()
            st['examples'][k] = [hx, ln]
            st['frontier'].append(hx)
            new += 1
    return new

def seed_step(st):
    n = min(SEED_N, NPREFIX - st['next_prefix'])
    if n <= 0:
        st['next_prefix'] = 0; st['passes'] += 1; n = min(SEED_N, NPREFIX)
    start = st['next_prefix']
    tails = os.urandom(n * 13)
    cands = []
    for i in range(n):
        p = start + i
        cands.append(bytes((p & 0xFF, (p >> 8) & 0xFF, (p >> 16) & 0xFF)) + tails[i * 13:(i + 1) * 13])
    res = decode(cands)
    new = harvest(st, cands, res)
    st['next_prefix'] = start + n
    if st['next_prefix'] >= NPREFIX:
        st['next_prefix'] = 0; st['passes'] += 1
    st['seeded'] += n
    return n, new

def expand_step(st):
    take = st['frontier'][:EXPAND_SEEDS]
    del st['frontier'][:len(take)]
    if not take:
        return 0, 0
    byhex = {}
    for hx, ln in st['examples'].values():
        byhex.setdefault(hx, ln)
    seen = set(); cands = []
    for hx in take:
        b = bytearray(bytes.fromhex(hx))
        ln = byhex.get(hx, 8)
        nbytes = min(ln + 1, 16)
        for byte in range(nbytes):
            for bit in range(8):
                c = bytearray(b); c[byte] ^= (1 << bit)
                t = bytes(c)
                if t not in seen:
                    seen.add(t); cands.append(t)
    res = decode(cands)
    new = harvest(st, cands, res)
    st['expanded'] += len(take)
    return len(cands), new

def main():
    os.makedirs(DIR, exist_ok=True)
    st = load()
    t0 = time.time()
    sn, snew = seed_step(st)
    save(st)
    en, enew = expand_step(st)
    save(st)
    log('seed %d (+%d op) expand %d (+%d op) total_op %d frontier %d next_prefix %d pass %d %.0fs'
        % (sn, snew, en, enew, len(st['found']), len(st['frontier']), st['next_prefix'], st['passes'], time.time() - t0))

if __name__ == '__main__':
    main()
