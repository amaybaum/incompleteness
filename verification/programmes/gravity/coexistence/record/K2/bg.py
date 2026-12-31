import numpy as np
R=lambda m:(m+1)//3
class BG:
    def __init__(s,lat,bits,q=2):
        s.a,s.b,s.c,s.d,s.e,s.f=lat;s.q=q;s.s=[int(c) for c in bits];s.V=len(s.s)
    def idx(s,x,y,z):
        k=z//s.f;z=z-k*s.f;x=x-k*s.d;y=y-k*s.e;k=y//s.c;y=y-k*s.c;x=x-k*s.b;x=x%s.a;return (z*s.c+y)*s.a+x
    def grid(s,n,o=(0,0,0)):
        x,y,z=np.indices(n);return s.idx(x-o[0],y-o[1],z-o[2]),(x+y+z-sum(o))%2
def nbs(X):
    S=np.zeros(X.shape,int)
    P=np.pad(X,1,mode='edge')
    return P[2:,1:-1,1:-1]+P[:-2,1:-1,1:-1]+P[1:-1,2:,1:-1]+P[1:-1,:-2,1:-1]+P[1:-1,1:-1,2:]+P[1:-1,1:-1,:-2]
