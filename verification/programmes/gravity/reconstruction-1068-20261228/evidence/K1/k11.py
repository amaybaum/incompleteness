import numpy as np
rng=np.random.default_rng(5)
# B exact Jordan structure, box 4x4x2-periodic-even: use side 4 cubed, 3T integer, ranks modulo two large primes
def rank(A,p):
    A=[[int(v)%p for v in r] for r in A];A=np.array(A,dtype=object);r=0;n=len(A)
    for c in range(A.shape[1]):
        k=next((i for i in range(r,n) if A[i,c]),None)
        if k is None: continue
        A[[r,k]]=A[[k,r]];A[r]=A[r]*pow(int(A[r,c]),-1,p)%p
        for i in range(r+1,n):
            if A[i,c]:A[i]=(A[i]-A[i,c]*A[r])%p
        r+=1
    return r
def box(L,lazy=False):
    n=L**3;M=np.zeros((n,n),int);f=lambda i,j,k:(i%L)*L*L+(j%L)*L+k%L
    for i in range(L):
     for j in range(L):
      for k in range(L):
       for d in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)):
        M[f(i,j,k),f(i+d[0],j+d[1],k+d[2])]+=1
    return M
p=2**61-1;L=4;n=L**3;M0=box(L);I=np.eye(n,dtype=int);Z=0*I
for nm,M,D in(("selected",M0,3),("lazy",M0+6*I,6)):
    T=np.block([[M,-D*I],[D*I,Z]]);J=np.eye(2*n,dtype=int)*D
    for e in(1,-1):
        A=T-e*J;A2=A@A;print(nm,"eig",e,"dim ker, ker^2:",2*n-rank(A,p),2*n-rank(A2,p))
    if nm=="selected":print("  plane T^2=1: dim",2*n-rank(T@T-D*D*np.eye(2*n,dtype=int),p))
# C branch choices for complex field (one tick) and real field (two ticks), 1D-diagonal of 3D symbol via 3D FFT
def tails(kind,L):
    k=2*np.pi*(np.arange(L))/L;c=np.cos(k);K=c[:,None,None]+c[None,:,None]+c[None,None,:]
    s=2*K/3 if kind!="lazy" else 1+K/3
    w=np.arccos(np.clip(s/2,-1,1));sn=np.sin(w);ok=sn>1e-9;sn1=np.where(ok,sn,1)
    # X = al + be*(T-T^-1)/2 ; eigen of (T-T^-1)/2 = +-i sin w
    if kind=="lazy": al=0*w;be=np.where(ok,w/sn1,1)
    if kind=="cplx": # far half: eigenvalues i w, i(2pi-w) -> i pi - (pi-w)/sin w *...
        far=w>np.pi/2;al=np.where(far,1j*np.pi,0);be=np.where(far,-np.where(ok,(np.pi-w)/sn1,1),np.where(ok,w/sn1,1))
    if kind=="two":
        far=w>np.pi/2;al=0*w;be=np.where(far,-2*np.where(ok,(np.pi-w)/sn1,1),2*np.where(ok,w/sn1,1))
    # check exp X
    err=0
    for q in range(300):
        i=tuple(rng.integers(0,L,3)) if q>1 else ((0,0,0),(L//2,)*3)[q]
        T=np.array([[s[i],-1],[1,0]]);X=(al[i]*np.eye(2)+be[i]*(T-np.linalg.inv(T))/2).astype(complex)
        Y=X/1024;R=np.eye(2)+0j;t=R.copy()
        for j in range(1,12):t=t@Y/j;R=R+t
        for _ in range(10):R=R@R
        err=max(err,abs(R-(T@T if kind=="two" else T)).max())
    g=abs(np.fft.ifftn(be));r=np.minimum(np.arange(L),L-np.arange(L));R=np.sqrt(r[:,None,None]**2+r[None,:,None]**2+r[None,None,:]**2)
    print(kind,"L",L,"exp err %.1e"%err,"max|be| %.2f min be %.2f"%(abs(be).max(),be.min()),"max entry in shells r=4,8,16,24:",["%.1e"%g[(R>=a-.5)&(R<a+1.5)].max() for a in(4,8,16,24) if a<=L//2],"abs sum %.2f"%g.sum())
for kd in("lazy","cplx","two"):
    for L in(24,48,96) if kd!="lazy" else (48,):tails(kd,L)
# A two oscillators: T turns the first only
def act(z):return (z[0]**2+z[1]**2)/2,(z[2]**2+z[3]**2)/2
def turn(z,a,b):
    return np.array([np.cos(a)*z[0]+np.sin(a)*z[1],-np.sin(a)*z[0]+np.cos(a)*z[1],np.cos(b)*z[2]+np.sin(b)*z[3],-np.sin(b)*z[2]+np.cos(b)*z[3]])
m=0
for _ in range(200):
    z=rng.normal(size=4);f=lambda z:turn(z,np.sin(3*act(z)[0]*act(z)[1])+act(z)[0],np.cos(act(z)[0]-2*act(z)[1]))
    m=max(m,abs(turn(f(z),1,0)-f(turn(z,1,0))).max())
print("A commutes with action-dependent turns",m)
# central ambiguity T vs -T^-1
s=.7;T=np.array([[s,-1],[1,0]]);S=-np.linalg.inv(T);print("central same for -T^-1:",abs((T-np.linalg.inv(T))-(S-np.linalg.inv(S))).max())
