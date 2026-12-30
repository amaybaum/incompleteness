# exact checks for A2.md
import sympy as sp, itertools
from fractions import Fraction as F
A,B,C,AB,AC,BC,ABC=sp.symbols('a b c ab ac bc abc')
def ch(sa,sb,sc): return (1+sa*A+sb*B+sc*C+sa*sb*AB+sa*sc*AC+sb*sc*BC+sa*sb*sc*ABC)/8
def P(f): return sp.expand(sum(ch(*z) for z in itertools.product((1,-1),repeat=3) if f(*z)))
minus=[lambda a,b,c:a==1 and c==1,lambda a,b,c:b==1 and c==-1,lambda a,b,c:a==-1 and b==-1]
plus=[lambda a,b,c:a==1 and c==1,lambda a,b,c:b==-1 and c==-1,lambda a,b,c:a==-1 and b==1]
for n,ev in(('a-b',minus),('a+b',plus)):
    print(n,'disjoint',all(sum(f(*z) for f in ev)<=1 for z in itertools.product((1,-1),repeat=3)),'; 4*sum-3 =',sp.expand(4*sum(P(f) for f in ev)-3))
e=sp.symbols('e00 e01 e10 e11'); f=sp.symbols('f00 f01 f10 f11')
u=lambda e:e[0]+e[1]; v=lambda e:e[2]-e[3]
lhs=sum((e[t]*f[2+s]+e[2+t]*f[s])*(1 if t==0 else -1) if t==s else (e[t]*f[2+s]*(-1)**s+e[2+t]*f[s]*(-1)**t) for t in(0,1) for s in(0,1))
print('crossed procedure uv\'+vu\':',sp.expand(lhs-u(e)*v(f)-v(e)*u(f))==0)
S=sp.symbols('S'); w=2+S/2; print('probability form:',sp.expand(w**2+(4-w)**2+4),'<=16')
st=(1,1,1,-1); be=(0,1,1,0); m=[F(x+y,2) for x,y in zip(st,be)]
G=lambda s,t,q:F(st[2*s+t]*be[2*s+q]+be[2*s+t]*st[2*s+q],2); D=lambda s,t,q:G(s,t,q)-m[2*s+t]*m[2*s+q]
De=sum(D(0,t,q)+(-1)**(t+q)*D(1,t,q) for t in(0,1) for q in(0,1)); print('mixture: u,v,Delta',u(m),v(m),De,'equality',u(m)**2+v(m)**2==4-De)
# example d: x=c, p=c(-1)^t
def tab(t,q):
    T={}
    for c,k in itertools.product((1,-1),repeat=2):
        a=c*k; b=c*(-1)**t*k*(-1)**q; T[a,b]=T.get((a,b),0)+F(1,4)
    return T
print('signal example: table (a,b) for (0,0),(0,1):',{k:str(v) for k,v in tab(0,0).items()},{k:str(v) for k,v in tab(0,1).items()})
