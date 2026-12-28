import numpy as np
r=np.random.default_rng(4);L=32;V=L**3;k=2*np.pi/L;w=np.arccos((2+np.cos(k))/3);T=2*np.pi/w;q=2/27
nb=lambda x:sum(np.roll(x,s,a) for a in range(3) for s in(1,-1))
Ef=lambda x,y:float((x*x).sum()+(y*y).sum())-float((x*nb(y)).sum())/3
X=np.arange(L)[:,None,None]*np.ones((1,L,L))
for A in(20,60):
    ew=A*A*np.sin(w)**2;D=[]
    for run in range(48):
        ph=r.uniform(0,2*np.pi);x=np.rint(A*np.cos(k*X+ph)).astype(np.int64);y=np.rint(A*np.cos(k*X+ph+w)).astype(np.int64);E0=Ef(x,y);d=[]
        for t in range(1,int(round(4*T))+1):
            x,y=(nb(x)+1)//3-y,x
            if t in(int(round(T)),int(round(4*T))):d.append((Ef(x,y)-E0-q*V*t)/(ew*V))
        D.append(d)
    D=np.array(D)
    for i,n in enumerate((1,4)):
        t=round(n*T);print('A',A,'periods',n,'scatter %.5f'%D[:,i].std(ddof=1),'paper %.5f'%(np.sqrt(2*q*(ew*t+q*t*t/2)*V)/(ew*V)),'0.14sqrt(n)/A %.5f'%(.1397*n**.5/A),'mean %.5f +- %.5f'%(D[:,i].mean(),D[:,i].std(ddof=1)/48**.5),'mean heat itself %.4f'%(q*t/ew),flush=True)
