import numpy as np
r=np.random.default_rng(5);L=32;V=L**3;q=2/27
nb=lambda x:sum(np.roll(x,s,a) for a in range(3) for s in(1,-1))
Ef=lambda x,y:float((x*x).sum()+(y*y).sum())-float((x*nb(y)).sum())/3
G=np.indices((L,L,L))
for nm,kv,warm,As in(('warm axis',(1,0,0),1,(20,60)),('cold oblique',(1,2,3),0,(20,60))):
  kk=2*np.pi*np.array(kv)/L;w=np.arccos(np.cos(kk).sum()/3);T=2*np.pi/w;P=sum(kk[i]*G[i] for i in range(3))
  for A in As:
    ew=A*A*np.sin(w)**2;e0=4/3*warm;D=[]
    for run in range(48):
        ph=r.uniform(0,2*np.pi);x=np.rint(A*np.cos(P+ph)).astype(np.int64);y=np.rint(A*np.cos(P+ph+w)).astype(np.int64)
        if warm:x+=r.integers(-1,2,x.shape);y+=r.integers(-1,2,x.shape)
        E0=Ef(x,y);d=[]
        for t in range(1,int(round(4*T))+1):
            x,y=(nb(x)+1)//3-y,x
            if t in(int(round(T)),int(round(4*T))):d.append((Ef(x,y)-E0-q*V*t)/(ew*V))
        D.append(d)
    D=np.array(D)
    for i,n in enumerate((1,4)):
        t=round(n*T);print(nm,'A',A,'periods',n,'scatter %.5f'%D[:,i].std(ddof=1),'paper %.5f'%(np.sqrt(2*q*((ew+e0)*t+q*t*t/2)*V)/(ew*V)),'mean %.5f +- %.5f'%(D[:,i].mean(),D[:,i].std(ddof=1)/48**.5),'mean heat %.4f'%(q*t/ew),flush=True)
