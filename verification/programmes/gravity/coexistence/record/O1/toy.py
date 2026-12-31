# The toy rule as a real cellular automaton on a 16^3 torus. Two slots per cell. Static in the cell: step vector E, waiting flag W.
# Carried by the packets: tag, hop vector H (background), tokens A, B. One tick: (1) swap (2) hop (3) stream.
import numpy as np
from toy_law import hil
L=16;al=(3/16,5/16)
P=lambda s:np.array([np.floor(al[0]*s+.3),np.floor(al[1]*s+.6),0]).astype(int)
def pl(s): p=P(s);p[2]=s-p[0]-p[1];return p
wait={4,12}                                   # 16 planes + 2 waiting planes = 18 places per turn (even)
X=np.indices((L,)*3);s=X.sum(0)%L
E=np.array([pl(u+1)-pl(u) for u in range(L)])  # all with component sum 1, entries in -1,0,1
W=np.isin(s,list(wait))
use=np.stack([np.ones((L,)*3,bool),W])
nu0=np.cumsum([0]+[1+(u in wait) for u in range(L)])[:-1]
nu=np.stack([nu0[s],nu0[s]+1])                  # place number along the track, at start
idx=np.arange(2*L**3).reshape(2,L,L,L)
def at(x): return tuple(np.mod(x[i],L) for i in range(3))
fwd=at([X[i]+E[s][...,i] for i in range(3)])
nxt=np.stack([np.where(W,idx[1],idx[0][fwd]),idx[0][fwd]])   # next place of a packet
# hop vectors: closed Hilbert path over the transverse plane a(1,-1,0)+b(0,1,-1)
h=np.array(hil(L,np.arange(L*L))).T;order={tuple(v):i for i,v in enumerate(h)}
pos=np.array([pl(u) for u in range(L)])[s];j=[(X[i]-pos[...,i])%L for i in range(3)];a=j[0];b=(-j[2])%L
H=np.zeros((L,L,L,3),int)
for r in np.ndindex(L,L,L):
    i=order[(a[r],b[r])];d=h[(i+1)%(L*L)]-h[i];d=(d+8)%16-8;H[r]=(d[0],d[1]-d[0],-d[1])
hopto=idx[(slice(None),)+at([X[i]+H[...,i] for i in range(3)])].ravel()
u=use.ravel();nxt=nxt.ravel();tag0=(nu%2).ravel()
perm=lambda f:len(set(f[u]))==u.sum() and u[f[u]].all()
def step(A,B,tag,hop):
    A,B=A.copy(),B.copy();f=np.flatnonzero(u&(tag==0));g=nxt[f]            # pairs (tag 0, next packet)
    k=(A[f]^A[g])==1;B[f[k]],B[g[k]]=B[g[k]].copy(),B[f[k]].copy()
    A2=np.zeros_like(A);A2[hop[u]]=A[u]                                     # hop to the neighbouring track, same place number
    out=[]
    for v in(A2,B,tag): w=np.zeros_like(v);w[nxt[u]]=v[u];out.append(w)     # stream
    h2=np.zeros_like(hop);h2[nxt[u]]=nxt[hop[u]];return out[0],out[1],out[2],h2
def back(A,B,tag,hop):
    inv=np.zeros_like(nxt);inv[nxt[u]]=np.flatnonzero(u);
    A,B,tag=[np.where(u,v[nxt],0) for v in(A,B,tag)];h0=np.zeros_like(hop);h0[u]=inv[hop[nxt[u]]]
    A1=np.zeros_like(A);A1[u]=A[h0[u]];f=np.flatnonzero(u&(tag==0));g=nxt[f];B=B.copy()
    k=(A1[f]^A1[g])==1;B[f[k]],B[g[k]]=B[g[k]].copy(),B[f[k]].copy();return A1,B,tag,h0
def test(T=6,n=25,seed=0):
    rng=np.random.default_rng(seed);ok=perm(nxt) and perm(hopto)
    # hop vectors travel with the packets as plain vectors: the neighbour keeps its relative place while both stream
    A=(rng.random(u.size)<.5)*u*1;B=(rng.random(u.size)<.5)*u*1;st=(A,B,tag0*u,hopto);x=st
    for _ in range(9): x=step(*x)
    for _ in range(9): x=back(*x)
    ok&=all((p==q).all() for p,q in zip(x[:3],st[:3])) and (x[3][u]==st[3][u]).all()
    A=0*A;B=(tag0==0)*u*1
    for e in rng.choice(np.flatnonzero(u),n):
        A1=A.copy();A1[e]=1;x=(A,B,tag0*u,hopto);y=(A1,B,tag0*u,hopto)
        for t in range(1,T+1):
            x=step(*x);y=step(*y);d=(y[0]+y[1]-x[0]-x[1]);cells=((y[0]!=x[0])|(y[1]!=x[1])).sum()
            ok&=not x[0].any() and (y[0]!=x[0]).sum()==1 and cells==2*t+1 and (d>0).sum()==t+1 and (d<0).sum()==t
    return bool(ok)
if __name__=='__main__': print(test())
