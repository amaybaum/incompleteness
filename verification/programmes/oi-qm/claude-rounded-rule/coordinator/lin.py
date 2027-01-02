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
for name in("warm","random"):
    m=np.zeros((L,)*3);q=m.copy();pr=[]
    for k in range(n):
        if name=="warm":
            w=[rng.integers(-1,2,g.shape).astype(np.int32) for _ in"ab"]
            f=rd(g+w[0],g+w[1])-0.0
        else:
            f=lin(g.astype(float),g.astype(float),1)
        d=f-l; m+=d;q+=d*d; pr.append((f*l).sum()/N)
    m/=n; v=(q/n-m*m)*n/(n-1)
    D=(m*m).sum()-v.sum()/n; err=np.sqrt(2)*v.sum()/n/np.sqrt(L**3)
    pr=np.array(pr); print(name,"D %.4f +- %.4f"%(D/N,err/N),"projection %.4f +- %.4f"%(pr.mean(),pr.std()/np.sqrt(n)),"noise per cell %.3f"%v.mean())
