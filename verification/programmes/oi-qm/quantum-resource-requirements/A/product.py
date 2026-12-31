#!/usr/bin/env python3
"""Rational checks for the coin amplification and the finite single-block bound."""
from fractions import Fraction as F
from math import comb, factorial
from time import process_time
start=process_time()

# Alternating Taylor sum bracketing exp(-2), decreasing terms after j=2.
S=lambda m: sum(F((-2)**j,factorial(j)) for j in range(m+1))
blo=F(1353,10000)
bhi=F(136,1000)
assert blo < S(15) < S(16) < bhi
p=F(702,1000)
p0=F(568,1000)
assert (3-F(16,3*1024))*blo > 2*p-1
assert bhi==2*p0-1

def gap(m,t):
    return sum(comb(m,j)*(p**j*(1-p)**(m-j)-p0**j*(1-p0)**(m-j)) for j in range(t,m+1))

def kraw(m,s,t):
    # Fourier coefficient of an upper tail at a specific monomial with s factors.
    return F(sum((-1)**(s-a)*comb(s,a)*comb(m-s,b)
                 for a in range(s+1) for b in range(m-s+1) if a+b>=t),2**m)

for m in range(1,15):
    best,t=max((gap(m,t),t) for t in range(1,m+1))
    weights=[kraw(m,s,t) for s in range(m+1)]
    assert sum(comb(m,s)*weights[s]**2 for s in range(m+1))==weights[0]
    assert sum(comb(m,s)*abs(weights[s]) for s in range(1,m+1))**2<=F(2**m-1,4)
    assert best==sum(comb(m,s)*weights[s]*((2*p-1)**s-(2*p0-1)**s) for s in range(1,m+1))
    print("rational m",m,"threshold",t,"gap floored to millionths",int(best*10**6))
    if m==12:
        assert best>F(1,3)

# Rigorous coarse check at d=2^64. ln(2)<1, sqrt(ln(2d))<9.
d=2**64
k=2**32
u=F(2,2**16)
assert u*u>=F(1,k)+F(1,4*d)
loss=2*u+4*(2*u+F(4,2**32))*9
numerator=(3-F(16,3*d))*blo-bhi-F(1,5)-loss
assert numerator>0
# ln(2)<.7 by exp(.7)>2, truncating the positive series.
assert sum(F(7,10)**j/factorial(j) for j in range(5))>2
bound=numerator/(F(14,10)*(1-blo))-F(k*34,d)
assert bound>F(4,100)
print("certified raw bits/d floor in millionths at n=64 delta=1/10",int(bound*10**6))
print("CPU product.py process seconds after imports",process_time()-start)
