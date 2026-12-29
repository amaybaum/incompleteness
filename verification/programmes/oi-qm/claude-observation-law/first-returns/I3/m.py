import numpy as np
from d import st,coll,stream
import b as B
rng=np.random.default_rng(77)
def fit(x):
    X=np.stack([x[1:-1],-x[:-2]],1);co=np.linalg.lstsq(np.r_[X.real,X.imag],np.r_[x[2:].real,x[2:].imag],rcond=None)[0];z=np.roots([1,-co[0],co[1]]);return z[0]
L=256;G=np.indices((L,L));k=2*np.pi/L
# T1
amp=[];
for s in range(3):
    sg=np.sqrt(9*(1+.6*np.cos(4*k*G[0])));a=np.rint(rng.normal(0,1,(4,L,L))*sg).astype(int);x=[]
    for t in range(160): x.append(((a**2).sum(0)*np.cos(4*k*G[0])).mean());a=st(a,2)
    amp.append(x)
x=np.mean(amp,0);r=-np.polyfit(np.arange(5,120),np.log(abs(x[5:120])),1)[0];print('T1 start %.3f t=40 %.3f t=80 %.3f t=120 %.3f D=%.3f'%(x[0],x[40],x[80],x[120],r/(4*k)**2),'sign changes',int((np.diff(np.sign(x[:120]))!=0).sum()))
# T2
def st6(a):
    S=a.sum(0);m=S%3==0;V=S//3;o=a.copy();opp=[1,0,3,2,5,4]
    for c in range(6):o[c]=np.where(m,V-a[opp[c]],a[c])
    return np.concatenate([stream(o[:4],2),o[4:]])
a=np.rint(rng.normal(0,3,(6,L,L))+3*np.cos(k*2*G[0])).astype(int);E0=(a**2).sum();x=[]
for t in range(400):x.append((a.sum(0)*np.exp(-2j*k*G[0])).mean());a=st6(a)
z=fit(np.array(x));print('T2 speed %.4f damping/k^2 %.4f E kept'%(abs(np.angle(z))/(2*k),-np.log(abs(z))/(2*k)**2),(a**2).sum()==E0)
# T3
for name,mr,mj,T in(('rho4',1,0,3),('jx4',0,2,3),('hot',0,0,6)):
    a=np.rint(rng.normal(0,T,(4,L,L))+3*np.cos(2*k*G[0])+mr+mj*np.array([1,-1,0,0])[:,None,None]).astype(int);x=[]
    for t in range(400):x.append((a.sum(0)*np.exp(-2j*k*G[0])).mean());a=st(a,2)
    z=fit(np.array(x));print('T3',name,'speed %.4f damping/k^2 %.4f'%(abs(np.angle(z))/(2*k),-np.log(abs(z))/(2*k)**2))
# T4
for a0 in(2,4):
  for typ in('aa','0a'):
    u=np.zeros((25,)*3,int);v=u.copy();v[12,12,12]=a0
    if typ=='aa':u[12,12,12]=a0
    seen={};
    for t in range(400):
        key=u.tobytes()+v.tobytes()
        if key in seen: print('T4',a0,typ,'exactly periodic: from t=',seen[key],'period',t-seen[key]);break
        seen[key]=t;u,v=v,B.step('SITE',u,v)
        nz=np.argwhere((v!=0)|(u!=0)); assert len(nz)==0 or (nz.min()>2 and nz.max()<22)
    else: print('T4',a0,typ,'no recurrence')
M=140;c=M//2;u=np.zeros((M,)*3,int);v=u.copy();u[c,c,c]=v[c,c,c]=3;E=[]
for t in range(1,101):
    h=min(int(4+t*.75),c-2);sl=(slice(c-h,c+h+1),)*3
    v0=v[sl];w=u.copy();w[sl]=B.step('SITE',u[sl],v0);u,v=v,w
    if t%10==0:
        s2=(slice(c-h+1,c+h),)*3
        e=B.E3(u[sl],v[sl])/3;nz=np.argwhere(v!=0)-c;E.append((t,int(e),len(nz),int(abs(nz).max()),h))
print('T4 a=3 (t,energy,cells,max-norm radius,box)',E)
# T6
for d,L2 in((2,30),(3,12)):
    a=rng.integers(-5,6,(2*d,)+(L2,)*d);pl=np.indices((L2,)*d).sum(0)%L2
    P=lambda q:np.bincount(pl.ravel(),q.ravel().astype(float),L2).astype(int)
    p0=P(sum(a[2*j] for j in range(d)));c0=P(a[0]+a[3]);g=ctl=True
    for t in range(1,60):
        a=st(a,d);g&=bool(np.all(P(sum(a[2*j] for j in range(d)))==np.roll(p0,t)));ctl&=bool(np.all(P(a[0]+a[3])==np.roll(c0,t)))
    print('T6 d',d,'exact',g,'control',ctl)
