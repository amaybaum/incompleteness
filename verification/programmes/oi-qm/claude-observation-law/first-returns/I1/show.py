import sys
from collections import Counter,defaultdict
from fractions import Fraction
def step(b,x,d):
    S=Counter()
    for p,v in x.items():
        for a in range(d):
            for s in (1,-1):
                q=list(p);q[a]+=s;S[tuple(q)]+=v
    o={}
    for q in set(S)|set(b):
        s=S.get(q,0);y=b.get(q,0)
        w=s//d-y if s%d==0 else y
        if w:o[q]=w
    return o
def energy(u,v,d):
    e=d*sum(a*a for a in u.values())+d*sum(a*a for a in v.values())
    for p,a in u.items():
        for i in range(d):
            for s in (1,-1):
                q=list(p);q[i]+=s;e-=a*v.get(tuple(q),0)
    return e
def canon(u,v,d):
    ps=list(u)+list(v)
    lo=[min(p[i] for p in ps) for i in range(d)]
    f=lambda w:tuple(sorted((tuple(p[i]-lo[i] for i in range(d)),a) for p,a in w.items()))
    return f(u),f(v),tuple(lo)
def syms(d):
    import itertools
    for pm in itertools.permutations(range(d)):
        for sg in itertools.product((1,-1),repeat=d):
            yield pm,sg
def rep(u,v,d):
    best=None
    for t in range(1):
        for pm,sg in syms(d):
            for m in (1,-1):
                f=lambda w:{tuple(sg[i]*p[pm[i]] for i in range(d)):m*a for p,a in w.items()}
                c=canon(f(u),f(v),d)[:2]
                if best is None or c<best:best=c
    return best
def orbit(u,v,d,n):
    out=[(u,v)]
    for _ in range(n):
        u,v=v,step(u,v,d); out.append((u,v))
    return out
if __name__=="__main__":
    d=int(sys.argv[1]); cl={}
    for fn in sys.argv[2:]:
        for l in open(fn):
            f=l.split(); T=int(f[1]); sh=tuple(map(int,f[2:5]))[:d]
            u={};v={}
            for c in f[5:]:
                a,x,y,z,w=map(int,c.split(','));(v if a else u)[(x,y,z)[:d]]=w
            o=orbit(u,v,d,10*T)
            k0=canon(*o[0],d);k=canon(*o[-1],d)
            assert k[:2]==k0[:2] and tuple(a-b for a,b in zip(k[2],k0[2]))==tuple(10*s for s in sh),(l)
            assert energy(*o[0],d)==energy(*o[-1],d)
            r=min(rep(a,b,d) for a,b in o[:T])
            cl.setdefault(r,[T,sh,energy(u,v,d),0,(u,v)])[3]+=1
    print("classes",len(cl))
    for r,(T,sh,E,n,(u,v)) in sorted(cl.items(),key=lambda z:z[1][2]):
        ncells=[len(a)+len(b) for a,b in orbit(u,v,d,T)]
        print("E",E,"T",T,"shift",sh,"found",n,"cells",min(ncells),max(ncells),"maxamp",max(abs(w) for a,b in orbit(u,v,d,T) for w in list(a.values())+list(b.values())),r)
