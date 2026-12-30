import numpy as np, itertools, math
from core import R
c=1/math.sqrt(3); L=1/(6*math.pi); binom=[1,4,6,4,1]
def modes(m):
    for j in itertools.product(range(-2,3),repeat=3):
        yield np.array(m)+j, np.prod([binom[2+x] for x in j])/16**3
def scal(m,N,t,speed=c):      # phi+i psi on the mesh at time t
    g=np.arange(N)/N; o=np.zeros((N,)*3,complex)
    for k,w in modes(m):
        e=[np.exp(2j*np.pi*k[i]*g) for i in range(3)]
        o+=w*np.exp(-2j*np.pi*speed*np.linalg.norm(k)*t)*e[0][:,None,None]*e[1][None,:,None]*e[2][None,None,:]
    return o
def target(m,N,t):            # E, cB from the prose formulas, mode by mode, for phi=Re Z, psi=Im Z=Re(-iZ)
    g=np.arange(N)/N; o=np.zeros((6,N,N,N))
    ex,ey=np.eye(3)[0],np.eye(3)[1]
    for k,w in modes(m):
        if not k.any(): continue
        K=2j*np.pi*k; W=-2j*np.pi*c*np.linalg.norm(k)
        A=np.cross(K,ex+L*ey*K[0]); Dd=np.cross(K,ex-L*ey*K[0])*(-1j)
        E=-W*A+c*np.cross(K,Dd); cB=c*np.cross(K,A)+W*Dd
        e=w*np.exp(W*t)*np.exp(2j*np.pi*k[0]*g)[:,None,None]*np.exp(2j*np.pi*k[1]*g)[None,:,None]*np.exp(2j*np.pi*k[2]*g)[None,None,:]
        for i,v in enumerate((*E,*cB)): o[i]+=(v*e).real
    return o
def evolve(x0,x1,q,n):   # returns slices 0..n
    out=[x0,x1]
    for _ in range(n-1):
        b=out[-1]; S=sum(np.roll(b,d,ax) for ax in range(3) for d in(1,-1)); out.append((R(S)-out[-2])%q)
    return out
def decode(X,M,N,n):     # five raw slices n-2..n+2 -> fields at n-1,n,n+1 (no clock used)
    d=lambda u,i:(np.roll(u,-1,i)-np.roll(u,1,i))*N/2
    curl=lambda v:np.array([d(v[2],1)-d(v[1],2),d(v[0],2)-d(v[2],0),d(v[1],0)-d(v[0],1)])
    ph,ps=[],[]
    for x in X:
        y=(x-4*M)/M; pos=y>0; a=np.where(pos,y-2,0);b=np.where(~pos,y+2,0)
        f=lambda u,m:np.where(m,u,(np.roll(u,1,0)+np.roll(u,-1,0))/2)
        ph.append(f(a,pos));ps.append(f(b,~pos))
    z=np.zeros_like(ph[0])
    A=[curl(np.array([u,L*d(u,0),z])) for u in ph];Dd=[curl(np.array([u,-L*d(u,0),z])) for u in ps]
    out=[]
    for i in(1,2,3):
        dt=lambda v:(v[i+1]-v[i-1])*N/2
        out.append(np.concatenate([-dt(A)+c*curl(Dd[i]),c*curl(A[i])+dt(Dd)]))
    return out,curl,d
def experiment(m,N,M,rounded=True,speed=c,noise=0):
    n=N//4;h=1/N; g=np.indices((N,)*3).sum(0)
    def raw(t,z): p=(g+t)%2; return 4*M+M*np.where(p==0,2+z.real,-2+z.imag)
    if rounded:
        S=evolve(*(np.rint(raw(t,scal(m,N,t*h))).astype(np.int64) for t in(0,1)),8*M,n+2)[n-2:]
    else: S=[raw(t,scal(m,N,t*h,speed)) for t in range(n-2,n+3)]
    Fs,curl,d=decode(S,M,N,n); F=Fs[1]; T=target(m,N,n*h); nr=lambda u:math.sqrt((u**2).sum())
    res=(Fs[2]-Fs[0])*N/2-np.concatenate([c*curl(F[3:]),-c*curl(F[:3])])
    div=max(abs(sum(d(F[k+i],i) for i in range(3))).max() for k in(0,3))/abs(F).max()
    return round(nr(F-T)/nr(T),4),round(.25*nr(res)/nr(F),4),div
if __name__=='__main__':
    for m in((3,0,0),(2,2,1)):
        for N in(24,48): print(m,N,'rounded',experiment(m,N,N**6)[:3],'same decoder on exact continuum samples (no lattice rule)',experiment(m,N,N**6,False)[:2],flush=True)
    m=(2,2,1);N=24
    print('decoder on a wave of speed 2c, no lattice rule: residual, divergence',experiment(m,N,N**6,False,2*c)[1:])
    for M in (1,2,8,64,1024,2**14,2**18): print('levels',8*M,experiment(m,N,M)[:2])
    rng=np.random.default_rng(0); X=[4*8+8*np.where((np.indices((N,)*3).sum(0)+t)%2==0,2,-2)+rng.integers(-8,9,(N,)*3) for t in range(5)]
    Fs,curl,d=decode(X,8,N,0); F=Fs[1]; print('decoder on white noise: rel. divergence',max(abs(sum(d(F[k+i],i) for i in range(3))).max() for k in(0,3))/abs(F).max()/N)
