# World 1 as sealed: two-colour chequerboard, flip iff change of N can be paid by own store. Is N+stores conserved?
import numpy as np
def bend(o,p,q,r):
    s=o+p+q+r; return ((s==1)|(s==3))*1+2*((o==r)&(p==q)&(o!=p))
def dens(B):
    t=np.zeros(B.shape,int)
    for i,j in((0,1),(0,2),(1,2)):
        p=np.roll(B,1,i);q=np.roll(B,1,j);t+=bend(B,p,q,np.roll(p,1,j))
    return t
def dN(B):  # change of N if only this cell flips
    d=np.zeros(B.shape,int)
    for i,j in((0,1),(0,2),(1,2)):
        for a in(1,-1):
            for b in(1,-1):
                p=np.roll(B,a,i);q=np.roll(B,b,j);r=np.roll(p,b,j)
                d+=bend(1-B,p,q,r)-bend(B,p,q,r)
    return d
n=12;g=np.indices((n,)*3)
def go(cols,T=6):
    rng=np.random.default_rng(0);B=np.zeros((n,)*3,int);B[4:8,4:8,4:8]=1;S=rng.integers(0,13,(n,)*3);out=[]
    for t in range(T):
        for c in np.unique(cols):
            d=dN(B);f=(cols==c)&(S>=d);S=S-d*f;B=np.where(f,1-B,B)
        out.append(int(dens(B).sum()+S.sum()))
    return out
print("2 colours (as sealed): E =",go(g.sum(0)%2))
print("8 colours (control):   E =",go((g[0]%2)+2*(g[1]%2)+4*(g[2]%2)))
