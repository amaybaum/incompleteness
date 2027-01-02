"""Raw rule in 3-D, 64 worlds at once.  Source E in columns A=(0,0), B=(0,1): it counts signals that come along A (down) and B (up).
Contact C=(-1,0); new bit x on both lanes L1=(-2,0) (from below) and L2=(-1,-1) (from above); they meet at height 0."""
import numpy as np, random
U=np.uint64;ONE=~U(0)
NX,NY,OX,OY=9,8,5,4
def bg(t,Z): return np.fromfunction(lambda x,y,z:(t//2+x-OX+y-OY)%2,(NX,NY,Z),dtype=int).astype(bool)
def step(o,n):
    P=np.pad(n,1);i=slice(1,-1)
    a=[P[2:,i,i],P[:-2,i,i],P[i,2:,i],P[i,:-2,i],P[i,i,2:],P[i,i,:-2]]
    s0=np.zeros_like(n);s1=s0.copy();s2=s0.copy()
    for v in a: c=s0&v;s0=s0^v;d=s1&c;s1=s1^c;s2=s2|d       # s = 0..6 : s2=4s
    fire=(s1&~s2)|(s2&~s1&~s0)                              # 2,3 or 4
    return o^fire
def run(sig,T,H,src=True):
    """sig: list of (column x,y, height at slice 0, direction, 64-bit mask).  Returns marks w[t][x,y,z]"""
    Z=2*H+1;W=[]
    w=[np.zeros((NX,NY,Z),U) for _ in(0,1)]
    if src: w[0][OX,OY,H]^=ONE;w[1][OX,OY,H+1]^=ONE;w[1][OX,OY+1,H]^=ONE
    for x,y,z,d,m in sig: w[0][x+OX,y+OY,z+H]^=U(m);w[1][x+OX,y+OY,z+d+H]^=U(m)
    b=[np.where(bg(t,Z),ONE,U(0)) for t in range(4)]
    X=[w[0]^b[0],w[1]^b[1]];W=w[:]
    for t in range(2,T):
        X=[X[1],step(*X)];W.append(X[1]^b[t%4])
    return W
def bit(mask,k): return int(mask)>>k&1
def worlds(nb,seed=None):
    """64 words of nb bits, column masks; all words if nb<=6, else random"""
    r=random.Random(seed);w=[[(k>>i)&1 if nb<=6 else r.randint(0,1) for i in range(nb)] for k in range(64)]
    return w,[sum(w[k][i]<<k for k in range(64)) for i in range(nb)]
def lanes(t1,Q,masks): return [s for j,m in enumerate(masks) for s in((-2,0,-(t1+Q*j),1,m),(-1,-1,t1+Q*j,-1,m))]
