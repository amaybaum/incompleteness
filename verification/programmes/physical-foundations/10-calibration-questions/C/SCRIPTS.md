These are the scripts as run, with their saved outputs. Nothing was rerun, and the return is unchanged.

## 1. Weight fits (`a1.py`)

```python
import numpy as np, itertools
from math import gcd
rng=np.random.default_rng(1)
# best weighted link counts with |v|^2<=L, cubic symmetry
g=[(a,b,1.0) for a in np.linspace(0,1,41) for b in np.linspace(0,1,41) if a<=b]
n=np.array(g);n/=np.linalg.norm(n,axis=1)[:,None]
def orbit(v): return np.array(sorted({tuple(s*x for s,x in zip(S,p)) for p in itertools.permutations(v) for S in itertools.product([1,-1],repeat=3)}))
def shells(L):
    m=int(L**.5)
    return [v for v in itertools.product(range(m+1),repeat=3) if v[0]>=v[1]>=v[2] and 0<sum(x*x for x in v)<=L and gcd(gcd(*v[:2]),v[2])==1]
for L in [1,2,3,6,9,14,21,35]:
    S=shells(L);O=[orbit(v) for v in S]
    H=np.array([np.abs(n@o.T).mean(1)/np.linalg.norm(o[0]) for o in O]).T
    W=np.ones(len(n))/len(n);best=(9,)
    for it in range(4000):
        q=np.sqrt(W)[:,None];x=np.linalg.lstsq(H*q,q[:,0],rcond=None)[0];e=np.abs(H@x-1)
        if e.max()<best[0]:best=(e.max(),x)
        W=W*(e+1e-3*e.max());W/=W.sum()
    d,x=best;lower=np.sqrt((W*(H@x-1)**2).sum())
    N=sum(len(o) for o in O)//2
    print(L,'signed optimum: lines',N,'delta %.3e'%d,'proved floor %.1e'%np.tan(np.pi/4/N)**2,'min w %.3f'%x.min(),np.round(x,4) if len(x)<4 else '',flush=True)
```

```
1 signed optimum: lines 3 delta 2.680e-01 proved floor 7.2e-02 min w 2.196 [2.1962]
2 signed optimum: lines 9 delta 7.622e-02 proved floor 7.7e-03 min w 0.429 [0.4287 1.6565]
3 signed optimum: lines 13 delta 4.459e-02 proved floor 3.7e-03 min w 0.443 [0.4434 1.0519 0.5399]
6 signed optimum: lines 37 delta 1.394e-02 proved floor 4.5e-04 min w 0.041 
9 signed optimum: lines 49 delta 1.361e-02 proved floor 2.6e-04 min w -0.081 
14 signed optimum: lines 109 delta 6.180e-03 proved floor 5.2e-05 min w -0.232 
21 signed optimum: lines 181 delta 3.759e-03 proved floor 1.9e-05 min w -0.209 
35 signed optimum: lines 385 delta 2.439e-03 proved floor 4.2e-06 min w -0.217 
```

How to read this output:
- **"Signed optimum" is only a label.** It is the best fit found on a finite grid of normals, not a proved optimum.
- **The printed weights are per shell.** They multiply the shell mean of |n·v|/|v|. The weight of a single vector v is the printed value divided by (shell size × |v|), with v and −v both summed.

## 2. The |v|⁻⁴ tail (`a3.py`)

```python
import numpy as np, itertools
from math import gcd
rng=np.random.default_rng(1)
T=np.array([[1,0,0],[1,1,0],[1,1,1.]]);T/=np.linalg.norm(T,axis=1)[:,None]
# borderline tail |v|^-4
for M in [10,20,40,80]:
    G=np.arange(-M,M+1);X=np.stack(np.meshgrid(G,G,G,indexing='ij'),-1).reshape(-1,3).astype(float)
    r2=(X**2).sum(1);k=(r2>0)&(r2<=M*M);X=X[k];w=r2[k]**-2.
    h=[(np.abs(X@t)*w).sum() for t in T[:3]];print('tail',M,np.round(h,3),'minus 2pi ln M',np.round(np.array(h)-2*np.pi*np.log(M),3),'aniso',(max(h)-min(h))/(max(h)+min(h)))
```

