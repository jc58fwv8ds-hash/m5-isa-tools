#!/usr/bin/env python3
"""Schema-less reader of the __GPU_METADATA,__compute blob, which is a FlatBuffer (found 12-06). Walks tables from the
root through their vtables and names every scalar field by its path (field index at each level), so kernels whose
blobs differ in size can be compared field by field.
    meta_fb.py ARCHIVE.bin [...]     prints path = value (u32 for 4-byte fields, else hex)"""
import os, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from agxdump import gpu_slice, sections

def meta_of(path):
    inner = sections(sections(gpu_slice(open(path, 'rb').read()))[('__TEXT', '__compute')])
    return inner.get(('__GPU_METADATA', '__compute'), b'')

SCALAR = {'r.0.0', 'r.0.3', 'r.0.1', 'r.0.57'}   # always scalars (register count, 8 x buffer bindings, ...): never followed as offsets

def walk(b):
    out = {}; seen = set(); pos = {}
    n = len(b)
    def u16(o): return struct.unpack_from('<H', b, o)[0]
    def u32(o): return struct.unpack_from('<I', b, o)[0]
    def i32(o): return struct.unpack_from('<i', b, o)[0]
    def is_table(t):
        if t < 0 or t + 4 > n or t % 2: return False
        vt = t - i32(t)
        if vt < 0 or vt + 4 > n or vt % 2: return False
        vs, ts = u16(vt), u16(vt + 2)
        if vs < 4 or vs % 2 or vt + vs > n or ts < 4 or t + ts > n: return False
        return all(u16(vt + 4 + 2 * i) < ts for i in range((vs - 4) // 2))
    def is_string(s):
        if s + 4 > n: return False
        L = u32(s)
        return 3 <= L < 256 and s + 4 + L < n and b[s + 4 + L] == 0 and all(32 <= c < 127 for c in b[s + 4:s + 4 + L])
    def table(t, path, depth):
        if t in seen or depth > 8: return
        seen.add(t)
        vt = t - i32(t); vs, ts = u16(vt), u16(vt + 2)
        offs = [u16(vt + 4 + 2 * i) for i in range((vs - 4) // 2)]
        present = sorted(set(o for o in offs if o))
        for i, o in enumerate(offs):
            if not o: continue
            nxt = min([p for p in present if p > o] + [ts])
            size = nxt - o
            p = '%s.%d' % (path, i); pos[p] = t + o
            if p in SCALAR or p.rsplit('.', 1)[0] + '.*' in SCALAR:
                out[p] = u32(t + o) if size >= 4 else b[t + o:t + o + size].hex(); continue
            if size >= 4 and (t + o) % 4 == 0:
                v = u32(t + o); tgt = t + o + v
                if 4 <= v < n and tgt < n and is_string(tgt):
                    out[p] = '"%s"' % b[tgt + 4:tgt + 4 + u32(tgt)].decode(); continue
                if 4 <= v < n and tgt < n and is_table(tgt) and tgt not in seen:
                    table(tgt, p, depth + 1); continue
                if 4 <= v < n and tgt + 4 <= n and 0 < u32(tgt) < 64:   # vector of offsets to tables?
                    cnt = u32(tgt); els = [tgt + 4 + 4 * k + u32(tgt + 4 + 4 * k) for k in range(cnt) if tgt + 8 + 4 * k <= n]
                    if len(els) == cnt and all(is_table(e) for e in els):
                        out[p + '[n]'] = cnt
                        for k, e in enumerate(els): table(e, '%s[%d]' % (p, k), depth + 1)
                        continue
                out[p] = u32(t + o) if size == 4 else b[t + o:t + o + size].hex()
            else:
                out[p] = b[t + o:t + o + size].hex()
    root = u32(0)
    if is_table(root): table(root, 'r', 0)
    walk.pos = pos
    return out

if __name__ == '__main__':
    for p in sys.argv[1:]:
        print('==', p)
        for k, v in walk(meta_of(p)).items(): print('  %-24s %s' % (k, v))
