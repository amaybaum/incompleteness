"""Writer's reconstruction of B's finite controls, after seeing the review.
Derive the diagonal rows by solving for the required triangle mixtures.
Use the maximal discrepancy among all 64 events instead of a norm formula.
"""
from fractions import Fraction as F
from itertools import product
from math import lcm
pm = (1, -1)
cells = list(product(pm,(1,-1,0)))  # zero = failed attempt, no late answer
def face(z, signed):
    row = dict(signed)
    for a in pm:
        row[a,0] = (2+a*z)/4 - sum(row[a,b] for b in pm)
    assert all(0<=r<=1 for r in row.values()) and sum(row.values())==1
    return row
def mix(*weighted):
    total = sum(w for w,row in weighted)
    return {k:sum(w*row[k] for w,row in weighted)/total for k in cells}
def maxdiff(law,ref):
    d = [law[k]-ref[k] for k in cells]
    den = lcm(*(v.denominator for v in d))
    widths = [0]
    for v in d:
        widths += [x+int(v*den) for x in widths]
    assert len(widths)==64 and min(widths)==-max(widths)
    return F(max(widths),den)
def vertex(x,y,t,p):
    K=1+x+y
    restricted=(x+y-1)*p<=x/2+(4*K+2*x)*t
    assert restricted and y*p<=1-x/2+4*K*t and p<=1
    assert (x+y-1)*p==x/2+(4*K+2*x)*t or y*p==1-x/2+4*K*t or p==1
    r = ((K-2*y)*p+4*K*t)/(2*x)
    U = {s:face(F(s), {(a,b):r/2 if a==s else F(1,8) for a,b in product(pm,repeat=2)}) for s in pm}
    V = {s:face(F(0), {(a,b):p/2 if b==s else F(0) for a,b in product(pm,repeat=2)}) for s in pm}
    ref=mix(*[(F(1),v) for v in V.values()])
    assert sum(ref[a,b] for a,b in product(pm,repeat=2))==p
    assert maxdiff(mix(*[(F(1),v) for v in U.values()]),ref)<=t
    for a,b in product(pm,repeat=2):
        target=ref.copy()
        target[a,b]+=t
        target[a,-b]-=t
        diag={k:K*target[k]-x*U[a][k]-y*V[b][k] for k in cells}
        assert min(diag.values())==0 and diag[a,b]==0
        assert face(-a*x,{k:v for k,v in diag.items() if k[1]})==diag
        assert maxdiff(mix((x,U[a]),(y,V[b]),(F(1),diag)),ref)==t
def audit():
    for X,Y,H,cut,knee in [(3,4,5,F(1,96),F(1,120)),(20,99,101,F(1,110),F(9,1045)),
                           (36,77,85,F(5,396),F(35,3168))]:
        x,y=F(X,H),F(Y,H)
        assert x*x+y*y==1
        K=1+x+y
        def first(t):
            return (x/2+(4*K+2*x)*t)/(x+y-1)
        def second(t):
            return (1-x/2+4*K*t)/y
        assert first(0)<second(0) and first(knee)==second(knee)<1 and second(cut)==1<first(cut)
        for t in [F(0),knee,cut]:
            vertex(x,y,t,min(first(t),second(t),1))
        print(x,y,'rates',first(0),first(knee),1,'breaks',knee,cut)
    print('9 vertices. Compared all 64 possible events on each of 45 pairs.')
if __name__=='__main__':
    audit()
