"""Independent arithmetic cross-checks on the reported proofs. Standard library only."""
from itertools import product,combinations
from collections import Counter
from math import comb
from fractions import Fraction as F
assert __debug__
B=(0,1)
words=list(product(B,repeat=2))
def diff(role):
    return (role[0]+role[-1]-role[1]-role[2])/2
for m in (2,3):
    for cells in product(B,repeat=m*m):
        table=[cells[k:k+m] for k in range(0,len(cells),m)]
        crossed=False
        n=0
        for i,j,k,l in product(range(m),repeat=4):
            hit=table[i][k]+table[j][l]+2-table[i][l]-table[j][k]
            crossed |= hit==4
            n=max(hit,n)
        sets=[{r for r,c in enumerate(row) if c} for row in table]
        nested=all(u<=v or u>=v for u,v in combinations(sets,2))
        assert crossed != nested and (n<=3)==nested
    print('Nested iff no alternating square',m,2**(m*m))
for m in (2,3):
    passed=0
    for a in product(B,repeat=m*m):
        invariant=all(a[i*m+k]+a[j*m+l]==a[i*m+l]+a[j*m+k]
                      for (i,j),(k,l) in product(combinations(range(m),2),repeat=2))
        unary=all(a[i]==a[i%m] for i in range(m*m)) or all(a[i]==a[m*(i//m)] for i in range(m*m))
        assert invariant==unary
        passed+=invariant
    print('Exchange-invariant binary transcripts',m,passed)
for wt in [(1,0,0,0),(1,1,1,1),(3,1,1,3)]:
    hits=[F(sum(c for (x,y),c in zip(words,wt) if (x^a) and (y^b)),sum(wt)) for a,b in words]
    print('Physical two-station control, both fired',wt,*hits,'gap',diff(hits))
    assert diff(hits) in (F(1,2),0,F(1,4))
for x,y,h,k in product(B,repeat=4):
    a,b,w=1-2*(x!=h),1-2*(y!=k),1-2*(x!=y)
    assert a+b+2*w*(h+k)+4*((x!=h) and (y!=k))==1+w*(1+4*h*k)
print('Single-ticket identity 16 cases')
for p in B:
    # Two independent 2-bit histories on each side, one bit identifies the source.
    normal=equal=balanced=0
    allowed=[(l,r) for l,r in product(range(4),repeat=2) if (l^r)%2==p]
    for mask in range(1<<8):
        block=[pair for i,pair in enumerate(allowed) if (mask>>i)&1]
        good=Counter(l%2 for l,r in block)
        if not (good[0]*good[1]):continue
        normal+=1
        balanced+=good[0]==good[1]
        crossed=sum((l^r)%2!=p for l,r in product(*map(set,zip(*block))))
        assert crossed**2>=4*good[0]*good[1]
        equal+=crossed**2==4*good[0]*good[1]
    print('Crossed cost',p,normal,balanced,equal)
    assert (normal,balanced,equal)==(225,69,33)
for r in B:
    live=0
    for t,i,j in product(B,range(6),range(5)):
        # t is the lag. The payload is 1 and is pivotal iff the other five sum to one at lag zero.
        c=r^(2<=t+i<=4)
        if not t and c+j==1:
            live+=comb(5,i)*comb(4,j)
    print('Live numerators',r,live)
    assert live==(53,107)[r]
assert F((107-53)**2,2*2048**2)==F(729,2097152)
# Independent reconstruction of the trit controls through sparse zero-sum triples.
P=list(product(range(3),repeat=2))
point={(0,0):1}
def seed(t):
    c=Counter()
    for (a,b),(i,j) in product(t,repeat=2):
        rest=(-(a+i)%3,-(b+j)%3)
        c[(a-i)%3,(j-b)%3]+=t[a,b]*t[i,j]*t.get(rest,0)
    return Counter({k:v for k,v in c.items() if v})
def probe(s,v):
    return {z:sum(k*v.get(((z[0]+x)%3,(z[1]-y)%3),0) for (x,y),k in s.items()) for z in P}
for z in P:
    v={p:(-2 if p==z else 1) for p in P}
    assert probe(seed(point),v)==v and not seed(v)
print('All nine directed offsets and reverse zero prefixes pass')
w={p:k for p,k in zip(P,(5,1,0,0,2,0,0,0,1)) if k}
u=seed(w)
z=(2,1)
v={p:(-2 if p==z else 1) for p in P}
num=0
for (x,a),(i,b),(j,c),(k,d) in product(u,repeat=4):
    if i!=x or j!=k or (a+b-c-d)%3: continue
    num+=u[x,a]*u[i,b]*u[j,c]*u[k,d]*v[(2+x+j)%3,(1-a-b)%3]
assert num==-662681250 and 6*9**12==1694577218886
print('13-trit record',num,'/',6*9**12)
print('PASS')
