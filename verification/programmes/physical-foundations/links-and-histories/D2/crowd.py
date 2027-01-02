# The crowd test: n bodies have met one device each; ALL bodies are asked (fair independent choices a_i), only then a device is asked b.
# q devices of equal contents answer alike.  Best mean S over all laws, however far and fast the influence: 4*E[max(#a=0,#a=1)]/q.  Exact numbers.
from fractions import Fraction as F
from math import comb, sqrt
from itertools import product
def best(q): return F(4*sum(comb(q,p)*max(p,q-p) for p in range(q+1)), q*2**q)
# brute force over every law for q=2: device answers B0(a),B1(a) any +-1 function of both choices; body answers optimal (any function of both choices)
def brute(q):
    A=list(product((0,1),repeat=q)); top=-9; N=2**q
    for B0 in product((1,-1),repeat=N):
        for B1 in product((1,-1),repeat=N):
            t=sum(abs(B0[k]+(-1)**a[i]*B1[k]) for k,a in enumerate(A) for i in range(q))
            top=max(top,F(2*t,N*q))
    return top
print("q devices of equal contents, best mean S:",", ".join(f"{q}: {best(q)}" for q in range(1,8)))
print("the same by trying every law, q=1,2:",brute(1),brute(2))
ok=all(best(q)<=2+2/sqrt(q)+1e-12 for q in range(1,400)); print("below 2+2/sqrt(q) for q=1..399:",ok)
def first(S): return next(q for q in range(1,2000) if best(q)<S)
print("smallest q with best mean S below 17/8:",first(F(17,8)),"; below 2*sqrt2:",next(q for q in range(1,99) if float(best(q))<2*sqrt(2)),"; below 9/4:",first(F(9,4)))
print("devices with m contents, n couples, 17/8 for all needs m >= n/256; e.g. n=2^40: at least",40-8,"yes/no digits per device")
