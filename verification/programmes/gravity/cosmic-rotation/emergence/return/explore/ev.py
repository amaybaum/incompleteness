from dev import *
import sys
def thru(rs,l):
    s=0;l=l%6
    for r in rs:
        d=(r-l)%6
        if d==0: s+=26;l=(l+26)%6
        elif d==4: s-=4;l=(l-4)%6
    return s
for line in open(sys.argv[1]):
    w=line.split(); i=w.index('D');j=w.index('C'); D=list(map(int,w[i+1:j]));C=list(map(int,w[j+1:])); off=int(w[2])
    R=[]
    for A,B in((310,310),(514,310),(310,514),(514,514)):
        ser,sn,z=simulate([A]+D,[B]+C,[],6300,Z0=2150,probes=(700,))
        R.append([x[1] for x in decode(ser[700],700) if x[0]=='R'])
    g=[l for l in(0,2,4) if len({thru(r,l) for r in R})==1]
    g2=[l for l in(0,2,4) if len({thru(r,l)%12 for r in R})==1]
    if g or g2: print(off,D,C,R,g,g2,flush=True)
