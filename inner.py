import struct,sys
sys.path.insert(0,'.')
from secs import sections
for f in sys.argv[1:]:
    c=open(f,'rb').read()
    s=sections(c)
    for k,v in s.items(): print(f.split('/')[-1], k, len(v))
    t=s.get(('__TEXT','__text'))
    if t: open(f[:-5]+'.text','wb').write(t)
