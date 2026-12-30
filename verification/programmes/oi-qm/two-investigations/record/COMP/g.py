import sys,random; sys.path.insert(0,'COMP'); sys.dont_write_bytecode=True
from lib import go
# (1) composite q=6=2*3, additive law, slice start, one moment T=3: separate groups, x mod 2 in one, p mod 3 in the other
T=3; B2,H2,_=go(2,T,0); B3,H3,span3=go(3,T,0); O=(0,0,0); found=0
for s in range(12):
  r=random.Random(s); obs=[(t,n) for n in B2 if sum(map(abs,n))<=2*T+1-T for t in(T,T-1)]; r.shuffle(obs)
  if s%2: obs.sort(key=lambda o:o[1][0])
  piv={}; m=lambda d:sum(1<<k for k,v in d.items() if v%2)
  def red(v,w):
    while v and v.bit_length() in piv: a,b=piv[v.bit_length()]; v^=a; w^=b
    return v,w
  for i,(t,n) in enumerate(obs):
    v,w=red(m(H2[t+1][n]),1<<i)
    if v: piv[v.bit_length()]=(v,w)
  v,w=red(1,0)
  if v: print('no x decoder',s); continue
  D=[obs[i] for i in range(len(obs)) if w>>i&1]; G={n for t,n in D}
  rest=[H3[t+1][n] for t in(T,T-1) for n in B3 if n not in G and n in H3[t+1] and sum(map(abs,n))<=2*T+1-T]
  a=span3(rest); found+=a[1]=='Y'
  if s<4 or a[1]=='Y': print('seed',s,'group G gives x mod 2 with',len(G),'cells; all other cells mod 3 (x,p,x+p):',a)
print('q=6: x mod 2 in G and p mod 3 in separate H at one moment, cases:',found)
# (2) correlated record: x+now(c), p-before(c) fixed (pairing 0)
pair=lambda f,g:sum(f[i]*g[i+1]-f[i+1]*g[i] for i in(0,2))
print('correlated start: pairing of x+now(c) with p-before(c):',pair((1,0,1,0),(0,1,0,-1)),'; then record cell gives x, cell c gives p, at step 0')
# (3) rounded law q=2: O's Breaks around several far-apart records at once
import numpy as np
L=24; g=np.random.default_rng(5); K=100
def step(u,v): return ((sum(np.roll(u,d,a) for a in(0,1,2) for d in(1,-1))+1)//3-v)%2,u
def test(recs):
  u=g.integers(0,2,(L,L,L,K)); v=g.integers(0,2,(L,L,L,K)); fixed=set(); clash=0
  for c in recs:
    for i in range(-5,6):
     for j in range(-5,6):
      for k in range(-5,6):
        if 0<abs(i)+abs(j)+abs(k)<=4:
          s=tuple((a+b)%L for a,b in zip(c,(i,j,k))); clash+=s in fixed; fixed.add(s)
          val=int((i,j,k) in((2,0,0),(3,0,0),(-2,0,0))); (u if (i>=1)==((i+j+k)%2==0) else v)[s]=val
  U=[(u.copy(),v.copy())]; a,b=u,v
  for _ in range(2): a,b=step(a,b)
  bad=0; at=lambda w,c,i:w[(c[0]+i)%L,c[1],c[2]]
  for c in recs:
    x,p=U[0][0][c],U[0][1][c]
    bad+=int((at(b,c,1)!=x).sum()+(at(b,c,0)!=p).sum()+((at(a,c,2)+1)%2!=x).sum()+(at(a,c,-1)!=p).sum())
  return 'clash',clash,'wrong',bad,'of',400*len(recs)
print('rounded q=2, records 9 or more apart, both digits twice each:',test([(5,5,5),(14,5,5),(5,14,5),(14,14,14)]))
