import itertools, math, random
from fractions import Fraction as F
random.seed(2)
# (1) every deterministic table A(s,t),B(s,t): S=4 only with an influence; count the largest S without one
best=[-9,-9]
for A in itertools.product((1,-1),repeat=4):
  for B in itertools.product((1,-1),repeat=4):
    a=lambda s,t:A[2*s+t]; b=lambda s,t:B[2*s+t]
    S=sum((-1)**(s*t)*a(s,t)*b(s,t) for s in(0,1) for t in(0,1))
    dep=any(a(s,0)!=a(s,1) for s in(0,1)) or any(b(0,t)!=b(1,t) for t in(0,1))
    best[dep]=max(best[dep],S)
print('largest S without / with influence',best)
# (2) distance: exact extreme of p+-p- on a grid, against delta+min(delta,d/2)
n=40;bad=0
for dn in(4,10,20,40):
  m=[F(dn,2*n)]*2+[1-F(dn,n)]
  top={}
  for i in range(n+1):
    for j in range(n+1-i):
      p=[F(i,n),F(j,n),F(n-i-j,n)];de=sum(abs(x-y) for x,y in zip(p,m))/2;s=p[0]-p[1];top[de]=max(top.get(de,-1),s)
  for de,s in top.items():
    if s>de+min(de,m[0]): bad+=1
  att=sum(1 for de,s in top.items() if de<=1-m[0] and s==de+min(de,m[0]));print('d',F(dn,n),'violations',bad,'reached at',att,'of',sum(1 for de in top if de<=1-m[0]),'distances')
# (2) bits: tilted law is the cheapest
def curve(d,th): Z=1-d+d*math.cosh(th);D=d*math.sinh(th)/Z;return D,(th*D-math.log(Z))/math.log(2)
def kmin(d,D):
  lo,hi=0,60
  for _ in range(200):
    mid=(lo+hi)/2
    if curve(d,mid)[0]<D: lo=mid
    else: hi=mid
  return curve(d,lo)[1]
worst=9
for _ in range(20000):
  d=random.uniform(.05,1);x=sorted(random.random() for _ in range(2));p=[x[0],x[1]-x[0],1-x[1]];m=[d/2,d/2,1-d]
  k=sum(a*math.log2(a/b) for a,b in zip(p,m) if a>0);D=abs(p[0]-p[1])
  if D<.999: worst=min(worst,k-kmin(d,D))
print('least (bits used - formula), must be >=0:',worst)
d=(math.sqrt(2)-1)/4;print('d for 2 sqrt2',d,'full signal bits',math.log2(2/d))
for k in(.01,.1,1):
  lo,hi=0,1-1e-9
  for _ in range(80):
    mid=(lo+hi)/2
    if kmin(d,mid)<k: lo=mid
    else: hi=mid
  print('bits',k,'signal',round(lo,4))
# (3) shifted-answer world: q_B += s t. knowledge q_A+q_B (linked) : no signal, S=4 ; knowledge q_A too: signal 1
for K in('linked','q known'):
  L=[(q,q) for q in((0,1) if K=='linked' else (0,))]
  pr={(s,t):F(sum((qb+s*t)%2==0 for _,qb in L),len(L)) for s in(0,1) for t in(0,1)}
  S=sum((-1)**(s*t)*F(sum((-1)**(qa+qb+s*t) for qa,qb in L),len(L)) for s in(0,1) for t in(0,1))
  print(K,'S',S,'signal to cell 2:',abs(pr[0,1]-pr[1,1]))
