"""Independent integer / rational checks for the first decision. No data inputs."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import Counter

def dot(a,b):
    return sum(x*y for x,y in zip(a,b,strict=True))

def cross(A,B):
    return [[dot(a,b) for b in B] for a in A]

def mat(n,entry):
    return [[entry(i,j) for j in range(n)] for i in range(n)]

def scale(A,k):
    return [[k*x for x in a] for a in A]

def score(A,B):
    return sum(map(dot,A,B))

M=mat(5,lambda i,j: 1-2*(i==j))
L=mat(5,lambda i,j: 5-13*(i==j))
W=mat(5,lambda i,j: 2-5*(i==j))
signs=list(product((-1,1),repeat=5))
extremes=[(dot([dot(a,y) for a in L],x),x,y) for x,y in product(signs,repeat=2)]
assert max(v for v,_,_ in extremes)==60
assert Q(60,score(L,M))==Q(3,7)
tight=[(x,y) for v,x,y in extremes if v==60]
assert Counter((abs(sum(x)),dot(x,y)) for x,y in tight)=={(5,5):2,(1,-5):20}
# Integer mixture over 28 equiprobable rows. Simultaneous flips are counted.
table=[(x,y) for x,y in tight for _ in range(4 if x==y else 1)]
assert len(table)==28
for i,j in product(range(5),repeat=2):
    counts=Counter((x[i],y[j]) for x,y in table)
    for a,b in product((-1,1),repeat=2):
        assert counts[a,b]==7+3*a*b*M[i][j]
print('Local witness',max(v for v,_,_ in extremes),len(tight),'tight pairs. All 100 probabilities pass.')
# Gram of A_i = (sqrt(10)e_i + e_6)/sqrt(11), B = W A/5.
G=mat(5,lambda i,j: 10*(i==j)+1)
assert cross(W,W)==mat(5,lambda i,j:25*(i==j))
assert score(W,M)==55
assert cross(G,W)==scale(M,25)
assert cross(W,cross(G,W))==scale(G,25)
assert Q(25,score(W,M))==Q(5,11)<Q(1,2)
assert Q(score(W,M),2*25)==Q(11,10)
# Four arbitrary final rows in [-1/2,1/2] have unit-ball columns by convexity.
assert max(dot(v,v) for v in product((Q(-1,2),Q(1,2)),repeat=4))==1
print('Five-setting orthogonality, unit Gram blocks and endpoint passed.')
H=mat(8,lambda i,j:(-1)**((i&j).bit_count()))
assert cross(H,H)==mat(8,lambda i,j:8*(i==j))
qmax_sq=8*8*8
assert Q(score(H,H),2)==32
assert 32**2>qmax_sq
assert Q(qmax_sq,64**2)<Q(3,8)**2
for pair in combinations(range(8),2):
    for other in combinations(range(8),2):
        assert sum(H[i][j]**2 for i,j in product(pair,other))==4
R=[[1,1],[1,-1]]
assert cross(R,R)==[[2,0],[0,2]]
assert Q(score(R,R)**2,2)==8
print('Eight-setting orthogonality, score and block passed.')

# Use outward interval exponentiation over rational powers.
def ceiling(q):
    return -((-q.numerator)//q.denominator)

def upper_power(q,n):
    if n==0:
        return Q(1)
    h=upper_power(q,n//2)
    v=h*h*(q if n%2 else 1)
    d=10**27 << max(0, v.denominator.bit_length()-v.numerator.bit_length())
    return Q(ceiling(v*d),d)

def sample(B,N,T,r,m0,m1,p0,p1,total_bits,count_bits):
    assert (N*2*B).bit_length()==total_bits and N.bit_length()==count_bits
    d=(r**(2*B)-1)/(2*B)
    assert all(r**j<=1+d*j for j in range(2*B+1))
    for u,t,p in ((B+m0,T,p0),(B-m1,2*B*N-T,p1)):
        assert t>N*u
        bound=upper_power(1+d*u,N)*upper_power(1/r,t)
        print('N',N,'u',u,'T',t,'certified upper in ppm',ceiling(10**6*bound))
        assert Q(ceiling(10**6*bound),10**6)<=Q(p,10**6)<Q(3,1000)
sample(3,60000,243000,Q(201,200),Q(101,100),Q(109,100),2394,2200,19,16)
sample(1,4096,5888,Q(21,20),Q(31,80),Q(39,80),2734,1995,14,13)
assert 12*Q(3,8)**8<Q(1,100)
assert (1+2*3*8)*60000==2940000
assert (1+2*3)*4096==28672
print('Setting bias, minimal counter widths and source budgets passed.')

# Extra requested criticism before viewing the coordinator's code.
# Enumerate Alice. For each fixed Alice optimize Bob component by component.
def walsh_l1(x):
    return sum(abs(dot(r,x)) for r in H)
spectra=Counter(walsh_l1(x) for x in product((-1,1),repeat=8))
assert max(spectra)==20
a=(-1,)+(1,)*7
b=tuple(-x for x in a)
assert sum(b[j]*dot(H[j],a) for j in range(8))==20
for i,j in product(range(8),repeat=2):
    c=Counter()
    for u,v,s in product(range(8),range(8),(-1,1)):
        A=s*H[i][v]*a[i^u]
        B=s*H[u][j]*H[u][v]*b[j^v]
        c[A,B]+=1
    for x,y in product((-1,1),repeat=2):
        assert c[x,y]==32+10*x*y*H[i][j]
print('Walsh L1 frequency',sorted(spectra.items()),'translation verifies 256 endpoint probabilities at 5/16')
# Check all two-setting restrictions of five with all CHSH signings.
chsh=Counter()
for i,j,k,l in product(range(5),repeat=4):
    for p,q,t in product((-1,1),repeat=3):
        chsh[p*M[i][k]+q*M[i][l]+t*M[j][k]-p*q*t*M[j][l]]+=1
assert max(chsh)==4 and min(chsh)==-4
print('All ordered and repeated five CHSH, numerator over 2',sorted(chsh.items()))
print('Optimal five pairs in lexicographic order',tight)
