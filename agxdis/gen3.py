import sys, os, numpy as np
fill = sys.argv[1]; out = sys.argv[2]
n = 1 << 24
a = np.zeros((n, 16), dtype=np.uint8)
i = np.arange(n, dtype=np.uint32)
a[:, 0] = i & 0xFF; a[:, 1] = (i >> 8) & 0xFF; a[:, 2] = (i >> 16) & 0xFF
if fill == 'ff': a[:, 3:] = 0xFF
elif fill == 'rand': a[:, 3:] = np.frombuffer(os.urandom(n * 13), dtype=np.uint8).reshape(n, 13)
a.tofile(out)