```
tail 10 [15.12  16.021 16.455] minus 2pi ln M [0.653 1.553 1.987] aniso 0.04226370873020275
tail 20 [19.473 20.378 20.814] minus 2pi ln M [0.65  1.555 1.991] aniso 0.03327707638551113
tail 40 [23.831 24.737 25.173] minus 2pi ln M [0.653 1.559 1.995] aniso 0.027385043343917517
tail 80 [28.188 29.094 29.53 ] minus 2pi ln M [0.655 1.56  1.997] aniso 0.023257883251337548
```

The logarithms 140 and 88, and the factor of about 1.6, were worked out by hand from horizon sizes. No script computed them.

## 3. Spheroids (last part of `b.py`)

This is an excerpt. I added the first two lines so that it stands alone. The `rng.random(256)` call keeps the random stream in the same position as in the full script. I haven't run the excerpt separately; the output is from the full `b.py` run.

```python
import numpy as np
rng=np.random.default_rng(2); rng.random(256)
# ellipsoids c = axis ratio along (001) or (111): density relative to the sphere
u=rng.normal(size=(400000,3));u/=np.linalg.norm(u,axis=1)[:,None]
for c in [1,.9,.5,.1,2]:
    out=[]
    for e in [(0,0,1),(1,1,1)]:
        e=np.array(e)/np.linalg.norm(e);D=np.eye(3)+(c-1)*np.outer(e,e)
        m=u @ np.linalg.inv(D)*np.linalg.det(D)
        out.append(np.abs(m).sum()/np.linalg.norm(m,axis=1).sum()/1.5)
    print('ellipsoid',c,np.round(out,4))
# direct lattice: spheroid (001), c=.5, R=100
R=100;G=np.arange(-R-2,R+3)+.0;X,Y,Z=np.meshgrid(G+.13,G+.29,G+.41,indexing='ij')
for c in [1,.5]:
    I=(X**2+Y**2+(Z/c)**2<R*R).astype(int);N=sum(np.abs(np.diff(I,axis=k)).sum() for k in range(3))
    e=np.sqrt(1-c*c);A=4*np.pi*R*R if c==1 else 2*np.pi*R*R*(1+(1-e*e)/e*np.arctanh(e));print('direct',c,N/A/1.5)
```

```
ellipsoid 1 [0.9999 0.9999]
ellipsoid 0.9 [0.9991 1.0004]
ellipsoid 0.5 [0.9659 1.0246]
ellipsoid 0.1 [0.7766 1.1321]
ellipsoid 2 [0.975  1.0131]
direct 1 1.000076610741773
direct 0.5 0.9662338563959777
```

## 4. Gaussian weights (`a2.py`)

You didn't ask for this one, but section 6 quotes its numbers too.

```python
import numpy as np, itertools
from math import gcd
rng=np.random.default_rng(1)
#, no tuning
for l in [1,2,4,8]:
    m=5*l;G=np.arange(-m,m+1);X=np.stack(np.meshgrid(G,G,G,indexing='ij'),-1).reshape(-1,3)
    w=np.exp(-(X**2).sum(1)/2/l**2);T=np.array([[1,0,0],[1,1,0],[1,1,1],[.3,.5,.8],[.1,.2,.97],[.05,.6,.8]]);T/=np.linalg.norm(T,axis=1)[:,None]
    h=np.abs(X@T.T).T@w;print('gauss',l,(h.max()-h.min())/(h.max()+h.min()))
```

```
gauss 1 0.04342557777206894
gauss 2 0.010537252143889996
gauss 4 0.002612483059012756
gauss 8 0.0006514515717394795
```
