"""Small-bias and information controls, no libraries beyond Python 3.12."""
from math import exp, log, log2, sqrt
from collections import Counter
from itertools import product
from fractions import Fraction as F

def example(n,s,v):
    d=1<<n
    lam=min(.995*sqrt((d-1)/2),(s-n)*log(2))
    L=lam*sqrt(2/(d-1))
    c=(-log(1-L)-L)/2
    # bound bias by 2^(n-s)
    cost=(lam*v-log(exp(c)+exp(lam-(s-n)*log(2))))/log(2)
    chi=log2(3+(1<<(3*n))/(1<<s))
    early=sqrt(2/d)+d*2**(n-s)
    return cost,chi,early

def field(a,b,poly):
    t=0
    while b:
        if b&1:
            t^=a
        a<<=1
        if a.bit_length()==poly.bit_length():
            a^=poly
        b>>=1
    return t

def signbits(a,b,poly,d):
    x=0
    for i in range(d):
        x|=(b&1)<<i
        b=field(a,b,poly)
    return x

def tiny():
    d=8
    q=16
    poly=0b10011
    assert all(len({field(a,b,poly) for b in range(q)})==q for a in range(1,q))
    p=Counter(signbits(a,b,poly,d) for a,b in product(range(q),repeat=2))
    top=0
    for mask in range(1,1<<d):
        k=sum((1-2*((x&mask).bit_count()%2))*cnt for x,cnt in p.items())
        roots=sum(fieldpoly(a,mask,poly)==0 for a in range(q))
        assert k==q*roots and k<=q*(mask.bit_length()-1)
        top=max(top,k)
    # Enumerate arbitrary chosen edges and alignments for a three-shift sub-menu.
    # Test exponential-moment transfer via an integer polynomial instead of floating point.
    pmax=0
    for choices in product(*[[(1<<i)|(1<<(i^s)) for i in range(d) if i<(i^s)] for s in (1,2,3)]):
        for signs in product((-1,1),repeat=3):
            def weight(x):
                out=1
                for k,t in zip(choices,signs):
                    out*=3+t*(1-2*((x&k).bit_count()%2))
                return out
            diff=F(sum(w*weight(x) for x,w in p.items()),q*q)-F(sum(weight(x) for x in range(1<<d)),1<<d)
            assert abs(diff)<=F(d-1,q)*(4**3-3**3)
            pmax=max(pmax,abs(diff))
    print('masks, maximal bias, weighted controls, max deviation',2**d-1,F(top,q*q),8**3,pmax)

def fieldpoly(a,mask,poly):
    value=0
    for digit in bin(mask)[2:]:
        value=field(a,value,poly)^int(digit)
    return value

tiny()
for n,s in [(10,64),(16,256),(20,1024),(24,4096),(32,65536)]:
    print('n, total seed, v=.98, cut bits, quantum note bits, early score cap',
          n,2*s,*[float('%.10g'%x) for x in example(n,s,.98)])
assert 980<example(20,1024,.98)[0]<990
# Strict example without computing roots or exponentials. Set lambda=695.
# L<=.96, c(L)<=ln(5), bias*exp(lambda)<=1, and ln(6)<2.
def check():
    assert 2*695**2*25**2 < (2**20-1)*24**2
    # Bound ln2 using 2 atanh(1/3) with geometric tail.
    L2=2*sum(F(1,(2*j+1)*3**(2*j+1)) for j in range(8))
    U2=L2+F(9,4*17*3**17)
    assert 695<1004*L2
    val=F(98,100)*695
    assert val-2-val**2/(2*(1<<20))>979*U2
    # For beta=.01, h2(beta)<.09 (2^9 > 100*(1+1/99)^99).
    assert 100*(100**99) < (1<<9)*(99**99)
    assert 979-2-2048*F(1,100)-F(9,100)>956
    print('rational certificate >979 cut, >956 residual')
check()
