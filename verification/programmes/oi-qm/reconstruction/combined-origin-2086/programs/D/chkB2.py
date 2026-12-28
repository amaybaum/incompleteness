import numpy as np, itertools
rng=np.random.default_rng(3)
# N1/case share: deterministic tables a(s,t),b(s,t) with exactly one dependent case reach S=4?
best={}
for z in itertools.product((1,-1),repeat=8):
    a=lambda s,t:z[2*s+t]; b=lambda s,t:z[4+2*s+t]
    S=a(0,0)*b(0,0)+a(0,1)*b(0,1)+a(1,0)*b(1,0)-a(1,1)*b(1,1)
    n=sum(a(s,0)!=a(s,1) for s in(0,1))+sum(b(0,t)!=b(1,t) for t in(0,1))
    best[n]=max(best.get(n,-9),S)
print('N1 max S by number of dependent cases',best)
# N2 by random search against the formula, and d=0
w=0
for _ in range(20000):
    d=rng.random();mu=np.array([d/2,d/2,1-d]);r=rng.dirichlet(rng.choice([.2,1,3])*np.ones(3))
    dl=abs(r-mu).sum()/2;D=abs(r[0]-r[1]);w=max(w,D-min(1,dl+min(dl,d/2)))
print('N2 worst excess over formula',w,'| N3 worst:',end=' ')
w=9
for _ in range(20000):
    d=rng.uniform(.02,1);mu=np.array([d/2,d/2,1-d]);r=rng.dirichlet(np.ones(3));D=abs(r[0]-r[1])
    k=sum(x*np.log2(x/m) for x,m in zip(r,mu) if x>0 and m>0)
    lo,hi=0,60
    for _ in range(60):
        u=(lo+hi)/2;Z=1-d+d*np.cosh(u);lo,hi=(u,hi) if d*np.sinh(u)/Z<D else (lo,u)
    w=min(w,k-(u*D-np.log(Z))/np.log(2))
print(w,'(>=0 up to rounding)')
# N4: random permutations of M x R with flat or arbitrary starts
w=9;H=lambda p:-(p[p>0]*np.log2(p[p>0])).sum()
for _ in range(3000):
    M,R=rng.choice([2,4,3]),rng.choice([4,8]);p=rng.dirichlet(rng.choice([.05,.5,5])*np.ones(M*R));k0=np.log2(M*R)-H(p)
    q=p[rng.permutation(M*R)].reshape(M,R);k=np.log2(R)-(H(q.ravel())-H(q.sum(1)));w=min(w,k0-k)
print('N4 least slack',w)
# bits example: bracket of q_A with p_A+p_B; functions as (qA,pA,qB,pB)
br=lambda f,g:(f[0]*g[1]+f[1]*g[0]+f[2]*g[3]+f[3]*g[2])%2
print('brackets: [qA+qB,pA+pB]=',br((1,0,1,0),(0,1,0,1)),' [qA,pA+pB]=',br((1,0,0,0),(0,1,0,1)),' [qA,qA+qB]=',br((1,0,0,0),(1,0,1,0)))
for kn in('sums+qA','qA+qB,qA'):
    print(kn,[(s,{(q+s*1)%2 for q in(0,)}) for s in(0,1)],'-> B at t=1 shows s')
print('chain',[(N,round(N*(1-np.cos(np.pi/2/N)),4),round(N*(1-.99*np.cos(np.pi/2/N)),4)) for N in(2,3,5,10,11,20,50)])
