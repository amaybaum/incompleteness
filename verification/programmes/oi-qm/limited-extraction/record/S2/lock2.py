from fractions import Fraction as Fr
from itertools import product
from functools import lru_cache
import math, random
import numpy as np
half=Fr(1,2)
# ---------- exact optimum over all adaptive contact strategies ----------
def best(bel,T,contacts,m,q):
    """bel: tuple of ((u,h),p) unnormalised; payoff = average over s of best guess of u_s"""
    @lru_cache(None)
    def V(bel,T):
        v=Fr(0)
        for s in range(m):
            w={}
            for (u,h),p in bel: w[u[s]]=w.get(u[s],0)+p
            v+=max(w.values())
        v/=m
        if T==0: return v
        for c in contacts:
            br={}
            for (u,h),p in bel:
                for pr,h2,o in c(u,h):
                    if pr==0: continue
                    d=br.setdefault(o,{}); d[(u,h2)]=d.get((u,h2),0)+p*pr
            v=max(v,sum(V(tuple(sorted(d.items())),T-1) for d in br.values()))
        return v
    return V(tuple(sorted(bel)),T)
def start(m,q,h0):
    us=list(product(range(q),repeat=m)); return [((u,h0),Fr(1,len(us))) for u in us]
def lock(q,cells,L,copy):
    us=list(product(range(q),repeat=2))
    def ask(s,i):
        def f(st):
            u,f_,D=st
            if f_==0 and D[i]==0: 
                D=list(D);D[i]=u[s];return (u,1+s,tuple(D))
            if f_==1+s and D[i]==u[s]:
                D=list(D);D[i]=0;return (u,0,tuple(D))
            return st
        return f
    def cp(i,j):
        def f(st):
            u,f_,D=st;D=list(D);D[j]=(D[j]+D[i])%q;return (u,f_,tuple(D))
        return f
    ops=[ask(s,i) for s in(0,1) for i in range(cells)]
    if copy: ops+=[cp(i,j) for i in range(cells) for j in range(cells) if i!=j]
    for o in ops: # bijectivity control
        S=[(u,f,D) for u in us for f in range(3) for D in product(range(q),repeat=cells)]
        assert len({o(x) for x in S})==len(S)
    seen={tuple((u,0,(0,)*cells) for u in us)}; fr=set(seen); bestv=0; out=[]
    def val(v):
        t=0
        for s in(0,1):
            w={}
            for (u,f,D) in v: w.setdefault(D,{}); w[D][u[s]]=w[D].get(u[s],0)+1
            t+=sum(max(x.values()) for x in w.values())
        return Fr(t,2*len(us))
    for l in range(L+1):
        bestv=max([bestv]+[val(v) for v in fr]); out.append(str(1-bestv))
        nf=set()
        for v in fr:
            for o in ops:
                w=tuple(o(x) for x in v)
                if w not in seen: seen.add(w); nf.add(w)
        fr=nf
    return out,len(seen),"closed" if not fr else "not exhausted"
for q,c in ((3,2),(3,4),(3,5),(5,4),(5,5)):
    o,n,cl=lock(q,c,60 if c<5 else 14,False); print("lock no copy q=%d cells=%d: best loss %s, vectors %d %s"%(q,c,o[-1],n,cl),flush=True)
