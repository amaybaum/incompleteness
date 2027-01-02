"""Finite write-and-clear cycle: record cell e, pair S (clears with one glider) and pair S2 (its time reverse writes).
Reversal t->-t about slice 0 flips the sign of resting cells of odd parity. Coordinates: record cell at (0,0,0) (even)."""
import numpy as np, itertools
from core import Sim
from glib import glider,put,parse,cells
E0=(2,1,1); S={(-1,1,1):-1,(0,1,-1):-1}; e={(0,0,0):1}
flip=lambda C:{c:(-v if sum(c)&1 else v) for c,v in C.items()}
ISO=[(p,s) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
ap=lambda g,c:tuple(g[1][i]*c[g[0][i]] for i in range(3))
GL=((1,1,1),(-8,-10,-9),-1)                 # clearing glider, relative to the record cell
def slices(gl,H,g=None,k=0):
    d,o,s=gl; o=tuple(o[i]-d[i]*2*k for i in range(3)); s=s   # 2k steps further back = 10k ticks earlier, sign kept
    out=[]
    for t in(-1,0):
        G=glider(t,d,o,s); out.append({(ap(g,c) if g else c):v for c,v in G.items()})
    return out
def st(H,rest,gls):
    N=2*H+1;a=np.zeros((N,)*3,np.int32);b=a.copy()
    for c,v in rest.items():(a if sum(c)&1 else b)[tuple(i+H for i in c)]+=v
    for A,B in gls: put(A,a,H);put(B,b,H)
    return a,b
def fin(rest,gls,T=100,H=34):
    a,b=st(H,rest,gls);s=Sim(0,a,b,0);s.to(T)
    if np.count_nonzero(s.a)+np.count_nonzero(s.b)>80:return None
    p=parse(cells(s.a,H),cells(s.b,H)); r={c:(x or y) for q in p if q[0]=='O' for c,x,y in q[1]}
    return r,[q for q in p if q[0]=='G'],[q for q in p if q[0] not in 'OG']
if __name__=='__main__':
    r=fin({**S,**e},[slices(GL,0)]);print('base',r)
    for g in ISO:
        S2={ap(g,c):v for c,v in S.items()}; S2f=flip(S2)
        if any(S.get(c,v)!=v for c,v in S2f.items()): continue
        U={**S,**S2f}; Ur=flip(U)
        quiet=fin(U,[])and fin(U,[])[0]==U and fin({**U,**e},[])and fin({**U,**e},[])[0]=={**U,**e}
        c=fin({**U,**e},[slices(GL,0)]); w=fin({**Ur,**e},[slices(GL,0,g)])
        okc=bool(c and c[0]==U and len(c[1])==2 and not c[2]); okw=bool(w and w[0]==Ur and len(w[1])==2 and not w[2])
        print(g,'rest',bool(quiet),'clear',okc,'write',okw)
