import numpy as np, itertools as it
r=np.random.default_rng(11)
def test(sh,zero):
    d=len(sh); cells=list(it.product(*map(range,sh))); N={}
    for n in cells: N[n]=[tuple((n[j]+(s if j==i else 0))%sh[j] for j in range(d)) for i in range(d) for s in (1,-1)]
    y={n:r.uniform(-9,9) for n in cells}; x={n:r.uniform(-9,9) for n in cells}
    if zero:   # exact zero sum: opposite neighbours differ by pi, cells with values 0/pi pattern
        x={n:np.pi*(sum(n)//2%2) for n in cells}
    X={};ph={};nz=0
    for n in cells:
        z=sum(np.exp(1j*x[m]) for m in N[n])
        if abs(z)<1e-9: X[n]=y[n]; ph[n]=y[n]; nz+=1
        else: ph[n]=np.angle(z); X[n]=2*ph[n]-y[n]
    e=lambda a,b,n:sum(1-np.cos(a[n]-b[m]) for m in N[n]); p=lambda a,b,n:sum(np.sin(a[n]-b[m]) for m in N[n])
    J=lambda n,m:np.cos(x[m]-y[n])-np.cos(x[n]-y[m]); K=lambda n,m:np.sin(x[n]-y[m])-np.sin(x[m]-y[n])
    R=max(abs(e(X,x,n)-e(x,y,n)+sum(J(n,m) for m in N[n])) for n in cells)
    Q=max(abs(p(X,x,n)-p(x,y,n)+sum(K(n,m) for m in N[n])) for n in cells)
    W=max(abs(e(X,x,n)-e(x,y,n)-sum(J(n,m) for m in N[n])) for n in cells)
    G=lambda a,b:sum(np.cos(a[N[n][0]]-b[n])-np.cos(a[N[n][1]]-b[n]) for n in cells)
    T=2*sum(np.cos(y[n]-ph[n])*(np.cos(x[N[n][1]]-ph[n])-np.cos(x[N[n][0]]-ph[n])) for n in cells)
    print(sh,'zero cells',nz,'e %.0e p %.0e wrong flow %.1f | total flow change %.3f, formula error %.0e'%(R,Q,W,G(X,x)-G(x,y),abs(G(X,x)-G(x,y)-T)))
for sh in ((5,4),(4,4,4)):
    for z in (0,1): test(sh,z)
