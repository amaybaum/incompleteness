"""Own start states and read-out for raw.c.  Coordinates: device 1 contact (-1,1,0), question lane (-2,1), fact lane (-1,2);
device 2 (mirror image) contact (-3,1,H), plan lane (-3,0).  Six wrong cells per device."""
import numpy as np, ctypes, os
lib=ctypes.CDLL(os.path.join(os.path.dirname(os.path.abspath(__file__)),'raw.so')); W=8; U=np.uint64
NX,NY,OX,OY=14,8,8,2
def alig(shape):
    n=int(np.prod(shape))*8; b=np.zeros(n+64,np.uint8); o=-b.ctypes.data%64; return b[o:o+n].view(U).reshape(shape)
def bit(k):
    v=np.zeros(W,U); v[k//64]=U(1)<<U(k%64); return v
ALL=np.full(W,~U(0))
def world(T,H,hist,two=True,rod=None,rng=None,hand=(),top=0):
    """hist: list (<=512) of (up starts, fact starts, plan starts) = tick of arrival at the own device if never delayed.
    hand: dict (slice,height)->list of histories whose question-lane cell is flipped there"""
    L=2*T+max(H,top)+12; z0=T+5; X=[alig((NX,NY,L,W)) for _ in (0,1)]
    for t in (0,1):
        for x in range(NX):
            for y in range(NY):
                if (t//2+x-OX+y-OY)%2: X[t][x,y]=ALL
                if rng is not None and not (rod[0]<=x-OX<=rod[1] and rod[2]<=y-OY<=rod[3]): X[t][x,y]=rng.integers(0,2**64,(L,W),dtype=U)
    def fl(t,x,y,z,m=ALL): X[t][x+OX,y+OY,z+z0]^=m
    d1=[(0,0,1,0),(0,1,1,1),(0,1,1,-1),(1,1,1,0),(1,1,0,-1),(1,2,1,1)]
    for t,x,y,z in d1: fl(t,x,y,z)
    if two:
        for t,x,y,z in d1: fl(t,-4-x,2-y,H+z)
    for k,(qs,fs,ps) in enumerate(hist):
        b=bit(k)
        for s in qs:
            if s<=T: fl(0,-2,1,-s,b); fl(1,-2,1,1-s,b)
        for s in fs:
            if s<=T: fl(0,-1,2,s,b); fl(1,-1,2,s-1,b)
        for s in ps:
            if s<=T: fl(0,-3,0,H+s,b); fl(1,-3,0,H+s-1,b)
    ev=sorted(hand) if hand else []
    F=np.array([(t,-2+OX,1+OY,z+z0) for t,z in ev],np.int32).reshape(-1,4); M=alig((max(1,len(ev)),W))
    for i,e in enumerate(ev):
        for k in hand[e]: M[i]^=bit(k)
    return X,z0,L,F,M
def run(w,T,H,cells):
    X,z0,L,F,M=w; wc=np.array([(x+OX,y+OY,z+z0) for x,y,z in cells],np.int32); out=alig((T,len(cells),W))
    p=lambda a:a.ctypes.data_as(ctypes.c_void_p)
    zs=[c[2] for c in cells]
    lib.run(p(X[0]),p(X[1]),NX,NY,L,z0+min(zs),z0+max(zs),T,len(cells),p(wc),p(out),len(F),p(F),p(M))
    for n in range(T):                       # wrong = differs from the stripes
        for i,(x,y,z) in enumerate(cells):
            if (n//2+x+y)%2: out[n,i]^=ALL
    return np.unpackbits(out.view(np.uint8).reshape(T,len(cells),W*8),axis=2,bitorder='little').astype(bool)   # [tick,cell,history]
def ticks(r,i,k): return np.nonzero(r[:,i,k])[0].tolist()
