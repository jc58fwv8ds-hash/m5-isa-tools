import sys,glob; sys.path.insert(0,'..')
from secs import gpu_slice, sections
def text(f):
    c=sections(gpu_slice(open(f,'rb').read()))[('__TEXT','__compute')]
    t=sections(c)[('__TEXT','__text')]
    # strip leading header word + 0x0600 nop padding
    return t
if __name__=='__main__':
  for f in sorted(glob.glob(sys.argv[1]+'/*.bin'), key=lambda s:int(s.split('/k')[-1][:-4])):
    t=text(f); i=8
    while i<len(t) and t[i:i+2]==b'\x06\x00': i+=2
    print(f.split('/')[-1][:-4].ljust(4), len(t), t[:8].hex(), '|', t[i:].hex(' ',2))
