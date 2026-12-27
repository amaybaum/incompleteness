"""Exact success, accuracy, resource and boundary checks. Only displayed decimals round."""
from fractions import Fraction as F
from decimal import Decimal, localcontext
from itertools import product
from random import Random
from math import prod
Z=range(3)
points=list(product(Z,Z))
def at(x,y): return 3*(x%3)+y%3
def triple(w):
    return [sum(w[at(x,y)]*w[at(x+i,y-j)]*w[at(x-i,y+j)] for x,y in points) for i,j in points]
def conv(x,y):
    return [sum(x[t]*y[(i-t)%3] for t in Z) for i in Z]
def power(x,n):
    v=[1,0,0]
    for _ in range(n): v=conv(v,x)
    return v
def agree(w,n):
    # Transpose on output so the same operation implements the next stage.
    r=[power(w[3*i:3*i+3],n) for i in Z]
    return [r[j][i] for i,j in points]
def literal(w,n):
    z=[0]*9
    for seq in product(range(9),repeat=n):
        row=seq[0]//3
        if all(t//3==row for t in seq):
            z[at(sum(t%3 for t in seq),row)]+=prod(w[t] for t in seq)
    return z
def fmt(z):
    with localcontext() as ctx:
        ctx.prec=12
        return format(Decimal(z.numerator)/Decimal(z.denominator),'.7E')
def plan(v,K):
    P,b=v[0:2]
    H=P+2*b; B=P-b; A=sum(v[3:6])
    assert b==v[2] and A==sum(v[6:]) and B>A
    n=1
    while 2*(K*(K+1)+1)*A**n > B**n:n+=1
    c=(H**n+2*B**n)//3
    delta=B**n-2*A**n
    return n,(K*c+delta-1)//delta
def records(w,n,m):
    v=triple(w)
    x=agree(v,n)
    y=agree(x,m)
    pT=F(sum(v),sum(w)**3)
    pX=F(sum(x),sum(v)**n)
    pY=F(sum(y),sum(x)**m)
    allpass=F(sum(y),sum(w)**(3*n*m))
    assert pT**(n*m)*pX**m*pY==allpass
    good=F(y[0],sum(y))
    assert F(x[0]**m,sum(y))<=good
    return good,pT,pX,pY,allpass,3*n*m/allpass,3*n*m/(pT*pX*pY)
def report(w,n,m):
    a,T,X,Y,batch,once,store=records(w,n,m)
    print('w0',F(w[0],sum(w)),'N,M',n,m,'units',3*n*m,'acceptance T, X, Y:',fmt(T),fmt(X),fmt(Y))
    print('  conditional centre',fmt(a),'batch p',fmt(batch),'batch mean',fmt(once),'stored mean',fmt(store))

rng=Random(841)
for _ in range(60):
    w=[rng.randrange(0,6) for _ in range(9)]
    for n in (1,2,3):assert agree(w,n)==literal(w,n)
print('180 direct comparisons with cyclic convolutions passed.')
L=[1,1,1,0,0,0,0,0,0]; U=[1,1,0,1,0,0,0,0,0]
assert triple(U)==[3]+[0]*8
assert triple(L)==[3,3,3]+[0]*6
assert sum(i*i for i in U)==sum(i*i for i in L)==3
print('Uniform line versus triangle: T outputs',triple(L),triple(U),'over 27.')
for a in (8,16,32):
    w=[a]+[1]*8
    n,m=plan(triple(w),60)
    report(w,n,m)
    assert records(w,n,m)[0]>=F(19,20)
w=[8]+[1]*8
opts=[(records(w,n,m)[-1],n,m) for n in range(1,7) for m in range(1,11) if records(w,n,m)[0]>=F(19,20)]
print('Smallest stored mean in the 6 by 10 grid, no global optimality claim:')
_,n,m=min(opts); report(w,n,m)
# Ordinary PSD control: isotropic state with w0=1/3, other entries 1/12.
for n,m in product(range(1,8),repeat=2):
    assert records([4]+[1]*8,n,m)[0]<=F(1,3)
print('49 boundary controls stayed at or below 1/3.')
# Check a geometric growth schedule with zero marginal error (B=H).
seed=[4,0,0,1,0,0,1,0,0]
n,m=plan(seed,60)
z=agree(agree(seed,n),m)
assert F(z[0],sum(z))>=F(19,20)
print('B=H limit:',n,m,'accuracy',fmt(F(z[0],sum(z))))
