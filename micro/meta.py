import sys,glob,struct; sys.path.insert(0,'..')
from secs import gpu_slice, sections
def meta(f):
    c=sections(gpu_slice(open(f,'rb').read()))[('__TEXT','__compute')]
    s=sections(c); return s[('__GPU_METADATA','__compute')], s[('__TEXT','__text')]
if __name__=='__main__':
 for f in sys.argv[1:]:
    m,t=meta(f)
    k=m.find(b'agc.main')
    w=struct.unpack_from('<20I', m, k-4-80)
    print(f.split('/')[-1][:-4][:36].ljust(36), 'text',len(t),'|', ' '.join(str(x) for x in w))
