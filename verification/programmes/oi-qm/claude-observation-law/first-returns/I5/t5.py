import itertools, math, io, contextlib
import numpy as np
W=14; Gd=2*W+3
pat=np.array(list(itertools.product(range(3),repeat=6)))[1:]
def info(F,T=26):
    p=np.zeros((len(pat),Gd),int); c=p.copy(); p[:,W:W+3]=pat[:,:3]; c[:,W:W+3]=pat[:,3:]
    p0,c0=p.copy(),c.copy(); alive=np.ones(len(pat),bool); rec=np.zeros(len(pat),bool); gl=rec.copy()
    for t in range(1,T+1):
        l=np.zeros_like(c); r=l.copy(); l[:,1:]=c[:,:-1]; r[:,:-1]=c[:,1:]
        p,c=c,(F[l,r]-p)%3; alive&=(c[:,0]==0)&(c[:,-1]==0)
        rec|=alive&(p==p0).all(1)&(c==c0).all(1)
        for s in range(-9,10):
            if s: gl|=alive&(p==np.roll(p0,s,1)).all(1)&(c==np.roll(c0,s,1)).all(1)
    return rec,gl
both=0;nr=ng=0;ex=[]
for f in itertools.product(range(3),repeat=5):
    if f[0]==0 and f[1]==0: continue
    F=np.array([[0,f[0],f[1]],[f[0],f[2],f[3]],[f[1],f[3],f[4]]]); r,g=info(F); nr+=r.any(); ng+=g.any()
    if r.any() and g.any(): both+=1; ex.append((f,pat[r][0].tolist(),pat[g][0].tolist()))
    if f in((1,2,2,0,1),(2,1,1,0,2)): print('R1 linear control',f,'bounded',r.any(),'glider',g.any())
print('R1 laws with durable(period<=26):',nr,'glider:',ng,'both:',both,ex[:5])
src=open('t1.py').read().split('bad=0;n=0')[0]
with contextlib.redirect_stdout(io.StringIO()): exec(src)
for mark in(0,1):
    for K in(1,2,3,4,5):
        S=set()
        for cmd in itertools.product((0,1),repeat=K):
            s,_=run(1,{(20,):1} if mark else {},25,130*K+130,tuple(130*i for i in range(K) if cmd[i]))
            S.add(tuple(s.get((x,),0) for x in range(1,31)))
        print('R2 marker',mark,'K',K,'distinct retained',len(S))
rng=np.random.default_rng(3); v=0
Hh=lambda m:-float((m[m>0]*np.log2(m[m>0])).sum())
for _ in range(4000):
    a,b=rng.integers(2,8,2); n=a*b; mu=rng.dirichlet(np.ones(n)*rng.choice([.05,.3,2])); D=math.log2(n)-Hh(mu)
    m=mu[rng.permutation(n)]; w=rng.random(); m=w*m+(1-w)*mu[rng.permutation(n)]; M=m.reshape(a,b)
    v+= Hh(m)-Hh(M.sum(1)) < math.log2(b)-D-1e-9
print('R3 violations',v,'of 4000; tight case copy: H(rest|V)=0, log|rest|-D = 1-1 = 0')
