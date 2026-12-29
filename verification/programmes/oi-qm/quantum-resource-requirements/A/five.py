#!/usr/bin/env python3
from math import factorial, comb
from fractions import Fraction as F
from time import process_time
start=process_time()
def series(a,n):
    return sum(a**j/factorial(j) for j in range(n+1))
assert series(F(16),50)>8000000
assert series(F(40),100)>10**17
d=2**24
for t in (F(19,10),F(39,20),F(2)):
    assert (1-F(2,d))*t*t*9/2>=16
    assert (1-F(2,d))*t*t*25/2>=40
    bmin=series(-t*t/2,19)
    bmax=series(-t*t/2,20)
    for J in (48,96,192):
        A=[F((-1)**l*comb(2*J+1,J-l),2*l+1) for l in range(J+1)]
        A=[v/sum(A) for v in A]
        assert sum(A)==1
        assert d>=(2*t*(2*J+1))**2
        e=[F(0),F(1,8000000)]+[F(1,10**17)]*(J-1)
        q=A[0]*(t*t-1-t**4/(3*d))*bmin-sum(abs(v)*e[l]*(1+((2*l+1)*t)**2) for l,v in enumerate(A))
        b=A[0]*bmax+sum(abs(v)*e[l] for l,v in enumerate(A))
        p=F(int((1+q)*500000),1000000)
        p0=F(int((1+b)*500000)+1,1000000)
        H=lambda p:p**4*(5-4*p)
        gap=H(p)-H(p0)
        print("t",t,"J",J,"p lower",p,"p0 upper",p0,"gap floored millionths",int(gap*10**6))
        if J==96 and t==F(39,20):
            assert gap>F(1,3)
print("CPU five.py process seconds after imports",process_time()-start)
