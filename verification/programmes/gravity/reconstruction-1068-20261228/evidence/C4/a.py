import numpy as np, itertools
rng=np.random.default_rng(0);s=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)];I=np.eye(2)
def A(k):
    U=I
    for i in range(3):U=U @ (np.cos(k[i])*I-1j*np.sin(k[i])*s[i])
    return U
e1=e2=e3=0
for _ in range(300):
    k=rng.uniform(-3,3,3);a=np.prod(np.cos(k))-np.prod(np.sin(k));mu=rng.uniform(.1,1.4);X=np.zeros((4,4),complex);X[:2,:2]=A(k);X[2:,2:]=A(k).conj().T
    t=np.kron(s[0],I);U=(np.cos(mu)*np.eye(4)+1j*np.sin(mu)*t) @ X
    e1=max(e1,abs(np.trace(A(k))/2-a));e2=max(e2,abs(U+U.conj().T-2*np.cos(mu)*a*np.eye(4)).max());e3=max(e3,abs(U @ U.conj().T-np.eye(4)).max())
print('Weyl trace, Dirac relation, unitarity errors',e1,e2,e3)
mu=.3
for n in([1,0,0],[1,1,0],[1,1,1],[1,1,-1]):
    n=np.array(n)/np.linalg.norm(n);o=[]
    for q in(.02,.01):
        k=q*n;w=np.arccos(np.cos(mu)*(np.prod(np.cos(k))-np.prod(np.sin(k))));o.append((w*w-mu*mu)/q/q)
    print(n.round(2),'c^2 at k=.02,.01',np.round(o,5),'mu cot mu',round(mu/np.tan(mu),5))
# path theorem: every noise line met at most once (both step orders), and exact average via path sum = free*f^t
T=9;bad=0
for p in itertools.product((1,-1),repeat=T+1):
    for order in(0,1):
        x=0;met=[]
        for t in range(T):
            c=p[t] if order==0 else p[t+1]      # component at the phase step; p[t+1] = direction moved
            met.append(('v',x+t) if c==1 else ('u',x-t));x+=p[t+1]
        bad+=len(set(met))<T
print('paths meeting a line twice',bad)
# classification: minimise unitarity misfit at given alpha, any beta
def misfit(al,tries=40):
    best=9
    E=list(itertools.product((0,1),repeat=3))
    for _ in range(tries):
        z=rng.normal(size=(8,3));be=rng.uniform(-1,1);v=np.append(z.ravel(),be)
        def F(v):
            q=np.zeros((8,4));q[:,1:]=v[:24].reshape(8,3);q[0,0]=al;q[7,0]=v[24];G=q @ q.T;r=[]
            for d in itertools.product((0,1,2),repeat=3): # 0:cc 1:ss 2:cs in each slot
                S=0
                for i,e in enumerate(E):
                    f=[(0 if x==0 else 1 if x==1 else None) for x in d];ok=all(x==2 or e[j]==x for j,x in enumerate(d))
                    if ok:
                        g=[1-e[j] if d[j]==2 else e[j] for j in range(3)];S+=G[i,E.index(tuple(g))]
                r.append(S-(1 if 2 not in d else 0))
            return np.array(r)
        lam=1e-2;f=F(v)
        for _ in range(40):
            J=np.array([(F(v+1e-6*h)-f)/1e-6 for h in np.eye(25)]).T
            st=np.linalg.solve(J.T @ J+lam*np.eye(25),-J.T @ f);n=F(v+st)
            if n @ n<f @ f:v,f,lam=v+st,n,lam/4
            else:lam*=5
            if f @ f<1e-20:break
        if np.sqrt(f @ f)<best:best,bb=np.sqrt(f @ f),v[24]
        if best<1e-9:break
    return best,bb
for al in(0.,.5,.9,1.):print('alpha',al,'misfit,beta',misfit(al,4),flush=True)
