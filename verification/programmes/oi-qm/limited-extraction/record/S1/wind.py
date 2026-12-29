import itertools, sys
from functools import lru_cache
from fractions import Fraction as F
D=2
def contact(X,s,h):
    """returns answer, new X, outgoing token"""
    r=[i for i in range(len(X)) if i!=s]
    Y=list(X); o=[]
    for a,i in enumerate(r): o.append(X[i]); Y[i]=h[a]
    return X[s],tuple(Y),tuple(o)
def bij(d,k,bad=False):
    im=set();n=0
    for s in range(k):
      for c in range(d):
        for X in itertools.product(range(d),repeat=k):
          for h in itertools.product(range(d),repeat=k-1):
            a,Y,o=contact(X,s,h)
            if bad: Y=tuple(X[i] if i==s else 0 for i in range(k)); o=h
            im.add((s,(c+a)%d,Y,o)); n+=1
    return len(im)==n
def solve(k,ncell,mode,L,copies=1,Y=0,junk=1):
    """best chance to name U; every adaptive strategy of L steps.
    micro state: (U, cells, wind). mode open0/openR/ring/catch"""
    zero=(0,)*(k-1)
    toks=list(itertools.product(range(D),repeat=k-1))
    start=[]
    for u in itertools.product(range(D),repeat=k*ncell):
        cells=[tuple(u[i*k:(i+1)*k]) for i in range(ncell) for _ in range(copies)]+[(0,)*k]*junk
        if mode=='openR': winds=list(itertools.product(toks,repeat=L))
        elif mode=='open0': winds=[()]
        elif mode=='ring': winds=[(zero,)*Y]
        elif mode=='catch': winds=[(zero,)]   # token now arriving at row 1
        for w in winds: start.append((u,tuple(cells),w,((0,)*k) if mode=='catch' else None))
    total=len(start); nc=ncell*copies+junk
    act=[None]+[(j,s) for j in range(nc) for s in range(k)]
    acts=[(a,b) for a in act for b in ([None]+list(range(k)) if mode=='catch' else [None])]
    def step(m,a,b):
        u,cells,w,X1=m; ans=[]
        if mode=='open0': h=zero
        elif mode=='openR': h=w[0]
        elif mode=='ring': h=w[0]
        else: h=zero
        o=h
        if a is not None:
            j,s=a; r,Xn,o=contact(cells[j],s,h); ans.append(r)
            cells=cells[:j]+(Xn,)+cells[j+1:]
        if mode=='openR': w=w[1:]
        elif mode=='ring': w=w[1:]+(o,)
        elif mode=='catch':
            if b is not None:
                r,X1,_=contact(X1,b,w[0]); ans.append(r)
            w=(o,)
        return tuple(ans),(u,cells,w,X1)
    memo={}
    def V(S,l):
        cnt={}
        for m in S: cnt[m[0]]=cnt.get(m[0],0)+1
        stop=max(cnt.values())
        if l==0 or len(cnt)==1: return stop
        key=(S,l)
        if key in memo: return memo[key]
        best=stop
        for a,b in acts:
            if a is None and b is None and mode in('open0','openR') : continue
            parts={}
            for m in S:
                r,m2=step(m,a,b); parts.setdefault(r,[]).append(m2)
            v=sum(V(tuple(sorted(p)),l-1) for p in parts.values())
            if v>best: best=v
            if best==len(S): break
        memo[key]=best; return best
    return F(V(tuple(sorted(start)),L),total)
def late(k):
    out={}
    for s0 in [None]+list(range(k)):
        for s in range(k):
            t={}
            for u in itertools.product(range(D),repeat=k):
                X=u;h=(0,)*(k-1);r=None
                if s0 is not None: r,X,_=contact(X,s0,h)
                z=contact(X,s,h)[0]
                t.setdefault((r,z),{}).setdefault(u[s],0); t[(r,z)][u[s]]+=1
            out[(s0,s)]=F(sum(max(v.values()) for v in t.values()),D**k)
    return out
print('bijection',[bij(d,k) for d in(2,3) for k in(2,3)],'| broken copy',[bij(d,k,True) for d in(2,3) for k in(2,3)])
print('T3 late use k=3 (early dial, late dial):',{str(a):str(b) for a,b in late(3).items()})
P=lambda *a:print(*a,flush=True)
for L in range(1,6): P('T1 n1k2 L',L,solve(2,1,'open0',L),' n1k3',solve(3,1,'open0',L))
for L in range(1,5): P('T1 n2k2 L',L,solve(2,2,'open0',L))
for L in range(1,4): P('T2 n1k2 random wind L',L,solve(2,1,'openR',L))
for L in range(1,4): P('K1 ring1 n1k2 L',L,solve(2,1,'ring',L,Y=1),' n1k3 L+2',L+2,solve(3,1,'ring',L+2,Y=1))
for L in range(1,7): P('K2 ring3 n1k2 L',L,solve(2,1,'ring',L,Y=3))
for L in range(1,4): P('K3 downwind n1k2 L',L,solve(2,1,'catch',L))
for L in range(1,4): P('K4 two copies k2 L',L,solve(2,1,'open0',L,copies=2),' k3',solve(3,1,'open0',L,copies=2))
