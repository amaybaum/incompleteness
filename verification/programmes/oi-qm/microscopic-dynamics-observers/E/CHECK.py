"""One-shot exact algebra controls for E, Python 3 standard library.

Decision rule fixed before running. Abort on any failed control, emit no
conclusion unless the physical basis, thermal polynomials, independent
commuting witnesses, unitality, parities and wrong-mechanism controls pass.
Print measured commutant and Jordan dimensions, compare to the dimensions
of the two-projector span and full block algebra. No empirical verdict.
Complex numbers are PAIRS OF INTEGERS, rational elimination is exact.
"""
from fractions import Fraction as F
from itertools import product

def req(test, note):
    if not test:
        raise ValueError(note)

def make(n,f): return tuple(tuple(f(j,k) for k in range(n)) for j in range(n))
def mat(rows): return tuple(tuple((x,0) for x in r) for r in rows)
def mul(c,d):
    a,b = c
    u,v = d
    return (a*u-b*v,a*v+b*u)
def conj(z): return z[0],-z[1]
def total(xs):
    xs=list(xs)
    return sum(x[0] for x in xs),sum(x[1] for x in xs)
def dot(A,B):
    n=len(A)
    return make(n,lambda j,k:total(mul(A[j][r],B[r][k]) for r in range(n)))
def dag(A): return make(len(A),lambda j,k:conj(A[k][j]))
def times(a,A):
    if isinstance(a,int): a=(a,0)
    return make(len(A),lambda j,k:mul(a,A[j][k]))
def add(*args):
    return make(len(args[0]),lambda j,k:total(A[j][k] for A in args))
