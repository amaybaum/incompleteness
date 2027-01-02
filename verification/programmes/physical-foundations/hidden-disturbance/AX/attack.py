# AX: independent checks of A2. Integers, fractions; small complex matrices for the quantum control.
from itertools import product
from fractions import Fraction as F
import numpy as np
PM=(1,-1); C=list(product(PM,repeat=3)); pr=lambda c:c[0]*c[1]*c[2]; sg=lambda u:1 if u>0 else -1
T=[((0,0),0,0,1),((1,1),0,1,1),((2,2),0,2,1),((1,0),1,0,1),((0,1),1,1,-1),((2,2),1,2,1)]  # (questions to 2,4), straight/turned, entry, sign
print('== A. escape from knot 1: turning bodies, carried yes/no answers, half turns given to both by one shared device bit')
V=[(a,b,c) for a,b,c in product((-6,-3,-2,2,3,6),repeat=3) if sorted(map(abs,(a,b,c)))==[2,3,6]]   # arrows of length 7
half=lambda v,k:tuple(v[i] if i==k else -v[i] for i in range(3))
ans=lambda v:tuple(map(sg,v)); quarter=lambda v:(v[1],-v[0],v[2])
ok=all(ans(half(v,k))[i]*ans(half(w,k))[i]==ans(v)[i]*ans(w)[i] for v in V for w in V for k in range(3) for i in range(3))
print('48 x 48 contents, 3 contacts: XX, YY, ZZ all kept in every run:',ok,'| single other answers reversed by the half turn:',all(ans(half(v,k))[i]==(1 if i==k else -1)*ans(v)[i] for v in V for k in range(3) for i in range(3)))
print('so after reading XX the average of Y1 is',sum(ans(u)[1] for v in V if ans(v)[1]==1 for u in (v,half(v,0))),'for a body with Y certain (singles exclude each other)')
print('true quarter turn on carried answers:',all(ans(quarter(v))==(ans(v)[1],-ans(v)[0],ans(v)[2]) for v in V),'| products of a full comparison:',sorted({pr(ans(v))*pr(ans(w)) for v in V for w in V}))
def rot(v,c,s,n): return (n*v[0],c*v[1]-s*v[2],s*v[1]+c*v[2])      # turn about X by the angle with cos=c/n, sin=s/n
bad=sum(ans(rot(v,0,1,1))[1]*ans(rot(w,0,1,1))[1]!=ans(v)[1]*ans(w)[1] for v in V for w in V)
print('half of that kick (quarter turn of both) changes YY in',bad,'of',len(V)**2,'runs')
print('== B. fixed strength: reading q1-q2, kick exactly one period half of a square-wave label of p (units 1/10 of it)')
lab=lambda p:(-1)**(p//10)
print({P:(all(lab(p+P)*lab(r-P)==lab(p)*lab(r) for p in range(20) for r in range(20)),any(lab(p+P)!=lab(p) for p in range(20))) for P in (1,5,10,20)},'= strength: (YY kept in every run, Y1 kicked)')
print('== C. halves are not enough for three answers')
l3=lambda a,k:(a*2**k)%3     # content a/2^k -> Z_3 (2 is its own inverse there)
print('contents a/2^k, label in Z_3: well defined',all(l3(2*a,k+1)==l3(a,k) for a in range(-9,9) for k in range(6)),'adds up',all(l3(a*2**(6-k)+b,6)==(l3(a,k)+l3(b,6))%3 for a in range(-5,6) for b in range(-5,6) for k in range(7)),'not constant',len({l3(a,0) for a in range(3)})==3)
print('== D. constant sum k for two like bodies (same contents class), answers in Z_d: possible k')
for d in (2,3,4,5,6):print(d,sorted({(2*c)%d for c in range(d)}))
print('== E. knot 3 with the wording of (a) only')
n=0;fail=0;dist={}
for p in C:
  for q in C:
    for r in PM:                                   # one fair device bit
      for (Q,t,i,e) in T:
        for s in (-1,):
          c=[0]*3; c[i]=e*p[Q[0]]*q[Q[1]]; j,k=[x for x in range(3) if x!=i]; c[j]=r; c[k]=s*c[i]*r
          fail+=c[i]!=e*p[Q[0]]*q[Q[1]]; n+=1; dist.setdefault((Q,t),{}).setdefault(tuple(c),0); dist[(Q,t)][tuple(c)]+=1
print('the partners\' question influences what the comparison shows: odd product always, failures',fail,'of',n,'; answers of 2 and 4 fixed beforehand; patterns evenly spread for every question (silent):',all(len(v)==4 and len(set(v.values()))==1 for v in dist.values()))
# answer of partner 4 may depend on the question put to partner 2; comparison and partners otherwise independent
best=9
for c in C:
  for t in C:
    if pr(c)!=-1 or pr(t)!=-1: continue
    need={}                                         # (Q2,Q4)-> product wanted; p=+1 always, q depends on both questions
    f=0
    for (Q,tt,i,e) in T:
      v=(t if tt else c)[i]*e
      f+= need.setdefault(Q,v)!=v
    best=min(best,f)
print('partner 4 knows the question put to 2, nothing else: fewest failures',best)
b={(st,ss):min(sum((t if tt else c)[i]!=e*p[Q[0]]*q[Q[1]] for Q,tt,i,e in T) for p in C for q in C for c in C if pr(c)==st for t in C if pr(t)==ss) for st in PM for ss in PM}
print('fewest failures for (sign straight, sign turned):',b)
print('== F. quantum control, own matrices')
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);S=[X,Y,Z];I=np.eye(2)
def op(d):
  m=np.eye(1)
  for b in range(4): m=np.kron(m,d.get(b,I))
  return m
