"""Five kinds on a line: A+ A- (speed 1), B+ B- (speed 2), R (at rest). One reversible law.
Changes at one cell: A+A- <-> B+B-,  A+B- <-> A-R,  A-B+ <-> A+R  (and the same with full and empty exchanged)."""
import numpy as np, itertools
V=np.array([1,-1,2,-2,0]); PAIRS=[((0,1),(2,3)),((0,3),(1,4)),((1,2),(0,4))]
def table():
    t=np.arange(32)
    for a,b in PAIRS:
        x=sum(1<<i for i in a); y=sum(1<<i for i in b)
        t[x],t[y]=y,x; X,Y=31-x,31-y
        t[X],t[Y]=Y,X
    return t
def rank():
    r=[]
    for a,b in PAIRS:
        v=[0]*5
        for i in a: v[i]+=1
        for i in b: v[i]-=1
        r.append(v)
    return int(np.linalg.matrix_rank(np.array(r)))
def euler():
    n=np.ones(5); p=V.astype(float)        # equal occupation; two conserved densities
    chi=np.array([[n@n,0],[0,p@p]]); flux=np.array([[0,(V*n*p).sum()],[(V*p*n).sum(),0]])
    return flux @ np.linalg.inv(chi)          # d(N,P)/dt = -matrix d(N,P)/dx
def step(f,t):
    s=sum(f[i].astype(np.int64)<<i for i in range(5)); s=t[s]
    return [np.roll((s>>i)&1,V[i],axis=1) for i in range(5)]
def sound(kind,L,R,T,amp,rng):
    """disturb only the kinds in `kind`; follow the wave of the total number"""
    t=table(); x=np.arange(L); k=2*np.pi/L
    f=[(rng.random((R,L))<.5+(amp*np.cos(k*x) if i in kind else 0)).astype(np.int64) for i in range(5)]
    c=np.cos(k*x); out=[]
    for n in range(T):
        out.append(sum(g@c for g in f).mean()*2/L/amp); f=step(f,t)
    return np.array(out),k
def fit(y,skip):
    """damped cosine from the linear recurrence y(n+m)+B y(n-m)=C y(n)"""
    y=y[skip:]; best=None; m=max(1,len(y)//12); a,b,c=y[2*m:],y[m:-m],y[:-2*m]
    C,B=np.linalg.lstsq(np.stack([b,-c],1),a,rcond=None)[0]; r=np.sqrt(B)
    return np.arccos(np.clip(C/2/r,-1,1))/m,-np.log(r)/m
def survive(kind,D,L,R,rng):
    """share of a marked front of one kind that is still ahead of everything after D ticks"""
    t=table(); f=[(rng.random((R,L))<.5).astype(np.int64) for _ in range(5)]; f[kind][:,5]=1
    out=[]
    for n in range(1,D+1):
        f=step(f,t); out.append(2*(f[kind][:,5+n*V[kind]].mean()-.5))
    return out
if __name__=='__main__':
    rng=np.random.default_rng(3); t=table()
    print('undoes itself',bool((t[t]==np.arange(32)).all()),'independent changes',rank(),'conserved',5-rank()); print(euler())
    for kind in ((0,1),(2,3),(4,)):
        for L in (128,256):
            y,k=sound(kind,L,6000,int(1.6*L/2**.5),.15,rng); w,g=fit(y,L//16); print(kind,L,'speed',round(w/k,4),'damping',round(g,5),'start',round(y[0],3),round(y[L//16],3))
    print('front A',np.round(survive(0,8,64,60000,rng),3)); print('front B',np.round(survive(2,8,64,60000,rng),3))
