"""Raw rounded rule, q=2, full 3-D, no use of the error law or of the Lean formula except for comparison."""
import numpy as np
def stripes(t,x,y,s):return ((t//2+x+y+s)%2).astype(np.uint8)
def step(a,b):
    S=sum(np.roll(b,k,i).astype(np.int16) for i in range(3) for k in(1,-1))
    return ((S+1)//3-a)%2
class World:
    """torus in x,y (even side), z long enough that nothing comes round"""
    def __init__(s,side,Z,bit,H=None):
        s.c=side//2;s.Z=Z
        g=np.arange(side)-s.c;s.x,s.y,s.z=np.meshgrid(g,g,np.arange(-Z,Z+1),indexing='ij')
        s.bit=bit;s.H=H;s.t=1
        s.a,s.b=s.ideal(0),s.ideal(1)
        if H is not None:s.a=s.a*(abs(s.z)<=H);s.b=s.b*(abs(s.z)<=H)
    def ideal(s,t):return stripes(t,s.x,s.y,s.bit)
    def flip(s,r):i=(r[0]+s.c,r[1]+s.c,r[2]+s.Z);s.b[i]^=1
    def flipa(s,r):i=(r[0]+s.c,r[1]+s.c,r[2]+s.Z);s.a[i]^=1
    def go(s,faults=()):
        s.a,s.b=s.b,step(s.a,s.b).astype(np.uint8);s.t+=1
        for r in faults:s.flip(r)
    def wrong(s):return s.b!=s.ideal(s.t)
    def read(s):
        v=[int(s.b[s.c+i,s.c,s.Z]^stripes(s.t,np.array(i),np.array(0),0)) for i in(0,1,2)];return int(sum(v)>=2)
def faultlist(rng,R,side,gap,T):
    t=2;L={}
    while t<T:
        L[t]=[(int(rng.integers(-side//2,side//2)),int(rng.integers(-side//2,side//2)),int(rng.integers(-R,R+1)))]
        t+=gap
    return L
def predicted(L,w):
    D=np.zeros_like(w.b,bool)
    for t0,l in L.items():
        if t0<=w.t:
            for x,y,z in l:
                k=w.t-t0
                for zz in{z+k,z-k}:D[x+w.c,y+w.c,zz+w.Z]=True
    return D
