import json,sys
d=json.load(open('prod/decoded.json'))
T={t['opcode']:t for t in json.load(open('opcodes_g17.json'))}
def nm(o):
    t=T.get(o); return (('' if t['status']=='confirmed' else '~')+t['meaning'])[:34] if t else '?'
ins=d[sys.argv[1]]
out=[];prev=None
for pos,op,ln,opr in ins:
    if out and out[-1][1]==op: out[-1][2]+=1; continue
    out.append([pos,op,1,opr])
for s,op,r,f in out: print(f"{s:5d} {op:6d} x{r:<3d} {nm(op):34s} {f[:60]}")
