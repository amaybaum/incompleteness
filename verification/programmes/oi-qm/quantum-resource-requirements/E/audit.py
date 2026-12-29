#!/usr/bin/env python3
"""Secondary arithmetic and logic audit of the synthetic plan, after FIRST draft."""
import datetime, time
from fractions import Fraction as F
from itertools import product
from math import comb, factorial
start=time.process_time()
print(datetime.datetime.now(datetime.timezone.utc).isoformat())
# Slots, setting or mask bits, outcome positions and duration in microseconds.
series=[(25000,8,8,20),(50000,8,8,20),(50000,24,8,20),(25000,28,8,20),
        (25000,16,8,20),(50000,1,1,20),(50000,4,4,20),(25000,8,8,20),
        (771,0,1,20),(3084000,0,8,20),(6400000,0,1,20),(20000000,8,0,1)]
def totals(table):
    return [sum(s[0]*(s[i] if i else 1) for s in table) for i in range(4)]
s=totals(series[:8])
a=totals(series)
print("science and diagnostics",s,"all",a,"bytes",64*a[0])
assert s==[300000,3350000,1850000,6000000]
assert a==[29784771,163350000,32922771,215695420]
assert a[0]*64==1906225344
assert comb(644,2)==207046 and comb(644,2)*128==26501888
print("power envelope J",a[-1]*9000/1e6)
def exp_neg_upper(x):
    # Truncate the positive exponential series and invert
    return 1/sum(F(x**j,factorial(j)) for j in range(500))
risk=15*exp_neg_upper(20)+F(comb(771,5),10**25)+257*exp_neg_upper(36)+2*exp_neg_upper(32)+2**256*exp_neg_upper(250)
print("combined probability budget",float(risk))
assert risk<F(316,10**10)
grid=2*100000*(F(1,64)-F(3,1000))**2
# Use a smaller rational exponent for a short exact upper bound
assert grid>F(255,8)
assert exp_neg_upper(F(255,8))<F(15,10**15)
print("grid exponent",float(grid))
# Random-access benchmark by exhaustive choice of two decoding strings
x=list(product((0,1),repeat=2))
def hamming(u,v):
    return sum(a!=b for a,b in zip(u,v))
worst=min(sum(min(hamming(u,y),hamming(u,z)) for u in x) for y,z in product(x,repeat=2))
assert worst==2
# Two fixed Pauli challenges used in C, keeping signs on both basis inputs.
def op(p,t):
    a,b=p
    return t^a,(-1)**(b*t)
for b,(p,q) in enumerate([((0,0),(1,1)),((1,0),(0,1))]):
    for t in range(2):
        x1,u=op(p,t)
        x2,v=op(q,x1)
        y1,w=op(q,t)
        y2,z=op(p,y1)
        assert x2==y2==1-t
        assert u*v==(-1)**b*w*z
        assert w*z==(-1)**t
print("random-access and fixed branch challenges passed")
print("PASS. CPU after imports",time.process_time()-start)
