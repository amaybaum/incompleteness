import numpy as np, itertools
def g(e): 
    e=np.asarray(e,float); return 1+((1-e)/2*np.log2((1-e)/2)+(1+e)/2*np.log2((1+e)/2))
c=.8
# (1) absorber is linear: propagate rows over F2 and get I(P;Y|A)=I(P;Y)-I(A;Y) for larger t, R=1
def absorber(R,t,al):
    ep=lambda i:c*(1+abs(i))**-al
    L=R+t+1;n=2*L+1;M=n+4*(t+1);o=M//2;pad=o-L
    a=np.zeros((M,2*n),int);b=a.copy()
    for k in range(n):a[pad+k,k]=1;b[pad+k,n+k]=1
    for s in range(t):
        d=a.copy();d[1:]^=b[:-1];d[:-1]^=b[1:];d[o+R]=b[o+R+1];d[o-R]=b[o-R-1];a,b=b,d
    A=np.array([a[i] for i in range(o-R,o+R+1)]+[b[i] for i in range(o-R,o+R+1)]) # rows over initial bits
    e=np.array([ep(k-L) for k in range(n)]*2);m=len(A)
    X=np.array(list(itertools.product((0,1),repeat=m)))
    C=(X @ A)%2
    H4=(-1.)**(X @ X.T)
    def ent(ch): p=np.clip(H4 @ ch/2**m,1e-300,1);return -(p*np.log2(p)).sum(0)
    HA=ent(np.prod(np.where(C==1,e,1),1))
    # given Y: known all bits except window (2 slices) and pairs x0(j),x-1(j+1), R<=|j|<=R+t-1 with known sum
    ix0=lambda j:n+L+j; ixm=lambda j:L+j
    pr=[(ix0(s*j),ixm(s*(j+1))) for s in(1,-1) for j in range(R,R+t)]
    free=[ixm(j) for j in range(-R,R+1)]+[ix0(j) for j in range(-R+1,R)]
    base=np.prod(np.where(C[:,free]==1,e[free],1),1)
    ch=base[:,None]; w=np.ones(1)
    for u,v in pr:
        eu,ev=e[u],e[v]; cu=(C[:,u]+C[:,v])%2       # sum r known; character sees X_u iff cu odd
        cols=[];ws=[]
        for sg in(1,-1):
            pb=(eu+sg*ev)/(1+sg*eu*ev); cols.append(ch*np.where(cu==1,pb,1)[:,None]);ws.append(w*(1+sg*eu*ev)/2)
        ch=np.hstack(cols);w=np.concatenate(ws)
    # sign from known sums does not change entropy
    HAY=(ent(ch)*w).sum()
    p=lambda j:ep(j)*ep(j+1); J=range
    G=2*(sum(g(ep(j))for j in J(R+1,R+t))+sum(g(ep(j))for j in J(R+2,R+t+1))-sum(g(p(j))for j in J(R+1,R+t))-sum(g(p(j))for j in J(R,R+t)))
    return HA-HAY,2+G-(HA-HAY),G
for al in(.25,.5,1.):
    print('absorber',al,[(t,)+tuple(round(float(x),4) for x in absorber(1,t,al)) for t in(1,2,3,4,6,8)],flush=True)
j=np.arange(3,4000001.)
for al in(.25,.5,1.):
    e=c*(1+np.arange(1,4000001.))**-al;q=e[:-1]*e[1:]
    for t in(10**2,10**4,10**6):
        G=2*(g(e[1:t]).sum()+g(e[2:t+1]).sum()-g(q[1:t]).sum()-g(q[0:t]).sum());print('  limit G',al,t,round(float(G),4),end='')
    print()
# (2) one coin flipped at the origin at time s, best decoder of whole field: error, by weighted sampling
rng=np.random.default_rng(1)
for al in(.25,.5,1.):
    r=[]
    for s in(1,10,100,1000,10000):
        i=np.concatenate([np.arange(-(s-1),s,2),np.arange(-(s-2),s-1,2)]).astype(float);assert len(i)==max(1,2*s-1)
        e=c*(1+abs(i))**-al;l=np.log((1+e)/(1-e));N=4000 if s<10000 else 1500
        S=np.empty(N)
        for k in range(0,N,250):
            U=rng.random((min(250,N-k),len(i)));S[k:k+250]=np.where(U<(1+e)/2,l,-l).sum(1)
        z=1/(1+np.exp(np.clip(np.abs(S),0,700)));B=np.exp(.5*np.log1p(-e*e).sum())
        r.append((s,'err %.4g+-%.1g'%(z.mean(),z.std()/N**.5),'bounds %.3g %.3g'%((1-np.sqrt(1-B*B))/2,B/2)))
    print('late flip',al,r,flush=True)
# (3) selection: ratio to a uniform surrounding for 'every input is 0' and for 'dies when both inputs are 1', after formation at tau, n ticks
for al in(.2,.25,.5,.75,1.):
    for tau in(1,100):
        out=[]
        for n in(100,10000,1000000):
            k=1+tau+np.arange(1.,n+1);d=c*c*((1+k)*k)**-al
            out.append((n,'%.4g'%np.exp(2*np.log1p(d).sum()),'%.4g'%np.exp(np.log((1-(1-d)**2/4)/.75).sum()),'%.3g'%(2*(d*d).sum())))
        print('select',al,tau,out)
