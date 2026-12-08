import struct,sys
def gpu_slice(b):
    n=struct.unpack('>I',b[4:8])[0]
    for i in range(n):
        ct,cs,o,sz,al=struct.unpack('>iiIII',b[8+i*20:28+i*20])
        if ct==16777235: return b[o:o+sz]
def sections(m):
    ncmds=struct.unpack('<I',m[16:20])[0]; off=32; out={}
    for _ in range(ncmds):
        cmd,size=struct.unpack('<II',m[off:off+8])
        if cmd==0x19:
            nsect=struct.unpack('<I',m[off+64:off+68])[0]
            for s in range(nsect):
                so=off+72+s*80
                sect=m[so:so+16].rstrip(b'\0').decode(); seg=m[so+16:so+32].rstrip(b'\0').decode()
                addr,sz,fo=struct.unpack('<QQI',m[so+32:so+52])
                out[(seg,sect)]=m[fo:fo+sz]
        off+=size
    return out
if __name__=="__main__":
  for f in sys.argv[1:]:
      m=gpu_slice(open(f,'rb').read()); s=sections(m)
      c=s.get(('__TEXT','__compute'),b''); d=s.get(('__TEXT','__descriptor'),b'')
      print(f.split('/')[-1][:-4].ljust(42), 'code',len(c),'desc',len(d), d[:64].hex())
      open(f[:-4]+'.code','wb').write(c); open(f[:-4]+'.desc','wb').write(d)
