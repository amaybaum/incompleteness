"""Exact, numbers r+s*sqrt2. A half holds x, p and a hidden flag d. A's answer a is even; with chance 1-r both digits fit A's answer (d=0),
with chance r exactly one of them is wrong (d=1). A's question s turns the sign of p: x+p+d = s.
Rule for comparisons: the first is true; the second comparison of the other kind comes out reversed exactly if both flags are 1."""
from fractions import Fraction as F
import itertools
class R:
    def __init__(s,a,b=0): s.a,s.b=F(a),F(b)
    def __add__(s,o): o=o if isinstance(o,R) else R(o); return R(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __mul__(s,o): o=o if isinstance(o,R) else R(o); return R(s.a*o.a+2*s.b*o.b,s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def __eq__(s,o): o=o if isinstance(o,R) else R(o); return s.a==o.a and s.b==o.b
    def __float__(s): return float(s.a)+float(s.b)*2**.5
    def __repr__(s): return f'{s.a}+{s.b}r2 ({float(s):.4f})'
def half(s,r):  # list of (chance, a, x, p, d)
    out=[]
    for a in(0,1):
        out.append((R(F(1,2))*(R(1)+(-1)*r),a,a,a^s,0))
        out+= [(R(F(1,4))*r,a,a^1,a^s,1),(R(F(1,4))*r,a,a,a^s^1,1)]
    return out
sg=lambda b:1-2*b
KIND={'XX':(0,0),'PP':(1,1),'XP':(0,1),'PX':(1,0)}
def mean(f,s,t,r):
    v=R(0)
    for (c,a,x,p,d),(k,b,y,q,e) in itertools.product(half(s,r),half(t,r)): v=v+c*k*f((a,x,p,d),(b,y,q,e))
    return v
def note(k,u,v): i,j=KIND[k]; return u[1+i]^v[1+j]
for name,r in(('r=1-1/sqrt2',R(1,F(-1,2))),('r=1/4',R(F(1,4))),('r=0',R(0))):
    S=sum((sg(s*w)*sum((c*sg(u[0]^u[1+w]) for c,*u in half(s,r)),R(0)) for s in(0,1) for w in(0,1)),R(0))
    print(name,'S =',S)
    for A,B in(('XX','PP'),('PP','XX'),('XP','PX'),('PX','XP')):
        J=[mean(lambda u,v:sg(note(A,u,v)^note(B,u,v)^(u[3]&v[3])),s,t,r) for s in(0,1) for t in(0,1)]
        true=[mean(lambda u,v:sg(note(A,u,v)^note(B,u,v)),s,t,r) for s in(0,1) for t in(0,1)]
        f=all(mean(lambda u,v:sg(u[0]*i^v[0]*j^note(B,u,v)^(u[3]&v[3])),s,t,r)==mean(lambda u,v:sg(u[0]*i^v[0]*j^note(B,u,v)),s,t,r) for i in(0,1) for j in(0,1) for s in(0,1) for t in(0,1))
        print('  ',A,'then',B,'| product of notes for A 00,01,10,11:',[round(float(j),4) for j in J],'exactly silent:',all(j==J[0] for j in J),'| if both were true:',[round(float(j),3) for j in true],'| (f):',f)
