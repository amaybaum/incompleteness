#!/usr/bin/env python3
"""Rational grid bound and rational higher-harmonic tail controls."""
from fractions import Fraction as F
from math import factorial, comb
from time import process_time
start=process_time()
S=lambda m: sum(F((-2)**j,factorial(j)) for j in range(m+1))
blo=F(1353,10000)
bhi=F(135336,1000000)
lnhi=F(693148,1000000)
assert blo < S(15) < S(16) < bhi
assert sum(lnhi**j/factorial(j) for j in range(10))>2
assert sum(F(17**j,factorial(j)) for j in range(50))>20000000

# Every lower endpoint contributes a lower bound for Phi(r)/r.
# At every upper endpoint bound (exp(2r)-1)/r from above.
N=1024
scale=10**16
largest=0
for j in range(N):
    def upperpower(u):
        return (u*(j+1)+N-1)//N
    lowterm=highterm=scale
    bottom=top=0
    for k in range(1,257):
        bottom+=lowterm//((2*k-1)*2*k)
        lowterm=lowterm*j//N
        if k<=20:
            top+=((2**k)*highterm+factorial(k)-1)//factorial(k)
            highterm=upperpower(highterm)
    ratio=bhi*lnhi*(F(top,scale)+F(2*2**21,factorial(21)))/F(bottom,scale)
    assert ratio<F(7,8)
    largest=max(largest,ratio)
print("single ratio upper ceil in millionths",int(largest*10**6)+1)

def gap(m,t,p,p0):
    return sum(comb(m,j)*(p**j*(1-p)**(m-j)-p0**j*(1-p0)**(m-j)) for j in range(t,m+1))

for J in [0,1,2,4,8,12,16,24]:
    # f(x) = -g_J(cos(2x)), g_J normalized antiderivative of (1-z^2)^J.
    w=[F((-1)**j*comb(J,j),2*j+1) for j in range(J+1)]
    A=[sum(w[j]*F(comb(2*j+1,j-l),2**(2*j)) for j in range(l,J+1))/sum(w) for l in range(J+1)]
    assert sum(A)==1
    assert all(v*(-1)**j>0 for j,v in enumerate(A))
    D=2**20
    assert D>=(4*(2*J+1))**2
    q=A[0]*(3-F(16,3*D))*blo-sum(abs(v)*(4*(2*j+1)**2+1) for j,v in enumerate(A) if j)/20000000
    b=A[0]*bhi+sum(abs(v) for v in A[1:])/20000000
    p=F(int((1+q)*50000),100000)
    p0=F(int((1+b)*50000)+1,100000)
    if J==1:
        assert p-p0>F(15,100)
    for m in range(1,16):
        best,t=max((gap(m,t,p,p0),t) for t in range(1,m+1))
        if best>F(1,3): break
    print("J",J,"A1",A[0],"p lower",p,"p0 upper",p0,"m",m,"threshold",t,"gap floored in millionths",int(best*10**6))
    assert m<=10 and best>F(1,3)
print("CPU stronger.py process seconds after imports",process_time()-start)
