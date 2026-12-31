# world T, pair, D=3, exact: contacts only (minimal turns R_a, both directions) violate NC
from fractions import Fraction as F
import random
def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
def mv(A,x): return [sum(A[i][k]*x[k] for k in range(3)) for i in range(3)]
def tr(A): return [list(r) for r in zip(*A)]
def H(m):
    n=sum(F(x)*x for x in m); return [[2*F(m[i])*m[j]/n-(i==j) for j in range(3)] for i in range(3)]
I=[[F(i==j) for j in range(3)] for i in range(3)]
z=[F(0),F(0),F(1)]; Q=H((0,0,1))
def off(p,q):
    # half turn about in-plane (p,q,0) as three half turns with axes u,v,w off the plane, same vertical plane
    u=H((p,q,1)); v=H((p,q,3)); w=mm(tr(v),mm(tr(u),H((p,q,0))))
    assert w==tr(w) and mm(w,w)==I and sum(w[i][i] for i in range(3))==-1
    assert mv(w,z)!=[0,0,-1]
    assert mm(u,mm(v,w))==H((p,q,0)); return [u,v,w]
M=off(0,1)+[H((0,0,1))]; N=off(1,0)+off(2,1)
def contact(s,h,first):
    # R=h Q: R z = a minimal turn. first: exchange n10,n11; else n01,n11
    A,B,C=s; R=mm(h,Q); a=mv(R,z); assert mm(R,tr(R))==I and a!=[0,0,-1]
    # minimal: R fixes the axis z x a
    ax=[-a[1],a[0],F(0)]; assert mv(R,ax)==ax
    if first: return (mv(R,C),B,mv(tr(R),A))
    return (A,mv(R,C),mv(tr(R),B))
seq=[(h,True) for h in M]+[(h,False) for h in N]+[(h,True) for h in M[::-1]]+[(h,False) for h in N[::-1]]
def run(s):
    for h,f in seq: s=contact(s,h,f)
    return s
r=lambda:[F(random.randint(-9,9)) for _ in range(3)]
for _ in range(20):
    a,b=r(),r(); assert run((a,b,z))==(a,b,z)
c=[F(1),F(0),F(0)]; a,b=r(),r(); o=run((a,b,c))
print(len(seq),"contacts; products returned; n11 (1,0,0) ->",[str(x) for x in o[2]], o[0]==a,o[1]==b)
# AC block (visible numbers a⊗(c.z)) unchanged since rotation about z; hidden numbers a⊗c changed: linked state changed
