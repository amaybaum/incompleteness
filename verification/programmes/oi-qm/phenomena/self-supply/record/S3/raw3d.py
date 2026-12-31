"""Second program, raw rule X(t+1)=(R(sum)-X(t-1)) mod 2 on a dense 3-D box (margin 6 quiet cells, zero boundary checked), numpy, batch over all preparations.
Tests the class-(d) devices: known slots at tick -T0, everything else in the apparatus box uniform; source (0,0) before tick 0, loaded at tick 0."""
import numpy as np, itertools, sys
M=6
def step(P,C):
    s=np.zeros(C.shape,np.int8)
    for a in(1,2,3):
        s[tuple(slice(1,None) if i==a else slice(None) for i in range(4))]+=C[tuple(slice(None,-1) if i==a else slice(None) for i in range(4))]
        s[tuple(slice(None,-1) if i==a else slice(None) for i in range(4))]+=C[tuple(slice(1,None) if i==a else slice(None) for i in range(4))]
    return C,((s+1)//3-P)%2
def at(r): return (slice(None),r[0]+M+1,r[1]+M,r[2]+M)   # x starts at -1
def run(box,S,known,T0,Tmax):
    """known: dict (cell,slot)->value at tick -T0, slot 0 = older, 1 = newer. returns states at tick 0 and at ticks 0..Tmax for the 4 sources"""
    cells=list(itertools.product(*map(range,box))); free=[(r,s) for r in cells for s in(0,1) if (r,s) not in known]
    n=2**len(free); sh=(n,box[0]+1+2*M,box[1]+2*M,box[2]+2*M); W=[np.zeros(sh,np.int8),np.zeros(sh,np.int8)]
    for (r,s),v in known.items(): W[s][at(r)]=v
    for i,(r,s) in enumerate(free): W[s][at(r)]=(np.arange(n)>>i)&1
    P,C=W
    for t in range(T0): P,C=step(P,C)
    assert not P[at(S)].any() and not C[at(S)].any()
    hist={}
    for p,c in itertools.product((0,1),repeat=2):
        A,B=P.copy(),C.copy(); A[at(S)]=p;B[at(S)]=c; h=[(A,B)]
        for t in range(Tmax): h.append(step(*h[-1]))
        hist[p,c]=h
    return cells,(P,C),hist
def marginals(cells,W): return all(np.bincount(2*W[0][at(r)]+W[1][at(r)],minlength=4).min()==np.bincount(2*W[0][at(r)]+W[1][at(r)],minlength=4).max() for r in cells)
def views(h,cells):
    v=0
    for r in cells:
        for s in(0,1): v=v*2+h[s][at(r)].astype(np.int64)
    return set(v.tolist())
def determines(hist,T,cells,f=lambda s:s):
    d={}
    for s,h in hist.items(): d.setdefault(f(s),set()).update(views(h[T],cells))
    k=list(d); return all(not(d[a]&d[b]) for i,a in enumerate(k) for b in k[:i])
D1=dict(box=(2,3,1),S=(-1,0,0),T0=5)
# parity rule: at tick -T0 with T0 odd the slot of cell r in the c-world (S newer at tick 0) is newer iff r even sublattice shifted by T0
def slot(world,r,S,T0):
    k=(sum(r)-sum(S)-T0)%2              # 0: same time parity as S's own slot of that world
    return (1 if k==0 else 0) if world=='c' else (0 if k==0 else 1)
def known(S,T0,c,p): return {**{(r,slot('c',r,S,T0)):v for r,v in c.items()},**{(r,slot('p',r,S,T0)):v for r,v in p.items()}}
