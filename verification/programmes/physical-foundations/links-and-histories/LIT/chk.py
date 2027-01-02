import itertools as I
from fractions import Fraction as F
# amplitudes are integers over sqrt2
b=(0,1)
def amp(x,y,q,r,q0,r0): return (-1)**(q*q0) if (q^q0^r0^(x&y))==r else 0
ok=True
for x in b:
 for y in b:
  cols={(q0,r0):[amp(x,y,q,r,q0,r0) for q in b for r in b] for q0 in b for r0 in b}
  for c in cols:
   for d in cols: ok&= sum(u*v for u,v in zip(cols[c],cols[d]))==(2 if c==d else 0)
  for c in cols:
   P={(q,r):F(amp(x,y,q,r,*c)**2,2) for q in b for r in b}
   ok&= all(P[q,0]+P[q,1]==F(1,2) for q in b) and all(P[0,r]+P[1,r]==F(1,2) for r in b)
def S(c): return sum((-1)**(x&y)*sum((-1)**(q^r)*F(amp(x,y,q,r,*c)**2,2) for q in b for r in b) for x in b for y in b)
print("unitary, marginals 1/2 for all x,y,q0,r0:",ok,"S:",{c:str(S(c)) for c in I.product(b,b)})
# superposed preparation (|00>+|10>... ) : find Psi=W^dagger|q=0,r=0>: components amp(0,0,0,0,q0,r0)/sqrt2
psi={c:amp(0,0,0,0,*c) for c in I.product(b,b)}
for x in b:
 for y in b:
  out={(q,r):F(sum(amp(x,y,q,r,*c)*psi[c] for c in psi)**2,4) for q in b for r in b}
  print("Psi",psi,"x,y",x,y,"p(r=1)=",out[0,1]+out[1,1])
