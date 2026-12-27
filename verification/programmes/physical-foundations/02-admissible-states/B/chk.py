import numpy as np, itertools
from collections import Counter
rng=np.random.default_rng(1)
S=lambda f,s:np.roll(f,-1,s)      # value at n+s
B=lambda f,s:np.roll(f,1,s)       # value at n-s
div=lambda E:sum(E[s]-B(E[s],s) for s in range(3))
def loops(th):                    # -dV/dth of sum(1-cos plaquette)
    F=np.zeros_like(th)
    for s in range(3):
        for t in range(3):
            if t!=s:
                p=th[s]+S(th[t],s)-S(th[s],t)-th[t]
                F[s]+=-np.sin(p)+B(np.sin(p),t)
    return F
def step(x,xm,th,E,a,k,mu,c,react=1.):
    J=np.array([a*np.imag(np.exp(1j*th[s])*S(x,s)*np.conj(x)) for s in range(3)])
    R=div(E)-np.imag(x*np.conj(xm))
    G=np.array([S(R,s)-R for s in range(3)])
    E2=E+react*J+k*loops(th)+mu*G
    F=a*sum(np.exp(1j*th[s])*S(x,s)+B(np.exp(-1j*th[s])*x,s) for s in range(3))+c*x
    # matter reads present links
    return F-xm,x,th+E2,E2,R
def start(L,eps,neutral=True):
    x=eps*(rng.normal(size=(L,)*3)+1j*rng.normal(size=(L,)*3)); xm=eps*(rng.normal(size=(L,)*3)+1j*rng.normal(size=(L,)*3))
    th=eps*rng.normal(size=(3,)+(L,)*3); E=eps*rng.normal(size=(3,)+(L,)*3)
    if neutral:                    # shift xm along i x so total charge vanishes
        q=np.imag(x*np.conj(xm)).sum(); lam=q/(np.abs(x)**2).sum(); xm=xm+1j*lam*x
        # im(x conj(i lam x)) = -lam|x|^2
    return x,xm,th,E
L=6; a=.12; k=.12; c=2-6*a-.1
for name,mu,react in [('mutual',0,1),('cleaned',.08,1),('one-way (links ignore matter)',0,0)]:
    rng=np.random.default_rng(1); z=start(L,.1); R0=None
    for t in range(401):
        *z,R=step(*z,a,k,mu,c,react)
        if t==0:R0=R
        if t in(0,100,400):print(name,t,'max|R|=%.3e'%abs(R).max(),'max|R-R0|=%.3e'%abs(R-R0).max(),'max|x|=%.2f'%abs(z[0]).max())
# spectral prediction of slowest mode of the diffusion
print('slow factor^400 =%.3e'%((1-.08*(2-2*np.cos(2*np.pi/L)))**400))
# from a constrained start both laws coincide; transverse content stays
rng=np.random.default_rng(2); x,xm,th,E=start(L,.1)
rho=div(E)-np.imag(x*np.conj(xm)); K=2*np.pi*np.arange(L)/L
K2=sum((2-2*np.cos(q)) for q in np.meshgrid(K,K,K,indexing='ij')); K2[0,0,0]=1
f=np.fft.fftn(rho); f[0,0,0]=0; phi=np.real(np.fft.ifftn(f/K2))
E=E+np.array([S(phi,s)-phi for s in range(3)])
print('constrained start max|R|=%.1e'%abs(div(E)-np.imag(x*np.conj(xm))).max())
z1=z2=(x,xm,th,E)
for t in range(400):
    *z1,_=step(*z1,a,k,0,c); *z2,_=step(*z2,a,k,.08,c)
print('mutual vs cleaned after 400 ticks: max diff %.1e; mean E^2 now %.4f, at start %.4f'%(max(abs(u-v).max() for u,v in zip(z1,z2)),(z2[3]**2).mean(),(E**2).mean()))
# energy: linear wave x''=Bx-x_, one-way register h, with and without cleaning
def Bop(x):return a*sum(S(x,s)+B(x,s) for s in range(3))+c*x
for mu in(0,.08):
    rng=np.random.default_rng(3); xm=rng.normal(size=(L,)*3); x=rng.normal(size=(L,)*3); h=rng.normal(size=(3,)+(L,)*3)
    e=lambda x1,x0:x1**2+x0**2-x1*Bop(x0)
    ebar=e(x,xm).mean()
    for t in range(401):
        R=div(h)-(e(x,xm)-ebar)
        if t==0:R0=R
        if t in(0,400):print('energy register mu',mu,'t',t,'max|R|=%.2e max|R-R0|=%.2e'%(abs(R).max(),abs(R-R0).max()),'min e=%.2f'%e(x,xm).min(),'spread of e %.2f'%e(x,xm).std())
        x2=Bop(x)-xm
        # e_n(x2,x)-e_n(x,xm)= a sum_m (x_n xm_m - xm_n x_m)
        j=np.array([a*(x*S(xm,s)-xm*S(x,s)) for s in range(3)])
        h=h+j+mu*np.array([S(R,s)-R for s in range(3)]); xm,x=x,x2
# uniform law: fibres of the divergence, 2x2 torus, 8 links, q=3
cnt=Counter()
for h in itertools.product(range(3),repeat=8):
    H=np.array(h).reshape(2,2,2) if False else None
    g=lambda s,i,j:h[4*s+2*(i%2)+j%2]
    cnt[tuple((g(0,i,j)-g(0,i-1,j)+g(1,i,j)-g(1,i,j-1))%3 for i in(0,1) for j in(0,1))]+=1
print('fibres',len(cnt),set(cnt.values()),'all sums zero',all(sum(k)%3==0 for k in cnt))
# exact restoration by a merging local rule on a ring (whole numbers): + units go right, - units go left
def rstep(h,q):
    n=len(h); R=[h[i]-h[i-1]-q[i] for i in range(n)]; h=list(h)
    for i in range(n):
        p=(R[i]>0); m=(R[(i+1)%n]<0)
        if p or m:h[i]-=1          # at most one unit crosses the link i -> i+1
    return h,R
bad=0;tot=0;worst=0
for L1 in(4,5,6,7):
    for r in itertools.product((-1,0,1),repeat=L1):
        if sum(r):continue
        for q in ([0]*L1,[1,-1]+[0]*(L1-2)):
            h=[0]*L1
            for i in range(1,L1):h[i]=h[i-1]+r[i]+q[i]
            tot+=1
            for t in range(3*L1):
                h2,R=rstep(h,q)
                if not any(R):break
                h=h2
            worst=max(worst,t/L1)
            if any(R):bad+=1
print('ring rule: starts',tot,'not restored',bad,'worst ticks/L',worst)
W=[]
for L2 in(16,32,64):
    K=2*np.pi*np.arange(L2)/L2;K2=sum((2-2*np.cos(q)) for q in np.meshgrid(K,K,K,indexing='ij'));K2[0,0,0]=np.inf;W.append((1/K2).mean()/3)
print('mean E^2 per link / background variance, sides 16,32,64:',np.round(W,4))
