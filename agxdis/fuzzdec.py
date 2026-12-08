#!/usr/bin/env python3
"""Decoder-side map of the G17 encoding space, without running anything on the GPU: 16-byte candidates go through
agxmc (the OS compiler's AGX3 disassembler); each gives an opcode number and a length, 'not decodable', or a decoder
abort (recorded and skipped).   fuzzdec.py candidates.bin out.tsv"""
import subprocess, sys, os
src, out = sys.argv[1], sys.argv[2]
n = os.path.getsize(src) // 16
start = 0; aborts = []
with open(out, 'w') as fo:
    while start < n:
        p = subprocess.run([os.path.join(os.path.dirname(os.path.abspath(__file__)), 'agxmc'), src], capture_output=True, text=True,
                           env=dict(os.environ, AGXMC_BATCH='1', AGXMC_START=str(start)))
        lines = p.stdout.splitlines()
        if lines and not lines[-1].endswith('\n') and len(lines[-1].split()) != 3:
            lines = lines[:-1]
        fo.write('\n'.join(lines) + ('\n' if lines else ''))
        last = int(lines[-1].split()[0]) if lines else start - 1
        if p.returncode == 0:
            break
        aborts.append(last + 1); fo.write('%d abort 0\n' % (last + 1)); start = last + 2
print('candidates', n, 'aborts', len(aborts))
