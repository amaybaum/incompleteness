# T with D=4, all frames R_a = left multiplication by the unit quaternion a (z = 1); exact. Reuses chk.py's layout
from fractions import Fraction as F
from itertools import product
import random, math
random.seed(2)
def mul(a,b):
    a0,a1,a2,a3=a;b0,b1,b2,b3=b
    return (a0*b0-a1*b1-a2*b2-a3*b3,a0*b1+a1*b0+a2*b3-a3*b2,a0*b2-a1*b3+a2*b0+a3*b1,a0*b3+a1*b2-a2*b1+a3*b0)
inv=lambda a:(a[0],-a[1],-a[2],-a[3]); neg=lambda a:tuple(-x for x in a); z=(F(1),F(0),F(0),F(0))
def U():
    q=tuple(F(random.randint(-5,5)) for _ in range(4)); n=sum(x*x for x in q)
    if n==0: return z
    p=mul(q,q); return tuple(x/n for x in p)
def C(s,i,j,a):
    t=dict(s)
    for v in s:
        if v>>i&1:
            w=v^(1<<j); t[v]=mul(a,s[w]) if v==1<<i else mul(inv(a),s[w]) if w==1<<i else s[w]
    return t
par=lambda x:bin(x).count('1')&1
def ok(s,t,n):   # same state iff vectors agree up to signs with product 1 on every f
    e={}
    for v in s:
        if s[v]==t[v]: e[v]=1
        elif s[v]==neg(t[v]): e[v]=-1
        else: return False
    return all(math.prod(e[v] for v in s if par(f&v))==1 for f in range(1,2**n))
def P(us):
    n=len(us); s={v:z for v in range(1,2**n)}
    for i,u in enumerate(us): s[1<<i]=u
    return s
for _ in range(20):
    for n in (2,3):
        us=[U() for _ in range(n)]; a,b,d=U(),U(),U()
        assert ok(C(P([a]+us[1:]),0,1,a),P([a]+us[1:]),n)
        assert ok(C(P([neg(a)]+us[1:]),0,1,a),P([neg(a),neg(us[1])]+us[2:]),n)
        s={v:U() for v in range(1,2**n)}; assert C(C(s,0,1,a),0,1,a)==s
    s={v:U() for v in range(1,4)}
    t=C(C(s,0,1,b),0,1,a); assert t=={1:mul(mul(a,inv(b)),s[1]),2:s[2],3:mul(mul(inv(a),b),s[3])}
    c=lambda x,y:mul(mul(x,y),mul(inv(x),inv(y)))
    # commutator of A=(w on 1, w' on 12) and B=conjugate by C21 : turn of cell 1 alone
    A =lambda s,a,b:C(C(s,0,1,b),0,1,a)
    B =lambda s,a,b:C(A(C(s,1,0,d),a,b),1,0,d)
    a2,b2=U(),U()
    t=A(B(A(B(s,b2,a2),b,a),a2,b2),a,b)
    # inverse of A(a,b)=C_a C_b is A(b,a)
    k=c(mul(a,inv(b)),mul(a2,inv(b2)))
    assert t=={1:mul(k,s[1]),2:s[2],3:s[3]}
print('D=4: b, c from every start, undo, commutator = turn of cell 1 alone: ok')
# even m: J*tJt^-1 = -1 on a plane
import sympy as sp
J=sp.diag(1,1,1,-1); t=sp.eye(4); t[2,2]=0;t[3,3]=0;t[2,3]=-1;t[3,2]=1
M=J*t*J*t.T; Q=sp.Matrix([[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]])
assert Q.det()==1 and M*(Q*M*Q.T)==-sp.eye(4); print('m=4: four turned V make the reversal: ok')
