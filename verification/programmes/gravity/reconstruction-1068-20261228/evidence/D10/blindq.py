import numpy as np
from weyl import *
rng=np.random.default_rng(3); L=50;Q=np.longdouble;r2=Q(1)/np.sqrt(Q(2))
V=[r2*np.array([[1,1],[-1,1]],dtype=np.clongdouble),r2*np.array([[1,1],[-1j,1j]],dtype=np.clongdouble),np.array([[0,1],[1,0]],dtype=np.clongdouble)]
ax=lambda f,s,a:np.roll(f,s,a)
def lap(f): return sum(ax(f,1,a)+ax(f,-1,a) for a in range(3))-6*f
def walk(p):
    for a in (2,1,0):
        v=V[a]; m=p@v[:,0].conj(); q=p@v[:,1].conj()
        p=ax(m,-1,a)[...,None]*v[:,0]+ax(q,1,a)[...,None]*v[:,1]
    return p
def onsite(s):
    p,c,f=s; return [walk(p*np.exp(-.3j*(abs(c)**2).sum(-1,keepdims=True))),walk(c*np.exp(-.5j*(abs(p)**2).sum(-1,keepdims=True))),f]
def blind1(s):
    p,c,f=s; g1,g2,g3=.02,.013,.02
    def X(p,c): return c-1j*g1*lap(f[...,None]*lap(p))
    def Y(p,c): return p-1j*g2*lap(f.conj()[...,None]*lap(c))
    c=X(p,c);p=Y(p,c); f=f-1j*g3*(lap(p).conj()*lap(c)).sum(-1); p=Y(p,c);c=X(p,c)
    return [walk(p),walk(c),f]
LL=48
def blind2(s):
    p,c,f=s; p=p.copy();c=c.copy(); n=p.shape[0]; idx=np.arange(n)
    for a in range(3):
        for r in range(3):
            mask=((idx%3==r)&(idx>0)&(idx<n-1)).reshape([-1 if i==a else 1 for i in range(3)]+[1])
            A_=(ax(p,1,a)+ax(p,-1,a)-2*p)*mask; B_=(ax(c,1,a)+ax(c,-1,a)-2*c)*mask
            da=A_*(np.exp(-.3j*(abs(B_)**2).sum(-1,keepdims=True))-1)/6; db=B_*(np.exp(-.5j*(abs(A_)**2).sum(-1,keepdims=True))-1)/6
            p=p+ax(da,1,a)+ax(da,-1,a)-2*da; c=c+ax(db,1,a)+ax(db,-1,a)-2*db
    return [walk(p),walk(c),f]
N=lambda *s:(rng.normal(size=s)+1j*rng.normal(size=s)).astype(np.clongdouble)*r2
x=(np.arange(L)-L//2).astype(Q); G=np.meshgrid(x,x,x,indexing='ij')
def aff(): return (N(2)+sum(g[...,None]*N(2)*Q(.25) for g in G))
for name,F in(("ONSITE",onsite),("BLIND1",blind1),("BLIND2",blind2)):
    z=.15 if name=='BLIND1' else 1; p,c,f=z*N(L,L,L,2),z*N(L,L,L,2),z*N(L,L,L); s1,s2=aff(),aff()
    a=[p,c,f];b=[p+s1,c+s2,f]; q=[p,c]; n0=sum((abs(u)**2).sum() for u in a)
    for t in range(2): a=F(a);b=F(b);s1,s2=walk(s1),walk(s2);q=[walk(u) for u in q]
    I=slice(23,27)
    e=max(abs((b[i]-a[i]-s)[I,I,I]).max() for i,s in ((0,s1),(1,s2)))
    print(name,"error on affine part %.2e"%e,"| size of affine part %.2f"%abs(s1[I,I,I]).max(),"| effect of interaction on noise %.2f"%abs((a[0]-q[0])[I,I,I]).max(),"| norm ratio %.12f"%(sum((abs(u)**2).sum() for u in a)/n0))
