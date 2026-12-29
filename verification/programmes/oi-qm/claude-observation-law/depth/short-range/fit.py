import sys,numpy as np
d=np.array([[float(z) for z in l.split()] for l in sys.stdin if l.strip() and l[0].isdigit()])
def fit(y,k,n):
    t=np.arange(n);y=y[:n];best=None
    g=np.linspace(0,3*k,31);w=np.linspace(0,1.2*k,49)
    for _ in range(3):
        for G in g:
            for W in w:
                X=np.array([np.exp(-G*t)*np.cos(W*t),np.exp(-G*t)*np.sin(W*t)]);A=X @ X.T+1e-9*np.eye(2);c=np.linalg.solve(A,X @ y);r=y-c @ X;e=r @ r
                if best is None or e<best[0]:best=(e,G,W)
        dg=g[1]-g[0];dw=w[1]-w[0];g=np.linspace(max(0,best[1]-dg),best[1]+dg,9);w=np.linspace(max(0,best[2]-dw),best[2]+dw,9)
    return best[1],best[2],(best[0]/(y @ y))**.5
Z=2**.5 if len(sys.argv)>1 else 1
for c,L in ((1,64/Z),(2,256/Z)):
    k=2*np.pi/L;n=min(len(d),int(1.6*L/.707));G,W,e=fit(d[:,c],k,n)
    q=int(L/.707/2)
    print('  wavelength',L,'speed %.3f damping*period(.707) %.2f misfit %.2f; signal at 0, 1/2, 1 period: %s'%(W/k,G*L/.707,e,[round(float(d[i,c]),3) for i in (0,q,min(2*q,len(d)-1))]))
