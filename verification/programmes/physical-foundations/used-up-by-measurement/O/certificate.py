"""Finite certificate for endless streams in the two-device chain.
For ALL 128x128 pairs (x,y) of cycles: the complete final state of the run [x,y] is the sum of the final states of the single runs
[x] and [y], moved rigidly: y by one cycle length P+4; the echoes of x later by 2 ticks per signal of y they have met.
So every group of signals leaves every meeting in its standard form, and the only change is a delay that doesn't depend on the data
of the observation (4 signals in the question lane, 4 in the fact lane; in the plan lane only the outgoing echo is delayed by
2 x number of plan signals, which nothing later feels)."""
import numpy as np, itertools
from chain import starts
P,H=240,60
one=[(c,a,b,F) for c,a,b in itertools.product((0,1),repeat=3) for F in itertools.product((0,1),repeat=4)]
U=np.uint64
def final(cycs,times):
    """states (two slices) of the three lanes at the given ticks"""
    T=max(times); K=len(cycs); W=(K+63)//64; L=2*T+H+40; z0=T+15
    l=[np.zeros((2,L,W),U) for _ in range(3)]
    for k,cyc in enumerate(cycs):
        w,bit=k//64,U(1)<<U(k%64); ta,tb,tm=starts(cyc)
        for t in ta: l[0][0,z0-t,w]|=bit; l[0][1,z0-t+1,w]|=bit
        for t in tb: l[1][0,z0+t,w]|=bit; l[1][1,z0+t-1,w]|=bit
        for t in tm: l[2][0,z0+H+t,w]|=bit; l[2][1,z0+H+t-1,w]|=bit
    f=[np.zeros(W,U)]*2; g=[np.zeros(W,U)]*2; out={}
    def adv(a,pts):
        p,u=a; q=p.copy(); q[1:-1]^=u[:-2]|u[2:]
        for z,w in pts: q[z]=p[z]^((~w&(u[z-1]|u[z+1]))|(w&u[z-1]&u[z+1]))
        return np.stack([u,q])
    for n in range(T+1):
        if n in times: out[n]=([x.copy() for x in l],[f[0].copy(),f[1].copy(),g[0].copy(),g[1].copy()])
        a,b,m=l; e=(n+1)%2==0
        nf=f[0]^(a[1][z0]&b[1][z0]) if e else f[0]; ng=g[0]^(a[1][z0+H]&m[1][z0+H]) if e else g[0]
        l=[adv(a,((z0,f[1]),(z0+H,g[1]))),adv(b,((z0,f[1]),)),adv(m,((z0+H,g[1]),))]
        f=[f[1],nf]; g=[g[1],ng]
    return out,z0
def unpack(l,k): return ((l[...,k//64]>>U(k%64))&U(1)).astype(bool)
T=600; D=P+4
sing,zs=final([[x] for x in one],{T,T-D,T-8,T-2,T-4,T-6})
for n in sing: assert not any(v.any() for v in sing[n][1])
def split(l,z0,hh):                      # lanes -> dict of sets by direction; directions are read off from the height
    return l
S={}
for n in (T,T-8,T-D,T-2,T-4,T-6):
    for k in range(128):
        for i in range(3):
            s=unpack(sing[n][0][i],k); zz=[frozenset((np.nonzero(s[r])[0]-zs).tolist()) for r in (0,1)]
            S[n,k,i]=zz
bad=0; cnt=0
def up(s,h): return {z for z in s if z>h}
def dn(s,h): return {z for z in s if z<h}
pairs=list(itertools.product(range(128),repeat=2))
for i0 in range(0,len(pairs),8192):
    pr=pairs[i0:i0+8192]; fin,z0=final([[one[x],one[y]] for x,y in pr],{T}); ls,c=fin[T]
    assert not any(v.any() for v in c)
    bits=[np.unpackbits(x.view(np.uint8).reshape(2,x.shape[1],-1),axis=2,bitorder='little').astype(bool) for x in ls]
    for k,(x,y) in enumerate(pr):
        nm=len(starts([one[y]])[2]); ok=True
        for r in (0,1):
            a,b,m=[set((np.nonzero(bits[i][r,:,k])[0]-z0).tolist()) for i in range(3)]
            ea=up(S[T,x,0][r],H)|dn(S[T-8,x,0][r],0)|S[T-D,y,0][r]
            eb=dn(S[T,x,1][r],0)|up(S[T-8,x,1][r],0)|S[T-D,y,1][r]
            em=dn(S[T,x,2][r],H)|up(S[T-2*nm,x,2][r],H)|S[T-D,y,2][r] if nm else None
            ok&=(a==ea and b==eb and m==em)
        bad+=not ok; cnt+=1
print('pairs of cycles checked',cnt,'not a rigid sum',bad)