bell=np.array([1,0,0,1])/2**.5; psi=np.kron(bell,bell)   # bodies 0,1 | 2,3 ; compared 0 and 2
g=np.diag([1,-1,1]); tau=[1,-1,1]
ex=lambda M:float(round((psi.conj() @ M @ psi).real,9))
print('relation of partners in X,Y,Z:',[ex(op({0:s,1:s})) for s in S],'; six tests:',[ex(op({0:S[Q[0]],2:S[Q[1]],1:tau[Q[0]]*S[Q[0]],3:tau[Q[1]]*S[Q[1]]})) for Q,_,_,_ in T])
w=min(np.linalg.eigvalsh(-sum(np.kron(s,s) for s in S))); print('largest XX+YY+ZZ in quantum theory:',round(-w,9),'(partners as defined in the report need 3)')
print('== G. counterworlds, own rebuild')
L=[(x,x*z,z) for x in PM for z in PM]
print('reciprocal bits: product',{pr(a)*pr(b) for a in L for b in L},'straight tests pass with equal partners; turned product YX,-XY,ZZ:',{(a[1]*b[0])*(-a[0]*b[1])*(a[2]*b[2]) for a in L for b in L})
odd=[c for c in C if pr(c)==-1]
import random; random.seed(1)
def arrows():
  for _ in range(300):
    a,b=[np.array([random.gauss(0,1) for _ in range(3)]) for _ in 'ab']; a/=np.linalg.norm(a); b/=np.linalg.norm(b)
    t=[(1+sum(np.array(o)*a*b))/4 for o in odd]
    yield min(t)>=-1e-12 and abs(sum(t)-1)<1e-12 and np.allclose(sum(x*np.array(o) for x,o in zip(t,odd)),a*b)
print('arrows, 300 random pairs: a probability table with odd product and the sum rule:',all(arrows()))
E1=[(k,c) for k in range(3) for c in C]                 # marked world: my own version
def show(m,n):
  v=[x*y for x,y in zip(m[1],n[1])]
  if pr(v)==1: v[min({0,1,2}-{m[0],n[0]})]*=-1
  return v
res=True;wr=set()
for k,s,l,t in product(range(3),PM,range(3),PM):
  R=[(show(m,n),[x*y for x,y in zip(m[1],n[1])]) for m in E1 if m[0]==k and m[1][k]==s for n in E1 if n[0]==l and n[1][l]==t]
  res&=all(pr(v)==-1 for v,_ in R) and [F(sum(v[i] for v,_ in R),len(R)) for i in range(3)]==[(s if i==k else 0)*(t if i==l else 0) for i in range(3)]; wr.add(F(sum(v!=u for v,u in R),len(R)))
print('marked bodies, 36 pairs: odd and sum rule',res,'wrong share',wr)
