"""Coordinator. Enumerate both deterministic comparisons, certify twirl and endpoints with integers."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q
def tr(a):return list(zip(*a))
def mul(a,b):return [[sum(i*j for i,j in zip(x,y)) for y in zip(*b)] for x in a]
def form(A,B):return sum(a*b for row,col in zip(A,B) for a,b in zip(row,col))
def matrix(n,f):return [[f(i,j) for j in range(n)] for i in range(n)]
for n in [5,8]:
    S=list(product((-1,1),repeat=n))
    if n==5:
        H=matrix(n,lambda i,j:1-2*(i==j))
        W=matrix(n,lambda i,j:2-5*(i==j))
        G=matrix(n,lambda i,j:10*(i==j)+1)
        L=matrix(n,lambda i,j:5-13*(i==j))
        assert mul(W,G)==matrix(n,lambda i,j:25*H[i][j])
        assert mul(mul(W,G),tr(W))==matrix(n,lambda i,j:25*G[i][j])
        assert form(W,H)==55 and form(L,H)==140
        B=[v for v in S if abs(sum(v))==1]
        pool=[(v,v,Q(1,7)) for v in [S[0],S[-1]]]+[(tuple(-x for x in v),v,Q(5,7*len(B))) for v in B]
        for i,j in product(range(n),repeat=2):
            for a,b in product([-1,1],repeat=2):
                p=sum(w for s,t,w in pool if s[i]==a and t[j]==b)
                assert p==(1+Q(3,7)*a*b*H[i][j])/4
        print('five 100 masses exact, |balanced|',len(B))
    else:
        W=H=L=matrix(n,lambda i,j:(-1)**((i&j).bit_count()))
    assert mul(W,tr(W))==matrix(n,lambda i,j:(i==j)*(25 if n==5 else 8))
    scores=Counter()
    best=-1
    for a in S:
        row=mul([a],L)[0]
        for b in S:
            value=sum(x*y for x,y in zip(row,b))
            scores[value]+=1
            if value>best:best=value; witness=(a,b)
    print(n,'deterministic maximum',max(scores),'witness',witness,'histogram',sorted(scores.items()))
    assert best==(60 if n==5 else 20)
    if n==8:
        A,B=witness
        for i,j in product(range(n),repeat=2):
            p=Counter()
            for u,v in product(range(n),repeat=2):
                for coin in [-1,1]:
                    a=A[i^u]*H[i][v]*H[u][v]*coin
                    b=B[j^v]*H[u][j]*coin
                    p[a,b]+=1
            for a,b in product([-1,1],repeat=2):
                assert Q(p[a,b],128)==(1+Q(5,16)*a*b*H[i][j])/4
        print('eight 256 masses exact')
    for i,j in product(range(n),repeat=2):
        for k,l in product(range(n),repeat=2):
            assert abs(H[i][k]+H[i][l]+H[j][k]-H[j][l])<=4
for n in [5,8]:
    count,peak,cut=((60000,6,243000) if n==5 else (4096,2,5888))
    print('sizing',n,'slot bits',count.bit_length(),'sum bits',(count*peak).bit_length(),'packet bits',count*8,'audit bits',count*12)
assert 12*Q(3,8)**8<Q(1,100)
print('five setting error',12*Q(3,8)**8)
