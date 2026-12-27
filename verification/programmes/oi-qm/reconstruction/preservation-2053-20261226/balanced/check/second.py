"""Coordinator re-encoding, independent algebra after disclosure of the test cases.
Polynomials mod X^3-1, quotient X^2+X+1 deferred to the last moment.
Tables taken as supplied fixtures, ket phases are single powers of X.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
z=range(3)
V=list(product(z,repeat=2))
A=[-1,5,-1,3,3,6,5,-1,-1]
B=[1,1,1,1,-2,1,1,1,1]
ka=[(1,0),(2,0),(1,1)]
kb=[(1,0),(0,0),(-1,2)]
def at(w,i,j):return w[3*i+j]
for W,K in [(A,ka),(B,kb)]:
 for i,j in V:
    poly=[0]*3
    for v in z:poly[((i-j)*v)%3]+=at(W,(-i-j)%3,v)
    a,p=K[i];b,q=K[j]
    poly[(p-q)%3]-=3*a*b
    assert len(set(poly))==1
def par(w,v):
 return F(sum(at(w,x,y)*at(v,(1+x)%3,(-y)%3) for x,y in V),sum(w)*sum(v))
point=[0]*9;point[3]=1
signed=[1]*9;signed[0]=-2
C=[6*a+b for a,b in zip(point,signed)]
fresh=par(C,C)
correlated=(par(point,point)+par(signed,signed))/2
assert fresh==F(-1,48) and correlated==F(1,24)
print('two identical one-site marginals, independent and common source',fresh,correlated)
def dot(a,b):return sum(i*j for i,j in zip(a,b))%3
def op(G,x):return tuple(dot(g,x) for g in G)
def dual(G): # solve the adjoint equations without a determinant formula
 if len(set(op(G,x) for x in V))<9:return
 return tuple(next(row for row in V if op(G,row)==e) for e in [(1,0),(0,1)])
def agree(test,p,q):
 for k,mark in enumerate(test):
    if mark==6:continue
    if (p if mark<3 else q)[k]!=mark%3:return False
 return True
def prob(amps,test):
 # ordered pair of post-permutation indices, then trace/effect coefficients.
 poly=[0]*3
 for i,j in product(V,repeat=2):
    a,p=amps[i]; b,q=amps[j]
    w=p-q
    for k,m in enumerate(test):
        if m==6:
            if i[k]!=j[k]:break
        elif m<3:
            if i[k]!=m or j[k]!=m:break
        else:w-=m*(i[k]-j[k])
    else:poly[w%3]+=a*b
 assert poly[1]==poly[2]
 return F(poly[0]-poly[1],12*3**sum(3<=m<=5 for m in test))
n=zeros=0
for G in product(V,repeat=2):
 H=dual(G)
 if H is None:continue
 amps={op(G,(i,j)):(ka[i][0]*kb[j][0],ka[i][1]+kb[j][1]) for i,j in V}
 terms=[(op(G,(i,j)),op(H,(k,l)),at(A,i,k)*at(B,j,l)) for (i,k),(j,l) in product(V,repeat=2)]
 for test in product(range(7),repeat=2):
    r=F(sum(w for p,q,w in terms if agree(test,p,q)),sum(A)*sum(B))
    assert 0<=r<=1 and r==prob(amps,test)
    n+=1;zeros+=not r
assert (n,zeros)==(2352,528)
print('operator trace, signed pushforward comparisons and zeros',n,zeros)
# Check the counterexample to reversing the order of the designated fresh copy.
point=[1]+[0]*8
for U,W,goal in [(point,B,F(-1,3)),(B,point,0)]:
    mass=0
    for (a,b),(c,d) in product(V,repeat=2):
        mass+=at(U,a,b)*at(U,c,d)*at(U,(-a-c)%3,(-b-d)%3)*at(W,(1+a-c)%3,(1-d+b)%3)
    assert F(mass,sum(U)**3*sum(W))==goal
print('two directed mixed controls agree')
