import sys,struct; sys.path.insert(0,'.')
from meta import meta
MAGIC=struct.pack('<I',0x01010301)
def regs(m):
    q=m.find(MAGIC)
    if q<12: return None,None
    w=lambda o: struct.unpack_from('<I',m,q+o)[0]
    if w(4)==w(-4) and w(4)>4: return w(8), w(4)
    return w(4), 0
if __name__=='__main__':
    for f in sys.argv[1:]:
        m,t=meta(f); r,s=regs(m)
        q=m.find(MAGIC)
        print(f.split('/')[-1][:-4][:40].ljust(40),'text',str(len(t)).rjust(6),'regs',str(r).rjust(4),'stack',str(s).rjust(6), '|', (' '.join('%x'%x for x in struct.unpack_from('<6I',m,q-12)) if q>=12 else 'no marker'))
