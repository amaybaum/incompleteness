import math, itertools, numpy as np
rng=np.random.default_rng(4)
# E2: bijection, uniform: flux in=flux out; bound with random mu
bad=0;tight=0
for _ in range(20000):
    n=int(rng.integers(8,400)); k=int(rng.integers(1,n//2)); mu=rng.dirichlet(np.ones(n)*rng.choice([.01,.1,1]))
    if rng.random()<.5: w=rng.random(); mu[:k]*=w/mu[:k].sum(); mu[k:]*=(1-w)/mu[k:].sum()
    m=mu[mu>0]; D=math.log2(n)+(m*np.log2(m)).sum(); P=mu[:k].sum(); b=(D+1)/math.log2(n/k); bad+=P>b+1e-9; tight=max(tight,P/b)
    pi=rng.permutation(n); assert ((np.arange(n)>=k)&(pi<k)).sum()==((np.arange(n)<k)&(pi>=k)).sum()
print('E2 violations',bad,'largest P/bound',round(tight,3))
# E3: one blank cell, n random sources, copy then un-copy with returning source: mutual info 1 each time
n=4; st=[list(s)+[0] for s in itertools.product((0,1),repeat=n)]; out=[]
for i in range(n):
    for z in st: z[n]^=z[i]
    out.append(all(z[n]==z[i] for z in st))
    for z in st: z[n]^=z[i]
print('E3 uncopy: D=1, checkable records served',sum(out))
