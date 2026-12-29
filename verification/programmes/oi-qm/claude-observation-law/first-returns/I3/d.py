import numpy as np
def coll(a,d,floor=0):
    S=a.sum(0); V=S//d; m=(S%d==0) if not floor else np.ones_like(S,bool)
    b=np.empty_like(a)
    for j in range(d):
        b[2*j]=np.where(m,V-a[2*j+1],a[2*j]); b[2*j+1]=np.where(m,V-a[2*j],a[2*j+1])
    return b
def stream(a,d,inv=1):
    return np.stack([np.roll(a[2*j+s],inv*(1-2*s),j) for j in range(d) for s in(0,1)])
def st(a,d,floor=0): return stream(coll(a,d,floor),d)
def ring(d,L,m,pos,seed=None):
    a=np.zeros((2*d,)+(L,)*d,int); c=list(pos)
    def put(port,dx,dy,val):
        i=c.copy(); i[0]+=dx;i[1]+=dy; a[(port,)+tuple(x%L for x in i)]+=val
    # arriving at (0,0): from +x side moving -x (port1), from +y side moving -y (port3); at (1,1): port0, port2
    put(1,0,0,-m);put(3,0,0,m);put(0,1,1,-m);put(2,1,1,m)
    return a
if __name__=='__main__':
    rng=np.random.default_rng(3)
    for d in(2,3):
        L=8;a0=rng.integers(-4,5,(2*d,)+(L,)*d);a=a0.copy()
        inv=lambda a:(a.sum(),*[(a[2*j]-a[2*j+1]).sum() for j in range(d)],(a**2).sum())
        ok=True;loc=True
        for t in range(50):
            c=coll(a,d);loc&=bool(np.all(c.sum(0)==a.sum(0)) and np.all((c**2).sum(0)==(a**2).sum(0)) and all(np.all(c[2*j]-c[2*j+1]==a[2*j]-a[2*j+1]) for j in range(d)))
            a=stream(c,d)
        i1=inv(a)
        for t in range(50): a=coll(stream(a,d,-1),d)
        f=a0
        for t in range(5): f=st(f,d,1)
        g=d**7*a0; V=[]
        for t in range(7): V.append(g.sum(0)//d); g=st(g,d)
        lin=all(np.all(d*(V[t+1]+V[t-1])==sum(np.roll(V[t],s,j) for j in range(d) for s in(1,-1))) for t in range(1,6))
        print('R1 d',d,'nodewise',loc,'totals',inv(a0)==i1,'reversible',bool(np.all(a==a0)),'ctl floor E kept',inv(f)[-1]==inv(a0)[-1],'wave limit',lin)
        for m in(1,2,3,5):
            r=ring(d,8,m,(3,)*d);x=st(r,d);y=st(x,d);print('R2 d',d,'m',m,'period2',bool(np.all(y==r)),'moved',bool(np.any(x!=r)),'E',int((r**2).sum()))
    # R3
    for d,L,T in((2,256,700),(3,48,160)):
        G=np.indices((L,)*d)
        for m in ([(1,0),(2,0),(1,1),(2,2)] if d==2 else [(1,0,0),(1,1,0),(1,1,1)]):
            k=2*np.pi/L*np.array(m);ph=sum(k[j]*G[j] for j in range(d));kk=np.linalg.norm(k)
            a=np.rint(rng.normal(0,3,(2*d,)+(L,)*d)+3*np.cos(ph)).astype(int);b=[]
            for t in range(T): b.append((a.sum(0)*np.exp(-1j*ph)).mean());a=st(a,d)
            b=np.array(b);X=np.stack([b[1:-1],-b[:-2]],1);co=np.linalg.lstsq(np.r_[X.real,X.imag],np.r_[b[2:].real,b[2:].imag],rcond=None)[0]
            z=np.roots([1,-co[0],co[1]])[0];print('R3 d',d,m,'speed %.4f (1/sqrt d %.4f) damping/k^2 %.4f'%(abs(np.angle(z))/kk,d**-.5,-np.log(abs(z))/kk**2))