def sub(A,B): return add(A,times(-1,B))
def sq(A): return dot(A,A)
def outer(A,B):
    b=len(B)
    return make(len(A)*b,lambda j,k:mul(A[j//b][k//b],B[j%b][k%b]))
def ident(n): return make(n,lambda j,k:(int(j==k),0))
def unit(j,k): return make(4,lambda r,c:(int(r==j and c==k),0))
def flat(A): return [x for row in A for z in row for x in z]
def tr(A): return total(A[j][j] for j in range(len(A)))
def comm(A,B): return sub(dot(A,B),dot(B,A))
def insert(R,x):
    v=list(map(F,x))
    for k in range(len(v)):
        a=v[k]
        if not a: continue
        if k not in R:
            R[k]=[b/a for b in v]
            return True
        v=[b-a*c for b,c in zip(v,R[k])]
    return False

I=ident(4)
O=times(0,I)
i=(0,1)
S,T=unit(3,3),sub(I,unit(3,3))
herm=[unit(j,j) for j in range(4)]
for j in range(4):
    for k in range(j):
        herm.extend([add(unit(j,k),unit(k,j)),times(i,sub(unit(j,k),unit(k,j)))])
def kernel(gens):
    R={}
    for B in herm: insert(R,[x for A in gens for x in flat(comm(A,B))])
    return len(herm)-len(R)
def jordan(gens):
    R={}
    words=[]
    def push(A):
        req(dag(A)==A,'Hermitian Jordan word')
        if insert(R,flat(A)): words.append(A)
    for A in [I]+gens: push(A)
    k=0
    while k<len(words):
        for A in words[:k+1]: push(add(dot(A,words[k]),dot(words[k],A)))
        k+=1
    return len(words)

X=mat([[0,1],[1,0]])
Z=mat([[1,0],[0,-1]])
Y=times(i,dot(X,Z))
J=[times(i,sub(unit(c,b),unit(b,c))) for b,c in [(1,2),(2,0),(0,1)]]
W=add(mat([[-1,0,0,0],[0,0,1,1],[0,0,1,-1],[1,0,0,0]]),
      times(i,mat([[0,1,0,0],[0,0,0,0],[0,0,0,0],[0,1,0,0]])))
req(dot(dag(W),W)==times(2,I),'Bell normalization')
for A,G in zip([X,Y,Z],J):
    L=add(outer(A,ident(2)),outer(ident(2),A))
    req(dot(L,W)==times(2,dot(W,G)),'Cartesian basis from physical spins')
    req(comm(S,G)==O and comm(T,G)==O and dot(sq(G),G)==G,'sector and eigenvalues')
req(add(*(sq(G) for G in J))==times(2,T),'Casimir')
req(comm(J[0],J[1])==times(i,J[2]),'Lie orientation')
def thermal(G): return add(times(4,I),sq(G),times(3,G))
for G in J:
    H=thermal(G)
    req(H==dag(H) and tr(H)==(18,0) and tr(dot(S,H))==(4,0),'Gibbs normalization')
    req(dot(H,thermal(times(-1,G)))==times(16,I),'inverse thermal polynomial')
    req(add(dot(T,dot(H,T)),dot(S,dot(H,S)))==H,'direct update')
U=add(outer(S,X),outer(T,ident(2)))
req(dot(U,dag(U))==ident(8),'neutral pointer unitary')
req(all(comm(U,outer(G,ident(2)))==times(0,U) for G in J),'pointer charge')
dims=[]
for gens in [[J[2]],[J[0],J[2]],J]:
    H=[thermal(A) for A in gens]
    dims.append((kernel(H),jordan(H)))
    req(kernel(H)==kernel(gens) and jordan(H)==jordan(gens),'Gibbs generators')
req(dims[0][0]>2 and dims[1][1]<10,'inadequate menus')
req(kernel(herm)==1 and jordan(herm)==16 and kernel([I])==16,'rank controls')

A,B=outer(Z,ident(2)),outer(ident(2),Z)
ZZ,XX=outer(Z,Z),outer(X,X)
P=add(unit(0,0),unit(3,3))
Q=sub(I,P)
fine=[unit(j,j) for j in range(4)]
pure=mat([[1]*4 for _ in range(4)]) # four times normalized |++><++|
results=[]
for branch in [[[P],[Q]],[fine[0::3],fine[1:3]],[[dot(A,P)],[dot(A,Q)]]]:
    K=sum(branch,[])
    req(add(*(dot(dag(L),L) for L in K))==I,'TP')
    req(add(*(dot(L,dag(L)) for L in K))==I,'unital')
    req(all(comm(L,G)==O for L,G in product(K,[A,B])),'local Z conservation')
    scores=[]
    for ks,R in zip(branch,[P,Q]):
        req(add(*(dot(dag(L),L) for L in ks))==R,'calibration')
        req(all(dot(R,L)==L for L in ks),'reread')
        Yout=add(*(dot(L,dot(pure,dag(L))) for L in ks))
        req(tr(Yout)==(2,0),'label probabilities')
        scores.append(F(tr(dot(add(I,XX),Yout))[0],4))
    results.append(scores)
req(results==[[1,1],[F(1,2),F(1,2)],[0,0]],'wrong mechanisms')
req(kernel([A,B])>2 and comm(A,XX)!=O,'missing protection')
req(kernel([XX,A,ZZ])==2,'logical plus parity')
# Causality control. Two independent equal thermal records survive a
# delayed swap. Unequal sector states in the same label need not.
swap=make(16,lambda j,k:(int(j==4*(k%4)+k//4),0))
def perm(H): return dot(swap,dot(H,swap))
req(all(perm(outer(H,H))==outer(H,H) for H in map(thermal,J)),'identical streams')
bad=outer(unit(0,0),unit(1,1))
req(perm(bad)!=bad,'delayed swap')
print('All exact controls passed.')
for axes,(k,r) in zip(['z','xz','xyz'],dims):
    print(axes,'commutant',k,'Jordan',r,'CP criterion',k==2,'positive criterion',r==10)
print('Parity local Z commutant',kernel([A,B]),'logical XX,ZI,ZZ commutant',kernel([XX,A,ZZ]))
print('Conditional XX plus for even, odd in direct / refined / phase')
print(*(' '.join(map(str,pair)) for pair in results),sep='\n')
