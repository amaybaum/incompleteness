# Steane code: a fully known cell, stored in 7; every damage of one cell corrected with ordinary readings
from itertools import product, combinations
from fractions import Fraction as F
H=[0b1010101,0b1100110,0b1111000]; Lg=0b1111111
par=lambda x:bin(x).count('1')&1
syn=lambda x:tuple(par(x&h) for h in H)
fix={syn(1<<i):1<<i for i in range(7)}; fix[(0,0,0)]=0
assert all(par(a&b)==0 for a in H for b in H) and all(par(a&Lg)==0 for a in H) and par(Lg&Lg)==1
ok=0
for i in range(7):
    for dq,dp in product((0,1),repeat=2):
        eq,ep=dq<<i,dp<<i
        ok+= par((eq^fix[syn(eq)])&Lg)==0 and par((ep^fix[syn(ep)])&Lg)==0
print('single-cell damages kept both logical values:',ok,'of 28')
bad=sum(par((x^fix[syn(x)])&Lg) for x in((1<<i)|(1<<j) for i,j in combinations(range(7),2)))
print('double q-damages that spoil it:',bad,'of 21')
e=F(1,100); f=1-(1-e)**7-7*e*(1-e)**6; print('failure bound at 1%:',float(f))
e=F(1,30); print('at 1/30',float(1-(1-e)**7-7*e*(1-e)**6))
