from dev import *
import sys
def thru(rs,l):
    s=0
    for r in rs:
        d=(r-l)%6
        if d==0: s+=26;l+=26
        elif d==4: s-=4;l-=4
    return s
for line in open(sys.argv[1]):
    w=line.split(); i=w.index('D');j=w.index('C'); D=list(map(int,w[i+1:j])); off=int(w[2])
    if off<0: continue
    R=[];Lx=[]
    for A,B in((310,310),(514,310),(310,514),(514,514)):
        ser,sn,z=simulate([A]+D,[B],[],6600,Z0=2250,probes=(700,-701))
        R.append([x[1] for x in decode(ser[700],700) if x[0]=='R']); Lx.append([x[1] for x in decode(ser[-701],-701) if x[0]=='L'])
    gb=[(l,thru(R[0],l)) for l in(0,2,4) if len({thru(r,l) for r in R})==1]
    ga=[(l,thru(Lx[0],l)) for l in(0,2,4) if len({thru(r,l)%12 for r in Lx})==1]
    # classes tau+310 mod 6
    m=[(a,b) for a in ga for b in gb if (sum(a)-sum(b))%6==0 and b[1]%4==2]
    print(off,D,gb,ga,'MATCH' if m else '',m,flush=True)
