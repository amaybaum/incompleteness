from sympy import *
# 2.7: mixture of four separable states gives (a,b,C)/d
d=symbols('d',positive=True);x=(1+2/(d+1))/2;y=1-x
print('2.7 marginal factor - 1/d =',simplify((x-y)*(1+1/d)/2-1/d),' at d=2,3,4 weights y>=0:',[y.subs(d,k) for k in(2,3,4)])
# 2.10: device world (two readings each, A settings differ): joint reading for each pair (y,z)
k=sqrt(2-sqrt(2));B=[Matrix([k,0]),Matrix([0,k])];E=[k*Matrix([1,1])/sqrt(2),k*Matrix([1,-1])/sqrt(2)]
n=lambda v:sqrt(v.dot(v))
print('2.10 |B+E|+|B-E| for 4 joint readings (must be <=2):',[N(simplify(n(b+e)+n(b-e)),12) for b in B for e in E])
S=lambda V:n(V[0]+V[1])+n(V[0]-V[1])
print('     S_AB^2+S_AE^2 =',simplify(S(B)**2+S(E)**2),N(S(B)**2+S(E)**2,8))
# 2.14: proper check with matrices: Bell13 x 0_2, law = complex conjugation on 12 only (= partial transpose of cells 1,2)
import itertools
def idx(i,j,l):return 4*i+2*j+l
r=zeros(8)
for (i,l),(p,q) in itertools.product([((0),(0)),(1,1)],repeat=2): r[idx(i,0,l),idx(p,0,q)]=Rational(1,2)
t=zeros(8)
for i,j,l,p,q,m in itertools.product(range(2),repeat=6): t[idx(p,q,l),idx(i,j,m)]=r[idx(i,j,l),idx(p,q,m)]
s=zeros(8,1);s[idx(0,0,1)]=1;s[idx(1,0,0)]=-1
print('2.14 singlet13 x 0_2 after law:',(s.T*t*s)[0]/2,' trace',t.trace())
# 2.9 counterexample: copies of type (1,1,1) of SU(2)^3 : in adjoint 1; in Sym^2(adjoint) by characters
q=symbols('q1:4')
c=lambda z:z+1/z+0   # placeholder
def mult(ch):   # multiplicity of (1,1,1): coefficient of weights via (1-z^-1) trick, weights z=integer spin
    e_=0
    for s_ in itertools.product((0,1),repeat=3):
        e_+=(-1)**sum(s_)*ch.get(tuple(1+a for a in s_),0)
    return e_
adj={}
for w in itertools.product((-1,0,1),repeat=3):
    m=1
    for a in w:m*=(2 if a==0 else 1)
    adj[w]=m
adj[(0,0,0)]-=1
sq={}
for a in adj:
    for b in adj:
        w=tuple(i+j for i,j in zip(a,b));sq[w]=sq.get(w,0)+adj[a]*adj[b]
for a in adj:
    w=tuple(2*i for i in a);sq[w]=sq.get(w,0)+adj[a]
sq={w:v//2 for w,v in sq.items()}
print('2.9 dims',sum(adj.values()),sum(sq.values()),' copies of (1,1,1): adjoint',mult(adj),' Sym^2',mult(sq))
