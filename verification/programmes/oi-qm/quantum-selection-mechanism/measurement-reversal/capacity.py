"""Exact finite controls for the archive graph and causal cut. Python 3."""
from fractions import Fraction as F
from itertools import product
from math import comb

def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def reduce_matrix(rows):
    a = [list(map(F, row)) for row in rows]
    pivot = 0
    for j in range(len(rows[0])):
        i = next((i for i in range(pivot, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[i], a[pivot] = a[pivot], a[i]
        b = [x/a[pivot][j] for x in a[pivot]]
        for i in range(len(a)):
            a[i] = b if i == pivot else [x-a[i][j]*y for x,y in zip(a[i],b)]
        pivot += 1
    return a, pivot

def graph_test():
    # Pivots first. Subsequent rows are signed interpolations of them.
    half = F(1,2)
    pivots = [[1,1,half], [1,0,half], [1,half,1]]
    tested = 0
    for extra in ([], [[1,half,0]], [[1,half,half]], [[1,half,0], [1,half,half]]):
        rows = pivots+extra
        inv = [x[3:] for x in reduce_matrix([x+y for x,y in zip(pivots,eye(3))])[0]]
        edges = [(i,j) for i,r in enumerate(rows) for j in range(3)
                 if sum(r[k]*inv[k][j] for k in range(3))]
        if extra and extra[0][-1] == 0:
            assert sum(i == 3 for i,j in edges) == 3
        accepted = 0
        for r in product((F(0),half,F(1)),repeat=len(rows)):
            good = all(r[i] == r[j] for i,j in edges)
            # Stack the three product columns without using the inverse.
            _,rank = reduce_matrix([v+[x*y for y in v] for x,v in zip(r,rows)])
            assert good == (rank == 3)
            accepted += good
            tested += 1
        assert accepted == [27, 3, 9, 3][[[],[[1,half,0]],[[1,half,half]],[[1,half,0],[1,half,half]]].index(extra)]
    print("Graph events checked against column rank",tested)

def one_bit():
    # Joint agreement and hidden table, archive conditions by preparation.
    def dist(axis,sign,g):
        joint = {(r,y):F(0) for r,y in product((-1,1), repeat=2)}
        for u,w in product((-1,1), repeat=2):
            if (u,w)[axis] == sign:
                for r in (-1,1):
                    joint[r,u] += (1+r*u*g)/4
        return joint
    cases=0
    for j in range(21):
        g=F(j,20)
        laws = [[dist(a,b,g) for b in (-1,1)] for a in range(2)]
        for cell in laws[0][0]:
            assert sum(d[cell] for d in laws[0]) == sum(d[cell] for d in laws[1])
        for d in laws[1]:
            assert sum(q for (r,y),q in d.items() if r==y) == (1+g)/2
            assert sum(abs(q-F(1,4)) for q in d.values())/2 == g/2
        # At X allow arbitrary correlation of the two error events.
        for e in (F(i,20) for i in range(11)):
            for both in (F(0),min(e,(1-g)/2)):
                x=(1+g)/2-e+2*both
                for z in (F(i,20) for i in range(21)):
                    delta=abs(x-z)
                    assert abs(z-F(1,2)) >= g/2-e-delta
                    cases+=1
    print("One-bit bounds", cases, "hidden calibrations",len(range(21)))

def volume(n,g,D,tau):
    p=(1-g)/2
    v=0
    mass=F(0)
    best=(0,None)
    for k in range(n+1):
        v+=comb(n,k)
        mass+=comb(n,k)*p**k*(1-p)**(n-k)
        bound=(2**n)*(mass-D-tau)/v
        ceiling= -(-bound.numerator//bound.denominator)
        if ceiling>best[0]:
            best=(ceiling,k)
    assert mass==1 and v==2**n
    return best

def blocks():
    for n,g in product(range(1,6), [F(0),F(1,1000),F(1,2),F(1)]):
        p=(1-g)/2
        q=[[p**((x^y).bit_count())*(1-p)**(n-(x^y).bit_count())/(2**n)
            for y in range(2**n)] for x in range(2**n)]
        assert sum(map(sum,q)) == 1
        assert reduce_matrix(q)[1] == (1 if g==0 else 2**n)
        assert volume(n,g,F(0),F(0))[0]<= 2**n
    print("Exact channel matrix ranks",20)
    # Exhaustive deterministic two-message bottlenecks under uniform archive.
    n=3
    count=0
    for a,b in product(range(8),repeat=2):
        for enc in range(256):
            ds=[(x^(b if (enc>>x)&1 else a)).bit_count() for x in range(8)]
            for k in range(n+1):
                assert sum(d<=k for d in ds)<=2*sum(comb(n,j) for j in range(k+1))
                count+=1
    print("Hamming ball controls",count)
    for n in [8,16,32,64,128]:
        cap,k=volume(n,F(1,2),F(1,100),F(1,100))
        print("n",n,"g 1/2 D,tau <= 1/100","K >=",cap,"k",k,"bits (integer)",(cap-1).bit_length())

if __name__ == "__main__":
    graph_test()
    one_bit()
    blocks()
