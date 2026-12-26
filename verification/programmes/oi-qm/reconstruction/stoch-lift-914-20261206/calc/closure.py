# Exact F2 closure check for past-record label groups of the binary cubic rule.
# Labels: pairs (a,b) of F2 Laurent polys in z1,z2,z3, stored as frozensets of exponent tuples.
# U acts on labels by A(a,b)=(p a + b, a); A^{-1}(a,b)=(b, p b + a).
import itertools
def add(x,y): return frozenset(x ^ y)
def mul(x,y):
    out=set()
    for e in x:
        for f in y:
            g=tuple(i+j for i,j in zip(e,f))
            out ^= {g}
    return frozenset(out)
def mono(e): return frozenset([tuple(e)])
ZERO=frozenset(); ONE=mono((0,0,0))
p=frozenset([tuple(s*(k==i) for i in range(3)) for k in range(3) for s in (1,-1)])
def A(w): a,b=w; return (add(mul(p,a),b), a)
def Ai(w): a,b=w; return (b, add(mul(p,b),a))
e1=(ONE,ZERO)
# checks of the plan's identities
assert A(Ai(e1))==e1
p2=mul(p,p); print("p^2 support:",sorted(p2))
# R1 (2Z^3) certificate: A e1 = A^{-3} e1 + p^2 A^{-1} e1
v=[e1]
for k in range(8): v.append(Ai(v[-1]))
lhs=A(e1); rhs=(add(v[3][0],mul(p2,v[1][0])), add(v[3][1],mul(p2,v[1][1])))
print("R1/R3' certificate A e1 = A^-3 e1 + p^2 A^-1 e1:", lhs==rhs, "; p^2 supported on 2Z^3:", all(all(c%2==0 for c in e) for e in p2))
# operator identity A = A^{-3} + p^2 A^{-1} on generic labels
import random
random.seed(1)
def rnd():
    return frozenset(tuple(random.randint(-2,2) for _ in range(3)) for _ in range(5))
for _ in range(20):
    w=(rnd(),rnd()); a3=Ai(Ai(Ai(w))); a1=Ai(w)
    assert A(w)==(add(a3[0],mul(p2,a1[0])),add(a3[1],mul(p2,a1[1])))
print("operator identity A = A^-3 + p^2 A^-1 holds on 20 random labels")
# R2: G = R + pR (first slot any, second slot in pR). A^2 = p A + 1? check A^2 w = p A w + w (char 2)
for _ in range(20):
    w=(rnd(),rnd()); a=A(w); a2=A(a)
    assert a2==(add(mul(p,a[0]),w[0]), add(mul(p,a[1]),w[1]))
print("A^2 = pA + 1 holds (so A^{+-2} preserve R + pR iff ...)")
# R2 certificates: A^2 e1 = (p^2+1) e1 + (0,p) with (0,p) = A^{-2}e1 + e1 ; and A^2 (0,p) = p^2 e1 + (0,p)
a2=A(A(e1)); onep=(ZERO,p)
assert v[2]==(ONE,p)
assert a2==(add(p2,ONE), p)
assert A(A(onep))==(p2,p)
print("R2: A^2 e1 and A^2 (0,p) lie in R e1 + R (0,p) = R + pR; A e1=(p,1) has second slot 1 not in pR")
