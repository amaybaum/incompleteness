# q=6, additive law: G gives x (or p) mod 2, separate H gives p (or x) mod 3, one moment? two starts: 'now' known / 'before' known
import sys,random; sys.path.insert(0,'COMP'); sys.dont_write_bytecode=True
from itertools import product
O=(0,0,0)
def build(q,T,kn):
  B=[n for n in product(range(-2*T-1,2*T+2),repeat=3) if sum(map(abs,n))<=2*T+1]; ix={n:i+2 for i,n in enumerate(B)}
  z={n:{} for n in B}; u={n:({0:1} if n==O else {ix[n]:1}) for n in B}; v={n:({1:1} if n==O else {ix[n]:1}) for n in B}
  z0=dict(z);z0[O]={0:1};z1=dict(z);z1[O]={1:1}
  H=[v,z0] if kn=='now' else [z1,u]
  for t in range(1,T+1):
    N={}
    for n in B:
      if sum(map(abs,n))>2*T+1-t: continue
      a={}
      for i in range(3):
        for s in(1,-1):
          m=list(n);m[i]+=s
          for k,c in H[-1][tuple(m)].items(): a[k]=(a.get(k,0)+c)%q
      for k,c in H[-2][n].items(): a[k]=(a.get(k,0)-c)%q
      N[n]={k:c for k,c in a.items() if c}
    H.append(N)
  return H
def solve(H,q,T,cells,want):   # decoder (set of cells) for want in span of digits at T,T-1 of cells, or None
  obs=[(t,n) for n in cells for t in(T,T-1)]; piv={}
  def red(v,w):
    v=dict(v);w=dict(w)
    while v:
      k=max(v)
      if k not in piv: break
      c=v[k];a,b=piv[k]
      for d,e in((v,a),(w,b)):
        for i,j in e.items():
          y=(d.get(i,0)-c*j)%q
          if y:d[i]=y
          else:d.pop(i,None)
    return v,w
  for i,(t,n) in enumerate(obs):
    v,w=red(H[t+1][n],{i:1})
    if v: k=max(v);c=pow(v[k],-1,q);piv[k]=({a:b*c%q for a,b in v.items()},{a:b*c%q for a,b in w.items()})
  v,w=red({want:1},{})
  return None if v else {obs[i][1] for i in w}
for kn,T in(('now',3),('before',2),('before',3),('now',4)):
  HH={q:build(q,T,kn) for q in(2,3)}; C=[n for n in HH[2][T+1] if sum(map(abs,n))<=T+1]; hit=None
  for q,o in((2,3),(3,2)):
    for w in(0,1):
      for s in range(6):
        r=random.Random(s); c=C[:]; r.shuffle(c)
        if s%2: c.sort(key=lambda n:(n==O,sum(map(abs,n))) if s%4==1 else (n[0],))
        D=solve(HH[q],q,T,c,w)
        if D is None: break
        E=solve(HH[o],o,T,[n for n in c if n not in D],1-w)
        same=solve(HH[q],q,T,[n for n in c if n not in D],1-w)
        assert same is None
        if E: hit=(f'{"xp"[w]} mod {q}: {len(D)} cells, {"xp"[1-w]} mod {o}: {len(E)} other cells',not D&E); break
      if hit: break
    if hit: break
  print('known:',kn,'step',T,hit,flush=True)
