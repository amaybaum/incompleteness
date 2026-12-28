# independent checks by the second critic
import numpy as np, itertools
from math import log2
def h(p): return 0. if p<=0 or p>=1 else -p*log2(p)-(1-p)*log2(1-p)
def g(e): return 1-h((1-e)/2)
c=.8
def H(k,w):
    p=np.bincount(np.unique(k,return_inverse=True)[1],w);p=p[p>0];return -(p*np.log2(p)).sum()
def absorb(R,t,al):
    L=R+t;n=2*L+1;N=2*n;ix=np.arange(1<<N,dtype=np.uint32);w=np.ones(1<<N)
    pad=t+1;x0={};xm={}
    for i in range(-L-2*pad,L+2*pad+1):
        if abs(i)<=L:
            e=c*(1+abs(i))**-al
            xm[i]=((ix>>(i+L))&1).astype(np.uint8);x0[i]=((ix>>(i+L+n))&1).astype(np.uint8)
            for b in(xm[i],x0[i]): w*=np.where(b==1,(1-e)/2,(1+e)/2)
        else: xm[i]=x0[i]=np.zeros(1<<N,np.uint8)
    a,b=xm,x0;P=[a[i] for i in range(-R,R+1)]+[b[i] for i in range(-R,R+1)]
    for s in range(t):
        # natural update of the window is read, then outgoing waves are set to 0
        d={i:a[i]^b.get(i-1,0*a[i])^b.get(i+1,0*a[i]) for i in a}
        P+=[d[i] for i in range(-R,R+1)]
        d[R]=b[R+1];d[-R]=b[-R-1];a,b=b,d
    W=range(-R,R+1);A=[a[i] for i in W]+[b[i] for i in W]
    Y=[z[i] for z in(a,b) for i in range(-L,L+1) if abs(i)>R]   # sites beyond L: extra known bits, no news
    Y+=[z[i] for z in(a,b) for i in a if abs(i)>L and z[i].any()]
    def key(r):
        k=np.zeros(1<<N,np.uint64)
        for v in r:k=(k<<np.uint64(1))|v
        return np.unique(k,return_inverse=True)[1].astype(np.int64)
    kP,kA,kY=key(P),key(A),key(Y);j=lambda u,v:u*(v.max()+1)+v
    HP,HA,HY,PY,AY=H(kP,w),H(kA,w),H(kY,w),H(j(kP,kY),w),H(j(kA,kY),w)
    return HP+HY-PY,HA+HY-AY
def G(R,t,al):
    e=lambda j:c*(1+j)**-al;p=lambda j:e(j)*e(j+1);r=range
    return 2*(sum(g(e(j))for j in r(R+1,R+t))+sum(g(e(j))for j in r(R+2,R+t+1))-sum(g(p(j))for j in r(R+1,R+t))-sum(g(p(j))for j in r(R,R+t)))
for al in(.3,1.):
    for t in(1,2,3):
        i,k=absorb(1,t,al);print('absorber',al,t,'I(P;Y)-(2+G)=%.1e'%(i-2-G(1,t,al)),'I(A;Y)=%.4f kept=%.4f'%(k,i-k))
for al in(.3,.5,.75,1.): print('G',al,[round(G(1,t,al),3) for t in(10,100,1000,10000)])
# gain for 'dies when both inputs are 1', tau=1,R=1
for al in(.5,.75,1.):
    k=2+np.arange(0.,10**4)+1;d=c*c*((1+k)*k)**-al;print('gain',al,np.exp(np.log((1-(1-d)**2/4)/.75).sum()),'max',np.exp(2*np.log1p(d).sum()))
print('p',2**-6*.75**20,20*log2(3))
# one flip, c=.8, alpha=1: exact-ish best error by convolution of log ratio on a fine grid
for al,s in((1.,1000),(1.,4000)):
    i=np.arange(-(s-1),s);e=c*(1.+abs(i))**-al;l=np.log((1+e)/(1-e));M=1<<16;dx=60/M
    f=np.fft.fftfreq(M,dx);F=np.ones(M,complex)
    for q,u in zip(e,l):F*=(1+q)/2*np.exp(-2j*np.pi*f*u)+(1-q)/2*np.exp(2j*np.pi*f*u)
    # lattice smoothing by a narrow Gaussian
    F*=np.exp(-2*(np.pi*f*.01)**2);d=np.real(np.fft.ifft(F));x=np.fft.fftfreq(M,1/M)*dx;d/=d.sum()
    print('late flip err',al,s,(d/(1+np.exp(np.abs(x)))).sum())
# 3D: size and radial growth of the pulled-back set at s=2^k
def st(a,b):
    o=set(a)
    for v in b:
        for k in range(3):
            for q in(1,-1):
                u=list(v);u[k]+=q;o^={tuple(u)}
    return o
a,b=set(),{(0,0,0)}
for s in range(1,17):
    if s in(2,4,8,16):
        U=[a,b];print('3D',s,len(a)+len(b),(6**(int(log2(s))+1)-1)//5,[sum(max(map(abs,v))<=2**m for z in U for v in z) for m in range(int(log2(s))+1)])
    a,b=b,st(a,b)
