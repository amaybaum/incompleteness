import numpy as np
def S(x):
    s=np.zeros_like(x)
    for i in range(x.ndim): s=s+np.roll(x,1,i)+np.roll(x,-1,i)
    return s
rng=np.random.default_rng(1)
# M(T)
def M(Ts,q=3):
    Tm=max(Ts);L=2*Tm+5;a=np.zeros((L,L),np.int64);b=a.copy();b[Tm+2,Tm+2]=1;out={};a_,b_=a,b # U_0
    prevnz=0;
    for t in range(1,Tm+1):
        a_,b_=b_,(S(b_)-a_)%q
        if t in Ts: out[t]=int(np.count_nonzero(b_))+int(np.count_nonzero(a_)) # x_T=U_T x_0 - U_{T-1} x_{-1}
    return out
Ts=[5,10,20,27,40,60];m=M(Ts);print('M',m)
om=np.exp(2j*np.pi/3)
for L in(128,256):
  for rho in(0.003,0.0):
    h=rng.integers(0,3,L);c=np.array([1,0,-1,0]*(L//4))
    pat=lambda t:(np.roll(h,t)[:,None]*c[None,:])%3
    res={t:[] for t in Ts}
    for rep in range(4 if L==128 else 1):
        nz=lambda:(rng.random((L,L))<rho)*rng.integers(0,3,(L,L))
        a=(pat(-1)+nz())%3;b=(pat(0)+nz())%3
        for t in range(1,61):
            a,b=b,(S(b)-a)%3
            if t in Ts:res[t].append((om**((b-pat(t))%3)).mean())
    print('L',L,'rho',rho,[(t,round(float(np.mean(res[t]).real),3),'pred',round((1-rho)**m[t],3)) for t in Ts])
# B
L=24;N=np.arange(L)
h=rng.integers(-3,4,L);c=np.array([1,2,-1,-2]*(L//4));a6=np.array([1,1,0,-1,-1,0]*(L//6))
n1,n2=np.meshgrid(N,N,indexing='ij')
f1=lambda t:h[(n1-t)%L]*c[n2]
f2=lambda t:h[(n1+n2-t)%L]*a6[(n1-n2)%L]
f0=lambda t:h[(n1-t)%L]
g=rng.integers(-3,4,(L,L));k1,k2,k3=np.meshgrid(N,N,N,indexing='ij')
f3=lambda t:(-1)**k3*g[(k1-t)%L,(k2+k3)%L]
def Sr(x,r): return sum(np.roll(x,r,i)+np.roll(x,-r,i) for i in range(x.ndim))
df=lambda f,r:int(np.abs(f(r)+f(-r)-Sr(f(0),r)).max())
print('defects (1)(2)(3)control',df(f1,1),df(f2,1),df(f3,1),df(f0,1),' dilation of (2) r=5,7,2:',df(f2,5),df(f2,7),df(f2,2))
# C
Tm=242;L=2*Tm+5;c0=Tm+2;a=np.zeros((L,L),np.int16);a[c0,c0]=2;b=S(a)*2%3 # C_0=2,C_1=D
r=[]
cnt=int(np.count_nonzero(b))
if cnt<=12:r.append((1,cnt))
for t in range(2,Tm+1):
    a,b=b,(S(b)-a)%3
    k=int(np.count_nonzero(b))
    if k<=12:r.append((t,k))
print('T with <=12 cells in tau^T+tau^-T:',r)
