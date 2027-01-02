"""Rational checks of the slanted witness and four-input comparator."""
from fractions import Fraction as F
from itertools import product
from math import sqrt
assert 241**2+22**2+22**2==243**2
assert 1161**2-1146**2<187**2
assert 2*1551+241*15-22*974+22*650==-411
def law(q,t,x,y,i,j):
    a,b,c,d=q
    l=(a+b-c-d) if i==2 else 0
    r=(a+c-b-d) if j==2 else 0
    k=[[t*x,t*y,0],[t*y,-t*x,0],[0,0,a+d-b-c]][i][j]
    ps=[(1+p*l+s*r+s*p*k)/F(4) for p,s in product((-1,1),repeat=2)]
    assert min(ps)>=0 and sum(ps)==1
    return ps
for h in [F(1,24),F(1,36),F(1,1800),F(1,180000)]:
    g=18*h
    assert (1-h)*(1-g-h)>=36*h*h
    for x,y,z in [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(F(241,243),F(-22,243),F(22,243))]:
        a=(1+z)/F(2)
        d=1-a
        ref=(a,0,g*d,(1-g)*d)
        q=((1-h)*a,h,g*d,(1-g-h)*d)
        assert (9*q[1]+q[2]-18*h*x<0)==(y<0)
        if y<0: continue
        assert 9*h*h*(x*x+y*y)<=min(q[1]*q[2],q[0]*q[3])
        costs=[]
        for i,j in product(range(3),repeat=2):
            costs.append(sum(abs(p-r) for p,r in zip(law(q,6*h,x,y,i,j),law(ref,8*h,x,y,i,j)))/2)
        assert max(costs)==h
k=(25-sqrt(369))/4
assert abs(8-2*k-sqrt(18*k))<1e-13
print('144 four-input setting checks, four slanted exclusions, upper factor',k)
