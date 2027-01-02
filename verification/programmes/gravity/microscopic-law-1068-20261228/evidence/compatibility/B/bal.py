import numpy as np
r=np.random.default_rng(1); d=3; L=4
def nb(a): return [np.roll(a,-s,i) for i in range(d) for s in (1,-1)]     # value at n+s*e_i
def cur(x,y,f): # list over (i,s) of flow n -> n+s e_i
    return [f(x,y,X,Y) for X,Y in zip(nb(x),nb(y))]
def step(x,y):
    z=sum(np.exp(1j*X) for X in nb(x)); ph=np.angle(z)
    return np.where(abs(z)<1e-12,y,2*ph-y),z,ph
e=lambda x,y:sum(1-np.cos(x-Y) for Y in nb(y)); p=lambda x,y:sum(np.sin(x-Y) for Y in nb(y))
J=lambda x,y,X,Y:np.cos(X-y)-np.cos(x-Y); K=lambda x,y,X,Y:np.sin(x-Y)-np.sin(X-y)
Jb=lambda x,y,X,Y:2*np.sin(x-y)*np.sin(x-X)
def res(name,x,y):
    n,z,ph=step(x,y)
    de=e(n,x)-e(x,y); m=lambda a:abs(a).max()
    print(name,'min|z| %.1e'%abs(z).min(),'E %.1e P %.1e'%(m(de+sum(cur(x,y,J))),m(p(n,x)-p(x,y)+sum(cur(x,y,K)))),
     'CONTROLS sign %.2f present-only %.2f'%(m(de-sum(cur(x,y,J))),m(de+sum(cur(x,y,Jb)))), 'min e %.2e'%e(x,y).min())
    for i in range(d):
        G=lambda a,b:(np.cos(np.roll(a,-1,i)-b)-np.cos(a-np.roll(b,-1,i))).sum()
        s=2*(np.cos(y-ph)*(np.cos(np.roll(x,1,i)-ph)-np.cos(np.roll(x,-1,i)-ph))).sum()
        print('   total current axis',i,'change %.6f formula %.6f'%(G(n,x)-G(x,y),s))
S=(L,)*d; x,y=r.uniform(-np.pi,np.pi,(2,)+S); res('hot',x,y)
x,y=.5*r.normal(size=(2,)+S); res('warm',x,y)
x=np.zeros(S); q=np.array([0,np.pi,.7,.7+np.pi,-1.1,-1.1+np.pi]); c=(1,1,1)
for a,v in zip([(2,1,1),(0,1,1),(1,2,1),(1,0,1),(1,1,2),(1,1,0)],q): x[a]=v
y=r.uniform(-3,3,S); print('neighbour sum at c',abs(step(x,y)[1][c])); x2=step(x,y)[0]
print('zero-field cell: residue E %.1e, present-only %.2f'%(abs(e(x2,x)-e(x,y)+sum(cur(x,y,J)))[c],abs(e(x2,x)-e(x,y)+sum(cur(x,y,Jb)))[c]))
# wave rule, real numbers, energy density 1/2 sum (x-Y)^2
x,y=r.normal(size=(2,)+S); n=sum(nb(x))/d-y; ew=lambda x,y:sum((x-Y)**2 for Y in nb(y))/2
print('wave rule local residue %.1e'%abs(ew(n,x)-ew(x,y)+sum(cur(x,y,lambda x,y,X,Y:((x-Y)**2-(X-y)**2)/2))).max(),
 'total current change %.1e'%max(abs(((np.roll(n,-1,i)*x-n*np.roll(x,-1,i))-(np.roll(x,-1,i)*y-x*np.roll(y,-1,i))).sum()) for i in range(d)))
# V2 and V3
Q=64; u=2*np.pi/Q; jx,jy=r.integers(0,Q,(2,)+S); tab=np.rint(1000*(1-np.cos(u*np.arange(Q)))).astype(int)
z=sum(np.exp(1j*u*X) for X in nb(jx)); ph=np.angle(z); c0=np.rint(2*ph/u).astype(int); jn=(c0-jy)%Q
a,b,n=u*jx,u*jy,u*jn; ra=e(n,a)-e(a,b)+sum(cur(a,b,J)); print('V2 residue max %.3f mean %.4f; formula error %.1e'%(abs(ra).max(),ra.mean(),abs(ra-abs(z)*(np.cos(ph-b)-np.cos(n-ph))).max()))
et=lambda x,y:sum(tab[(x-Y)%Q] for Y in nb(y)); D=r.integers(0,2001,S); h=et(jy,jx)  # tab even: sum_m e(x_m-y_n)
D2=D+h-et(jn,jx); ok=(D2>=0)&(D2<=2000); jn=np.where(ok,jn,jy); D2=np.where(ok,D2,D)
Jt=sum(cur(jx,jy,lambda x,y,X,Y:tab[(x-Y)%Q]-tab[(X-y)%Q])); n=u*jn
print('V3 integer residue',abs(et(jn,jx)+D2-et(jx,jy)-D+Jt).max(),'without register',abs(et(jn,jx)-et(jx,jy)+Jt).max(),'refused',(~ok).mean(),'charge residue %.3f'%abs(p(n,a)-p(a,b)+sum(cur(a,b,K))).max())
# long wave
for LL in (16,32,64):
    k=2*np.pi/LL*np.array([1,2,0]); w=np.arccos(np.cos(k).mean()); A=1e-3; f=lambda v,t:A*np.cos(k @ np.array(v)-w*t); g=lambda v,t:-A*np.sin(k @ np.array(v)-w*t)
    I=np.eye(3); n0=np.array([3.,1,0]); t=2.; T=lambda v,t:((w*g(v,t))**2+(k @ k)*g(v,t)**2/d)/2; c=2*w*w/2*A*A/2*2*d/2
    ee=sum(1-np.cos(f(n0,t)-f(n0+s*I[i],t-1)) for i in range(3) for s in (1,-1)); jj=np.cos(f(n0+I[1],t)-f(n0,t-1))-np.cos(f(n0,t)-f(n0+I[1],t-1))
    v=n0+I[1]/2; T0=(w*g(v,t-.5))*(k[1]*g(v,t-.5))/d   # -c^2 phi_t phi_i ; phi_t=-w g, phi_i=k g
    print('L',LL,'(e-2dT00)/scale %.2e  (J-2dT0i)/scale %.2e'%((ee-6*T(n0,t-1))/(6*w*w*A*A),(jj-6*T0)/(6*w*w*A*A)))
