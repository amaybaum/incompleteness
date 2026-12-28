# own check of D's world, 3 cells, 2 numbers per cell; labels v=1..7 (bit i-1 = cell i); not using D's code
from fractions import Fraction as F
from itertools import product
z=(F(1),F(0)); R=((F(3,5),F(-4,5)),(F(4,5),F(3,5))); Rt=tuple(zip(*R)); a=(R[0][0],R[1][0])
ap=lambda M,x:tuple(sum(M[i][k]*x[k] for k in(0,1)) for i in(0,1))
neg=lambda x:tuple(-t for t in x)
par=lambda f,v:bin(f&v).count('1')&1
def prod_state(xs):
  s={v:z for v in range(1,8)}
  for i,x in enumerate(xs): s[1<<i]=x
  return s
def C(s,i,j):
  t=dict(s)
  for v in range(1,8):
    if v>>i&1: t[v]=s[v^(1<<j)]
  t[1<<i]=ap(R,t[1<<i]); k=(1<<i)|(1<<j); t[k]=ap(Rt,t[k]); return t
def block(s,f,labels):
  L=[v for v in labels if par(f,v)]; o={}
  for ix in product((0,1),repeat=len(L)):
    p=F(1)
    for v,k in zip(L,ix): p*=s[v][k]
    o[ix]=p
  return o
def numbers(mix):
  o={}
  for w,s in mix:
    for f in range(8):
      for k,p in block(s,f,range(1,8)).items(): o[f,k]=o.get((f,k),0)+w*p
  return o
def cond(mix,j,u,sg):           # state of the other two given reading sg*u on cell j, straight from the contraction rule
  o={}
  for w,s in mix:
    t=dict(s)
    dot=lambda x,y:x[0]*y[0]+x[1]*y[1]
    rest=[v for v in range(1,8) if not v>>j&1]
    for f in range(8):
      if f>>j&1: continue
      for g,sig in((f,1),(f|1<<j,sg)):
        c=F(1)
        for v in range(1,8):
          if v>>j&1 and par(g,v): c*=dot(s[v],u if v==1<<j else z)
        for k,p in block(s,f,rest).items(): o[f,k]=o.get((f,k),0)+w*sig*c*p/2
  return o
unit=[(F(5,13),F(12,13)),(F(-8,17),F(15,17)),(F(0),F(1))]
x=unit[0]; p=(1+a[0]*x[0]+a[1]*x[1])/2
def run(xs1):                    # recorders 2,3 both evenly mixed
  return [(w*F(1,4),C(C(prod_state([q,y,t]),0,2),0,1)) for w,q in xs1 for y in(z,neg(z)) for t in(z,neg(z))]
M1=run([(F(1),x)]); M2=run([(p,a),(1-p,neg(a))])
print("three-cell states differ:",numbers(M1)!=numbers(M2))
print("same pair states for every result on every third cell:",all(cond(M1,j,u,s)==cond(M2,j,u,s) for j in range(3) for u in unit+[z] for s in(1,-1)))
# record / reversal for sharp recorder in a linked triple
s=C(prod_state([unit[1],unit[2],x]),1,2)
def with1(q): t=dict(s);t[1]=q;return t
A=C(with1(a),0,1);B=C(with1(neg(a)),0,1)
e=with1(neg(a)); e[2]=neg(e[2]) # reversal of cell 2 = its own vector only (first version also turned label 6, which cancels: my mistake)
print("a: nothing; a': reversal of cell 2 also when linked:",numbers([(1,A)])==numbers([(1,with1(a))]),numbers([(1,B)])==numbers([(1,e)]))
