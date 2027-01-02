import sys
from collections import Counter
from bg import BG
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda p,q:(p[0]+q[0],p[1]+q[1],p[2]+q[2])
class Bal:   # balanced colouring, static law: d'(r)=d(r) xor [ |S-3+sum e|>=2 ], e=+1 on wrong 0-cells, -1 on wrong 1-cells
    def __init__(s,line):
        w=line.split();s.B=BG(list(map(int,w[:6])),w[6]);s.c=lambda p:s.B.s[s.B.idx(*p)]
        s.m={}
    def m3(s,p):
        i=s.B.idx(*p)
        if i not in s.m: s.m[i]=sum(s.c(add(p,n)) for n in N)-3
        return s.m[i]
    def step(s,d,h):  # update cells of parity h; d set of wrong cells (both latest slices)
        E=Counter()
        for p in d:
            if sum(p)%2!=h:
                e=1-2*s.c(p)
                for n in N:E[add(p,n)]+=e
        r=set(d)
        for p,e in E.items():
            if abs(s.m3(p)+e)>=2: r^={p}
        return r
    def run(s,errs,T):  # errs [(tick,cell)]
        d=set();t=min(e[0] for e in errs);out=[]
        for k in range(T):
            d=s.step(d,t%2)
            for (a,p) in errs:
                if a==t: d^={p}
            out.append(set(d));t+=1
        return out
if __name__=='__main__':
    line=open(sys.argv[1]).read().split('\n')[int(sys.argv[2])];b=Bal(line)
    import re
    errs=eval(sys.argv[3])
    o=b.run(errs,60)
    kind=lambda p:'.-#'[0 if b.m3(p)==0 else 1]
    for k in list(range(0,14))+[30,59]: print(k,len(o[k]),[(p,b.m3(p),b.c(p)) for p in sorted(o[k])][:14])
