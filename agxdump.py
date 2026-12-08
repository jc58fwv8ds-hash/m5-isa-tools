#!/usr/bin/env python3
"""agxdump: read what the Metal compiler produced for Apple GPUs (tested on M5 / g17g) from a serialized MTLBinaryArchive.

    agxdump.py ARCHIVE.bin [...]          per pipeline: machine-code bytes, registers, private (stack) bytes
    agxdump.py --text OUT.text ARCHIVE    also write the raw machine code (__TEXT,__text of the inner GPU Mach-O)

Layout (found by inspection, see README.md for the checks):
  archive  = fat Mach-O (magic 0xcbfebabe): an AIR slice and an Apple GPU slice (cputype 0x01000013)
  GPU slice: Mach-O 64 with sections __TEXT,__compute (another Mach-O per pipeline), __reflection, __descriptor
  inner    : __TEXT,__text = machine code; __GPU_METADATA,__compute = flatbuffer with register / stack fields
Registers and stack bytes sit right after the 4 bytes 01 03 01 01 in __GPU_METADATA: either
  [stack u32][regs u32] when the word before the marker repeats the stack size, else [regs u32];
  in kernels that use tensor ops the same table is shifted by one byte (an extra u8 field).
"""
import struct, sys

GPU_CPUTYPE = 0x01000013
MARK = b'\x01\x03\x01\x01'

def gpu_slice(b):
    if struct.unpack('>I', b[:4])[0] != 0xcbfebabe:
        return b
    n = struct.unpack('>I', b[4:8])[0]
    for i in range(n):
        ct, cs, off, size, al = struct.unpack('>iiIII', b[8 + i*20:28 + i*20])
        if ct == GPU_CPUTYPE:
            return b[off:off + size]
    raise ValueError('no GPU slice')

def sections(m):
    ncmds = struct.unpack('<I', m[16:20])[0]; off = 32; out = {}
    for _ in range(ncmds):
        cmd, size = struct.unpack('<II', m[off:off + 8])
        if cmd == 0x19:  # LC_SEGMENT_64
            nsect = struct.unpack('<I', m[off + 64:off + 68])[0]
            for s in range(nsect):
                so = off + 72 + s*80
                sect = m[so:so + 16].rstrip(b'\0').decode(); seg = m[so + 16:so + 32].rstrip(b'\0').decode()
                addr, sz, fo = struct.unpack('<QQI', m[so + 32:so + 52])
                out[(seg, sect)] = m[fo:fo + sz]
        off += size
    return out

def regs_stack(meta):
    """(registers, private bytes). Two layouts were seen:
    aligned marker (q % 4 == 0): [u32 stack]? marker [u32 stack][u32 regs] when the word before the marker equals the
      word after it (the stack size repeated), else marker [u32 regs]           -- checked against known kernels
    marker at q % 4 == 3 (kernels with dynamically sized cooperative tensors): u32 words from q + 5:
      [stack][regs] when the second word is >= 8, else [regs][small field]       -- inferred, see README"""
    q = meta.find(MARK)
    if q < 8:
        return None, None
    u = lambda o: struct.unpack_from('<I', meta, q + o)[0]
    if q % 4 == 3:
        a, b = u(5), u(9)
        return (b, a) if b >= 8 else (a, 0)
    if u(4) == u(-4) and u(4) > 4:
        return u(8), u(4)
    return u(4), 0

def inspect(path):
    gpu = gpu_slice(open(path, 'rb').read())
    inner = sections(sections(gpu)[('__TEXT', '__compute')])
    text = inner.get(('__TEXT', '__text'), b'')
    meta = inner.get(('__GPU_METADATA', '__compute'), b'')
    r, s = regs_stack(meta)
    return text, r, s

if __name__ == '__main__':
    args = sys.argv[1:]; out = None
    if args[:1] == ['--text']:
        out = args[1]; args = args[2:]
    for p in args:
        text, r, s = inspect(p)
        print('%-48s code %7d B  regs %4s  stack %5s B' % (p.split('/')[-1], len(text), r, s))
        if out:
            open(out, 'wb').write(text)
