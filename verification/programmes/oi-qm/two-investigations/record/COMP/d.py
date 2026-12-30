# additive law, infinite lattice; start: all "now" known, all "before" and the record free. Vectors over GF(q): dict -> dense row
import sys
from itertools import product
def go(q,T,seeds):
  B=[n for n in product(range(-2*T-1,2*T+2),repeat=3) if sum(map(abs,n))<=2*T+1]
  O=(0,0,0); idx={('b',n):i+2 for i,n in enumerate(B)}
  # record: x=now(O) index 0, p=before(O) index 1 ; encode vector as dict
  now={O:{0:1}}; bef=None
  def nb(n):
    for i in range(3):
      for s in(-1,1): m=list(n); m[i]+=s; yield tuple(m)
  def add(a,b,c):
    for k,v in b.items():
      w=(a.get(k,0)+c*v)%q
      if w: a[k]=w
      else: a.pop(k,None)
  befv={n:({1:1} if n==O else {idx['b',n]:1}) for n in B}
  H=[befv,{n:now.get(n,{}) for n in B}]
  R=lambda t:[n for n in B if sum(map(abs,n))<=2*T+1-t]
  for t in range(1,T+1):
    new={}
    for n in R(t):
      a={}
      for m in nb(n): add(a,H[-1][m],1)
      add(a,H[-2][n],-1); new[n]=a
    H.append(new)
  # H[t+1]=values at time t
  def inspan(rows):
    piv={}
    def red(v):
      v=dict(v)
      while v:
        k=max(v)
        if k not in piv: return v
        c=v[k]; add(v,piv[k],-c)
      return v
    for r in rows:
      v=red(r)
      if v:
        k=max(v); i=pow(v[k],-1,q); piv[k]={a:b*i%q for a,b in v.items()}
    f=lambda t: not red(t)
    return ''.join('YN'[not f(t)] for t in({0:1},{1:1},{0:1,1:1}))
  right=lambda n:n>O; left=lambda n:n<O; away=lambda n:n!=O
  hist=lambda P,ts:[H[t+1][n] for t in ts for n in R(max(t,0)) if P(n) and n in H[t+1]]
  import random
  Bp={(1,0,0),(2,0,0),(1,1,0),(1,-1,0),(1,0,1),(1,0,-1)}
  Q=lambda n:n!=O and n not in Bp; S=lambda n:n in Bp
  for nm,ts in(('one moment',(T-1,T)),('histories',range(T+1))):
    print('q',q,'T',T,nm,'S = e1 and its 5 outer neighbours',inspan(hist(S,ts)),' R = all others but record',inspan(hist(Q,ts)),flush=True)
  for s in range(seeds):
    r=random.Random(s); c={n:r.random()<.5 for n in B}
    P1=lambda n:n!=O and c[n]; P2=lambda n:n!=O and not c[n]
    print('  random split',s,'one moment',inspan(hist(P1,(T-1,T))),inspan(hist(P2,(T-1,T))),'histories',inspan(hist(P1,range(T+1))),inspan(hist(P2,range(T+1))),flush=True)
for a in((2,2,2),(2,3,3),(3,3,2)): go(*a)
