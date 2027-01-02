import numpy as np, itertools
rng=np.random.default_rng(1)
def A(x,q): 
    return sum(np.roll(x,s,j) for j in range(x.ndim) for s in(1,-1))%q
# P1
def bal(d,q,D,bad=0,sgn=1):
    L=5; xs=[rng.integers(0,q,(L,)*d) for _ in range(2)]
    for t in range(6): xs.append((A(xs[-1],q)-xs[-2]+bad*xs[-1]**2)%q)
    ys=[D(xs,t) for t in range(5)]
    ok=True
    for t in range(1,4):
        w=lambda s: ys[s+1]*xs[s]-ys[s]*xs[s+1]
        div=0
        for j in range(d):
            J=ys[t]*np.roll(xs[t],-1,j)-np.roll(ys[t],-1,j)*xs[t]
            div=div+J-np.roll(J,1,j)
        ok&=bool(np.all((w(t)-w(t-1)+sgn*div)%q==0))
    return ok
Ds={'energy':lambda xs,t:xs[t+1],'mom':lambda xs,t:np.roll(xs[t],-1,0),'far':lambda xs,t:np.roll(xs[t],2,-1)}
for n,D in Ds.items():
    print('P1',n,[bal(d,q,D) for d in(1,2,3) for q in(2,5,6,16)],'ctl nonlinear',[bal(d,q,D,bad=1) for d in(1,2,3) for q in(5,6,16)],'ctl sign',[bal(d,q,D,sgn=-1) for d in(1,2,3) for q in(5,6,16)])
# P2: C_t(A) coefficients: C0=2,C1=A
for d in(1,2,3):
    T=16 if d<3 else 12; S=2*T+3
    for p in(2,3,5,7):
        z=np.zeros((S,)*d,int); c=T+1; o=(c,)*d
        a=z.copy(); a[o]=2; b=z.copy(); b[o]=1; b=A(b,p); mn=[];ok=True
        for t in range(1,T+1):
            mn.append(int((b%p!=0).sum()))
            for j in range(d):
                for s in(1,-1):
                    i=list(o); i[j]+=s*t; ok&=b[tuple(i)]%p==1
            a,b=b,(A(b,p)-a)%p
        print('P2',d,p,'axes=1',ok,'monomials',mn)
# P3
for d,q in((2,7),(3,7),(3,16)):
    for h in(2,5,8):
        L=48; perp=2*h+2*(h+6); n=np.arange(perp)-perp//2
        c1=np.where(n%4==0,1,np.where(n%4==2,-1,0)) if d==2 else None
        f=np.zeros(L,int); f[20:25]=[1,3,2,5,1]
        def prof(t,cut):
            g=np.roll(f,t)
            if d==2: pat=c1.copy()
            else: pat=np.outer(np.ones(perp,int),(-1)**(n%2))
            if cut:
                m=(abs(n)<=h); pat=pat*(m if d==2 else np.outer(m,m))
            return (g[:,None]*pat if d==2 else g[:,None,None]*pat)%q
        a,b=prof(0,1),prof(1,1); e0,e1=prof(0,0),prof(1,0); full=True; first=None
        m=perp//2
        for t in range(2,h+6):
            a,b=b,(A(b,q)-a)%q; e0,e1=e1,(A(e1,q)-e0)%q
            if perp%4==0 or d==3: full&=bool(np.all(e1==prof(t,0)))
            ctr=(slice(None),)+(m,)*(d-1)
            if first is None and np.any(b[ctr]!=prof(t,0)[ctr]): first=t
        print('P3 d',d,'q',q,'h',h,'perp',perp,'uncut exact',full,'first centre error t=',first)
# P4
def rank(M,p):
    M=M.copy()%p; r=0
    for c in range(M.shape[1]):
        piv=np.nonzero(M[r:,c])[0]
        if len(piv)==0: continue
        i=piv[0]+r; M[[r,i]]=M[[i,r]]; M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        o=M[:,c].copy(); o[r]=0; M=(M-np.outer(o,M[r]))%p; r+=1
        if r==M.shape[0]: break
    return r
def amat(d,L,asym=0):
    N=L**d; I=np.eye(N,dtype=int).reshape((N,)+(L,)*d)
    return sum(np.roll(I,s,j+1) for j in range(d) for s in((1,1) if asym else (1,-1))).reshape(N,N)
for asym in(0,1):
    eq=tot=nz=0
    for d,L in((1,9),(2,4),(2,5)):
        for p in(2,3,5):
            M=amat(d,L); N=len(M)
            if asym: M=M.copy(); M[0,1]+=1
            F=np.block([[np.zeros((N,N),int),np.eye(N,dtype=int)],[-np.eye(N,dtype=int),M]])%p
            P=np.eye(2*N,dtype=int)
            for t in range(1,13):
                P=P @ F%p
                m=rng.random(N)<rng.choice([.15,.5]); m2=np.concatenate([m,m])
                r1=rank(P[~m2][:,m2],p); r2=rank(P[m2][:,~m2],p); tot+=1; eq+=r1==r2; nz+=r1>0
    print('P4 asym',asym,'equal',eq,'of',tot,'nonzero',nz)
