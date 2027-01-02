from world import *
def dens(n0,w): return n0*(1-w)+w/2
class Dev:
    """bodies (cubes: corner, side, spin) in a box with open faces; vapour of single atoms; wrong share w in every variable of every cell"""
    def __init__(D,shape,bodies,n0,w,seed,vap=.01,bg=None):
        D.w=w;D.bw=w if bg is None else bg;D.n=dens(n0,w);rng=np.random.default_rng(seed);L.seed(seed+1)
        W=D.W=World(shape,n0,rng);W.m[:]=rng.random(W.sh)<vap;W.s[:]=rng.integers(0,2,W.sh);D.k=[]
        for c,R,s in bodies: D.k.append(W.block(c,[a+R for a in c],s))
        W.wrong(w)
    def go(D,T,*pulses,count=(),pu=.5): return D.W.feed(T,D.n,D.bw,pulses,pu,count)
    def mag(D,i=0): return D.W.mag(D.k[i])
def one(R,n0,w,seed,s0=0,pad=12,**k):
    S=R+pad;S+=-S%4;l=(S-R)//2;D=Dev((S,)*3,[((l,)*3,R,s0)],n0,w,seed,**k);D.R=R;D.full=(l,l+R,l,l+R);D.mid=(l+1,l+R-1)*2;return D
def write(D,T,col): D.go(T,(0,1.,col,D.full))
def read(D,T=20,col=1):
    a=D.go(T,(0,1.,col,D.mid),count=[(0,D.mid)]);b=D.go(D.W.sh[0]+20,count=[(0,D.mid)]);return (a+b)[0,col]/T/(D.R-2)**2
