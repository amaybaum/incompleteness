import numpy as np,sys
A=float(sys.argv[1]); n=int(sys.argv[2]); L=48; T=30; rng=np.random.default_rng(int(sys.argv[3]))
x=np.arange(L)-L//2; r2=x[:,None,None]**2+x[None,:,None]**2+x[None,None,:]**2
g=np.rint(A*np.exp(-r2/18)).astype(np.int32)
def S(b): return sum(np.roll(b,s,ax) for ax in range(3) for s in(1,-1))
def lin(a,b,src=None):
    for t in range(T):
        c=S(b)/3-a
        if src: c+=rng.integers(-1,2,c.shape)/3
        a,b=b,c
    return b
def rd(a,b):
    for t in range(T): a,b=b,(S(b)+1)//3-a
    return b
l=lin(g.astype(float),g.astype(float)); N=(l**2).sum()
c=rd(g,g); print("A",A,"linear norm",round(N,2),"cold D %.4f"%(((c-l)**2).sum()/N))
X,Y,Z=np.meshgrid(x,x,x,indexing="ij"); ck=1-2*((X+Y+Z)&1)
def clean(d): d=d-d.mean(); return d-ck*(d*ck).mean()
print("cold projection %.3f"%((c*l).sum()/N))
G=12
for name in("warm","random"):
    sm=np.zeros((G,)+g.shape); sq=np.zeros(G); pr=np.zeros(G); ng=n//G
    for k in range(n):
        if name=="warm":
            w=[rng.integers(-1,2,g.shape).astype(np.int32) for _ in"ab"]; f=rd(g+w[0],g+w[1])
        else: f=lin(g.astype(float),g.astype(float),1)
        d=clean(f-l); j=k%G; sm[j]+=d; sq[j]+=(d*d).sum(); pr[j]+=(d*l).sum()/N/ng
    tot=sm.sum(0); est=lambda t,q,m:((t*t).sum()-q)/(m*(m-1))/N
    D=est(tot,sq.sum(),n); J=np.array([est(tot-sm[j],sq.sum()-sq[j],n-ng) for j in range(G)])
    print(name,"D %.5f +- %.5f"%(D,np.sqrt((G-1)/G*((J-J.mean())**2).sum())),"projection %.4f +- %.4f"%(1+pr.mean(),pr.std(ddof=1)/G**.5))
