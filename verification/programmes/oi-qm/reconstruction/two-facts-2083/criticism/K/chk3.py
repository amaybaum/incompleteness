import numpy as np, itertools, math
rng=np.random.default_rng(3); bad=0; tot=0
def dist(x,p): return abs(x-p)
for t in range(1500):
  j=rng.integers(1,4); Q=int(rng.integers(2,7 if j==3 else 12)); al=rng.uniform(0,2,j)
  if t%5==0: al=rng.integers(1,8,j)/rng.integers(2,9,j)
  k0=None
  for k in range(1,Q**j+1):
    p=np.rint(k*al)
    if np.all(np.abs(k*al-p)<=1/Q+1e-12): k0=k;break
  tot+=1
  if k0 is None: bad+=1;continue
  k=k0;p=p.astype(int)
  while k%2==0 and np.all(p%2==0): k//=2;p//=2
  ok=np.all(np.abs(k*al-p)<=1/Q+1e-9) and k<=Q**j
  rev=(k%2==1); both=(rev and np.any(p%2==0)) or (not rev and np.any(p%2==1)); allm=rev and np.all(p%2==1)
  bad+= not(ok and (both or allm))
print('Theorem C finite form: cases',tot,'failures',bad)
# scalar product kept up to a factor: random near-symmetry of a ball-like body in dimension D: test on cube-hull |x|_1<=1, h=(1-e)*signed permutation*...
def mom(M,n=200000,D=4):
  # body = l1 ball; dual moments of f over M(body)
  x=rng.exponential(size=(n,D))*rng.choice([-1,1],(n,D)); x/= (np.abs(x).sum(1)+rng.exponential(size=n))[:,None]
  return x
D=4;e=.05
P=np.eye(D)[rng.permutation(D)]; h=(1-e/2)*P+ (e/2)*np.full((D,D),1/D)
hi=np.linalg.inv(h); print('norm of inverse (l1)',np.abs(hi).sum(0).max(),'<=',1/(1-2*e))
x=mom(None,D=D); f=rng.normal(size=D)
r=np.mean((x @ h.T @ f)**2)/np.mean((x @ f)**2); c=np.abs(hi).sum(0).max()
print('ratio',r,'in',[c**-(D+2),c**D])
# K1/quantum gentle bound
w=0
for _ in range(3000):
  A=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); A[2:]*=rng.uniform(0,.3); r=A @ A.conj().T; r/=np.trace(r).real
  s=r[:2,:2]; ep=1-np.trace(s).real; q=np.zeros((4,4),complex); q[:2,:2]=s/np.trace(s)
  w=max(w,np.abs(np.linalg.eigvalsh(r-q)).sum()/(2*math.sqrt(ep)+ep))
print('gentle ratio max',w)
