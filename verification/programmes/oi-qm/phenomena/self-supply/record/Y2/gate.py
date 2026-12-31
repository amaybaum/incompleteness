"""Marks on the stripes, sparse, infinite lattice, bit-parallel over cases. Mark law (Lean `law_iff`, #2143): change iff n > k or k >= n+3."""
from bits import *
import sys
def mstep(P,C):
    cand=set()
    for r in C:
        for d in D: cand.add(add(r,d))
    N=dict(P); g=C.get
    for r in cand:
        l,u=g((r[0],r[1],r[2]-1),0),g((r[0],r[1],r[2]+1),0); n1=l^u; n2=l&u; n0=~(l|u)
        a,b,c_,e=[g(add(r,d),0) for d in D[:4]]
        x=a^b; y=a&b; u1=c_^e; v=c_&e
        k0=~(a|b|c_|e); k1=x&~(c_|e)|u1&~(a|b); s=x&u1
        k4=y&v; k3=y&u1|v&x; ge3=k3|k4; ge2=~(k0|k1)
        f=(n1&k0)|(n2&(k0|k1))|(n0&ge3)|(n1&k4)
        # n2>k also for k=... n2=2: k 0 or 1; k>=n+3: n0: k>=3; n1: k>=4
        w=N.get(r,0)^f
        if w: N[r]=w
        else: N.pop(r,None)
    return C,N
def mover(W,col,z0,dirn,v):
    """mover present in cases v: at slice 0 (older) at height z0, at slice 1 at z0+dirn"""
    if not v: return
    W[0][(col[0],col[1],z0)]=W[0].get((col[0],col[1],z0),0)^v; W[1][(col[0],col[1],z0+dirn)]=W[1].get((col[0],col[1],z0+dirn),0)^v
def stream(L,per,first,worlds=1):
    """L bits per world arrive in column (1,0), fresh helpers in (0,1),(0,-1), period per. world 2 is one tick earlier."""
    n=max(8,1<<(L*worlds)); full=(1<<n)-1; W=({},{}); k=0
    for w in range(worlds):
        for j in range(L):
            m=first+j*per-w
            mover(W,(1,0),-m,1,var(k,n)); mover(W,(0,1),m,-1,full); mover(W,(0,-1),m,-1,full); k+=1
    return n,W
if __name__=='__main__':
    for per in range(2,15):
        L=4; n,W=stream(L,per,20); T=20+per*L+60
        for t in range(T): W=mstep(*W)
        near=sum(1 for s in(0,1) for r in W[s] if abs(r[2])<30 )
        cols=sorted({r[:2] for s in(0,1) for r in W[s]})
        # right movers far up in the two clone columns and column (1,0): marks with z>30
        up=lambda col:(lambda r:r[:2]==col and r[2]>25)
        print('period',per,'cells still marked within 30:',near,'columns',cols if len(cols)<8 else len(cols),'word told by clone1, clone2, original:',[tells(W,up(q),n,lambda i:i) for q in((0,1),(0,-1),(1,0))],flush=True)
