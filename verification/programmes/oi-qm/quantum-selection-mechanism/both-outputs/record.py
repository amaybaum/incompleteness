"""Exact controls of the shared-record upgrade. No exotic dependencies."""
from fractions import Fraction as F
from itertools import product
from math import comb

signs=(-1,1)
cells=tuple(product(signs,repeat=2))

def compositions(n):
    for a in range(n+1):
        for b in range(n+1-a):
            for c in range(n+1-a-b):
                yield a,b,c,n-a-b-c

def expectation(w,i=0,j=0):
    return sum(p*a**i*b**j for (a,b),p in w.items())/4

def variation(C):
    # Total mass times TV from the product of the two conditional marginals.
    mass=sum(C.values())
    if not mass:
        return 0
    u=sum(i*p for (i,j),p in C.items())/mass
    v=sum(j*p for (i,j),p in C.items())/mass
    return sum(abs(p-mass*(1+i*u)*(1+j*v)/4) for (i,j),p in C.items())/2

def cost(w,x):
    y=1-x
    z=0
    for r,t in cells:
        C={(i,j):w[i,j]*(1+i*r*x+j*t*y)/4 for i,j in cells}
        assert C[-r,-t]==0
        z+=variation(C)
    return z/(2*x*y)

def envelope2(x,g):
    return (1-x)*(1+x*g)/(1-x*x*g)

def verify(w,x):
    y=1-x
    a,b,G=expectation(w,1),expectation(w,0,1),expectation(w,1,1)
    assert expectation(w)==1
    assert all(w[i,j]==1+i*a+j*b+i*j*G for i,j in cells)
    S=x*a*a+y*b*b
    g=cost(w,x)
    assert 0<=S<=1 and g>=0
    if S<x:
        z=1-(x*a)**2-(y*b)**2
        k=2*x*y*a*b
        assert z>abs(k)
        u,v=z-k,z+k
        main=((1-G)**2-(a-b)**2)/(2*u)+((1+G)**2-(a+b)**2)/(2*v)
        assert main==g
        h=a*a+b*b
        assert g*z-(1-h)==((z*G-k)**2+4*x*y*(a*b)**2*(1-S))/(u*v)
        assert g*z>=1-h and g*(1-x*S)>=1-S/x
    if g==0:
        assert a*a==1 or b*b==1
        assert w[1,1]*w[-1,-1]==w[-1,1]*w[1,-1]==0
    assert 1-S<=envelope2(x,min(g,F(1)))
    return g

total=perfect=0
for x in (F(1,10),F(1,4),F(3,10),F(1,3),F(1,2)):
    n=12
    rows=0
    for p in compositions(n):
        w=dict(zip(cells,(F(4*j,n) for j in p)))
        g=verify(w,x)
        total+=1
        rows+=1
        perfect+=int(g==0)
    assert rows==comb(n+3,3)
print("Neutral atom refinements and exact conditional product cases",total,perfect)

for x,k in product((F(1,10),F(1,4),F(3,10),F(1,3),F(1,2)),range(21)):
    a=F(k,20)
    w={(i,j):1+i*a for i,j in cells}
    g=verify(w,x)
    assert g==(1-a*a)/(1-x*x*a*a) and 1-x*a*a==envelope2(x,g)
print("One-axis exact frontier points",5*21)

# A rational choice of c,s, filter slope d and residual contrast v.
# Conditional continuation is implemented on the *updated* field.
def circle(t):
    return 2*t/(1+t*t),(1-t*t)/(1+t*t)
def pr2(i,j,c,s,xe,xf):
    return (1+i*c*xe+j*s*xf)/4
count=0
for idx,r,t in product(range(5), range(-6,7), range(-4,5)):
    c,s=F(3,5),F(4,5)
    d,v=circle(F(idx,12))
    A=d/c
    xe,u=circle(F(r,6))
    xf,xk=circle(F(t,4))
    xf,xk=xf*u,xk*u
    assert xe*xe+xf*xf+xk*xk==1
    pair={z:F(0) for z in cells}
    score=0
    for l in signs:
        p=(1+l*d*xe)/2
        X,Y,Z=(xe+l*d)/(2*p),v*xf/(2*p),v*xk/(2*p)
        assert X*X+Y*Y+Z*Z==1
        score+=p*Z
        row=0
        for i,j in cells:
            ans=(1+l*i*A)*(1-l*d*X+i*c*(X-l*d)+j*s*v*Y)/(4*v*v)
            assert ans>=0
            assert p*ans==(1+l*i*A)*pr2(i,j,c,s,xe,xf)/2
            pair[i,j]+=p*ans
            row+=ans
        assert row==1
    assert score==v*xk
    assert all(pair[i,j]==pr2(i,j,c,s,xe,xf) for i,j in cells)
    count+=1
print("Adaptive residual implementations",count)
