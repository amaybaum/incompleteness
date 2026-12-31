"""Exact checks of conservative constants for the two-resource experiment."""
from fractions import Fraction as Q
from math import factorial
def log_bounds(a):
    # log a = 2 atanh((a-1)/(a+1)) with positive series tail
    x=Q(a-1,a+1)
    z=sum(2*x**(2*j+1)/(2*j+1) for j in range(14))
    return z,z+2*x**29/(29*(1-x*x))
l,u=log_bounds(2)
assert 52*l>36 and 2*36**2*25<4095*16
# c(.8) increases from c(0), exp[2 c(.8)] = 5/exp(.8)<4.
assert 5<4*(1+Q(4,5))
v=(32*u+log_bounds(3)[1])/36
assert v<Q(647,1000) and (1+v)/2+Q(2,100)<Q(85,100)
assert Q(23,1000)**2>Q(2,4096) and (1+Q(23,1000)+Q(4096,1<<52))/2<Q(512,1000)
risk=1/sum(Q(25,2)**j/factorial(j) for j in range(70))
assert risk<Q(373,10**8)
print('12-qubit design. Clean classical v ceiling',float(v),'one-sided risk below',float(risk))
# Real return, rank and finite schedule cross-checks.
assert 10**2 * 2 * 20**2 < 300**2
assert 2237**2*20>10000**2 and 3163**2*10>10000**2
assert Q(2237+3163,10000)+Q(3,40)<2*Q(9,10)**2-1
assert 2*5896080>=1200**2*Q(8189,1000) and sum(Q(8189,1000)**j/factorial(j) for j in range(80))>3600
assert 24*(1+29*Q(8,92)**2)<30
print('Real return and three-level witness inequalities OK')
