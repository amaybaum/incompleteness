"""Integer checks independent of the handover. Standard library only."""
from itertools import combinations, combinations_with_replacement, product
from math import prod
from fractions import Fraction as F
from random import Random
Z=range(3)
sites=list(product(Z,Z))
def index(x,y): return (x%3)*3+y%3
def line(t): return all(sum(sites[j][i] for j in t)%3==0 for i in [0,1])
lines=[t for t in combinations(range(9),3) if line(t)]
assert len(lines)==12
def det(w): return 3*sum(prod(w[i] for i in t) for t in lines)-sum(a**3 for a in w)
def psd(w): return 3*sum(a*a for a in w)<=sum(w)**2 and det(w)>=0
# Eisenstein arithmetic: tuples represent a+b*omega, omega^2=-1-omega.
def mult(u,v):
    a,b=u; c,d=v
    return a*c-b*d,a*d+b*c-b*d
def add(*l):return sum(z[0] for z in l),sum(z[1] for z in l)
def chi(n):return [(1,0),(0,1),(-1,-1)][n%3]
def rho(w,i,j):
    return add(*(mult((w[index(-i-j,y)],0),chi(y*(i-j))) for y in Z))
def direct_det(w):
    out=(0,0)
    for i in Z:
        for s in (1,-1):
            p=(s,0)
            for j in Z:p=mult(p,rho(w,j,(i+s*j)%3))
            out=add(out,p)
    return out
def branch(w,kind):
    # Literal G and G^-T, independent of reduced summation formula
    out=[0]*9
    if kind=='D':
        for (i,(a,b)),(j,(c,d)) in product(enumerate(sites),repeat=2):
            out[index(a-c,d-b)]+=w[i]*w[j]
    else:
        for i,j,k in product(range(9),repeat=3):
            (a,b),(c,d),(e,f)=sites[i],sites[j],sites[k]
            if (a+c+e)%3==0 and (b+d+f)%3==0:
                out[index(a-c,d-b)]+=w[i]*w[j]*w[k]
    return out
def check(w):
    assert direct_det(w)==(det(w),0)
    D=branch(w,'D'); T=branch(w,'T')
    assert sum(D)==sum(w)**2 and D[0]==sum(t*t for t in w)
    assert T[0]==sum(t**3 for t in w) and sum(T)-3*T[0]==2*det(w)
    for v in [D,T]:
        assert all(v[index(x,y)]==v[index(-x,-y)] for x,y in sites)
    if min(w)>=0:
        assert psd(w)==(det(w)>=0)
        if det(w)<0: assert sum(T)>0 and 3*T[0]>sum(T)
    return D,T
for z in combinations_with_replacement(range(9),3):
    check([z.count(i) for i in range(9)])
print('165 cubic interpolation nodes agree for the determinant and literal joins.')
for u,(x,y) in enumerate(sites):
    # Check the partial transpose identity on each basis table and all three blocks.
    w=[int(k==u) for k in range(9)]
    pt=[[ (0,0) for _ in range(9)] for _ in range(9)]
    for t,s in sites:
        pt[index(t+x,s)][index(s+x,t)]=chi(y*(t-s))
    for h,h2,i,j in product(Z,repeat=4):
        a,b=2*h-i,2*h2-j
        assert pt[index(a,h-a)][index(b,h2-b)]==(rho(w,j,i) if h==h2 else (0,0))
print('All nine basis matrices: partial transpose equals three conjugated Gross blocks, scaled by 1/3.')

def symp(v,w):return sum(v[i]*w[i+1]-v[i+1]*w[i] for i in range(0,len(v),2))%3
def frames(n):
    # Generate each row-reduced Lagrangian once. Choose affine offsets
    # by setting pivot coordinates to zero. Every coset has a unique such offset.
    for piv in combinations(range(2*n),n):
        other=[j for j in range(2*n) if j not in piv]
        free=[(i,j) for i in range(n) for j in other if j>piv[i]]
        mat=[[int(piv[i]==j) for j in range(2*n)] for i in range(n)]
        for row in product(Z,repeat=len(free)):
            for (i,j),v in zip(free,row):mat[i][j]=v
            if any(symp(x,y) for x,y in combinations(mat,2)):continue
            yield mat,other
def cosets(n,mat,other):
    words=list(product(Z,repeat=n))
    # On a coset, pivot values are the generating coefficients.
    offs=[tuple(sum(c[i]*mat[i][j] for i in range(n))%3 for j in range(2*n)) for c in words]
    for spec in words:
        rep=[0]*(2*n)
        for j,c in zip(other,spec):rep[j]=c
        yield [sum((v+u)%3*3**(2*n-1-j) for j,(v,u) in enumerate(zip(r,rep))) for r in offs]

# A fixed level-three witness. The last entry is a perturbation of
# diag(1/3,2/3,0) in the origin, odd, even basis with delta=1/(6*9^3).
N=3
L=2*N*9**N
tests=[[16,-2,-2,-3,8,14,-3,14,8],
       [2,1,1,-1,2,3,-1,3,2],
       [-2]+[1]*8, # pure strange state /6
       [-L-6,2*L+3,2*L+3]+[L]*6]
assert all(not psd(tests[i]) and min(tests[i])<0 for i in (0,1,3))
assert psd(tests[2])
for n in range(1,4):
    weights=[[prod(v) for v in product(w,repeat=n)] for w in tests]
    mins=[10**32]*len(tests)
    count=0
    for mat,other in frames(n):
        count+=1
        for cs in cosets(n,mat,other):
            for j,v in enumerate(weights):
                mins[j]=min(mins[j],sum(v[i] for i in cs))
    print('n',n,'frames',count,'outcomes',count*3**n,'minimum numerators',mins,'denominators',[sum(w)**n for w in tests])
    assert count==prod(3**k+1 for k in range(1,n+1))
    assert mins[0]==3**n and mins[1]==(0 if n<3 else -9) and mins[2]>=0 and mins[3]>0
print('Classification checks on the two legacy witnesses, strange state and new finite-cutoff witness passed.')
# A signed spectrum with two negative eigenvalues. v=(1,2,4), norm squared 21.
# rho=(103/100)|v><v|/21-I/100. W is multiplied by 6300.
v=[1,2,4]
w=[103*(v[x]**2+(2 if y==0 else -1)*v[(x+1)%3]*v[(x-1)%3])-21 for x,y in sites]
assert sum(w)==6300 and det(w)>0 and not psd(w)
assert min(sum(w[i] for i in t) for t in lines)>0
print('Signed counterexample to determinant alone:',w,'/',sum(w),'minimum line numerator',min(sum(w[i] for i in t) for t in lines))

def allrows(n,k,p=()):
    if k==1:
        yield list(p)+[n]
    else:
        for v in range(n+1):yield from allrows(n-v,k-1,p+(v,))
outside=0; total=0
for w in allrows(6,9):
    total+=1
    assert psd(w)==(det(w)>=0)
    if not psd(w):
        outside+=1
        T=branch(w,'T')
        assert 3*T[0]>sum(T)>0
print('All',total,'ordinary denominator-six tables:',outside,'outside, all have positive T and centre >1/3 after selection.')
rng=Random(1551)
for _ in range(150): check([rng.randrange(-5,9) for _ in range(9)])
print('Additional 150 signed integer identity checks passed.')
