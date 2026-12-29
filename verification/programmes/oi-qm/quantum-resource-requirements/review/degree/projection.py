"""Independent finite GF(2) and rational checks for the fixed-degree extension."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from time import process_time

start=process_time()

def rank(rows):
    pivots={}
    for row in rows:
        while row:
            bit=row.bit_length()-1
            if bit not in pivots:
                pivots[bit]=row
                break
            row ^= pivots[bit]
    return len(pivots)

def masks(n,t):
    return [s for s in range(1<<n) if s.bit_count()<=t]

def evaluate(x,mon):
    return sum(1<<i for i,u in enumerate(mon) if x&u==u)

def dim(n,t):
    return sum(comb(n,j) for j in range(t+1))

def counterexample():
    rows=[]
    for d in range(1,16):
        if d.bit_count()<=2:
            x=d&(-d)
            rows.append((x,d^x))
        if d in (7,11):
            rows.append((3,d^3))
    shifts={x^y for x,y in rows}
    assert len(shifts)==12 and {d&7 for d in shifts}==set(range(8))
    assert len(shifts)>dim(4,2)
    for keep,want in [(2,1),(0,5)]:
        mon=[s for s in masks(4,2) if s.bit_count()>=keep]
        vec=[evaluate(x,mon)^evaluate(y,mon) for x,y in rows]
        assert rank(vec)==want
        if keep==2:
            assert Counter(vec)==Counter([0]*10+[1,1])
            # Check the represented parity directly on all 64 homogeneous labels.
            for A in range(64):
                def phase(x):
                    return sum(int(x&s==s) for i,s in enumerate(mon) if A>>i&1)%2
                assert all((phase(x)^phase(y))==((A&1) if x^y in (7,11) else 0) for x,y in rows)
        print('four-coordinate shattering, degree lower cutoff',keep,'shifts',len(shifts),'rank',rank(vec))

def projected_collisions():
    # Deliberately concentrated first endpoints on six coordinates.
    edges=[(0,d) if d<41 else (d&7,d^(d&7)) for d in range(1,64)]
    degrees=Counter(i for e in edges for i in e)
    K=len(edges)
    oriented=[]
    for x,y in edges:
        if degrees[x]>degrees[y]:
            x,y=y,x
        if degrees[x]**2<=4*K:
            oriented.append((x,y))
    assert 2*len(oriented)>=K
    xcount=Counter(x for x,y in oriented)
    assert max(xcount.values())**2*K<=16*len(oriented)**2
    # All linear maps to two bits, including singular ones.
    collisions=0
    tvs=[]
    for a in range(64):
        for b in range(64):
            counts=Counter(((a&x).bit_count()%2)+2*((b&x).bit_count()%2) for x,y in oriented)
            collisions+=sum(c*c for c in counts.values())
            tvs.append(Q(sum(abs(4*counts[i]-len(oriented)) for i in range(4)),8*len(oriented)))
    c=sum(v*v for v in xcount.values())
    assert collisions==4096*(3*c+len(oriented)**2)//4
    assert min(tvs)**4*K<=16
    print('all 4096 maps 6 to 2 bits, retained edges',len(oriented),'max endpoint count',max(xcount.values()),'min TV',min(tvs))

def degree_three():
    n,m,r=12,3,3
    M=masks(n,r)
    E=[evaluate(z,M) for z in range(1<<n)]
    psi=[evaluate(a,masks(m,r-1)) for a in range(1<<m)]
    def P(z):
        return (z^(z>>6))&7
    groups=defaultdict(list)
    for d in range(1,1<<n):
        x,y=d&63,d&(~63)
        groups[P(x),P(y)].append((x,y,E[x]^E[y]))
    assert len(groups)==64 and min(len(set(x for x,y,v in g)) for g in groups.values())==8
    ordered=[v for g in groups.values() for x,y,v in g]
    gh=sum(1<<i for i,u in enumerate(M) if u.bit_count()==r)
    assert rank(ordered)==2*(dim(6,3)-1) and rank(v&gh for v in ordered)==2*comb(6,3)
    prior=[]
    found=[]
    old_points=[]
    for a in range(8):
        b=0
        if rank([psi[i] for i in old_points+[a]])==rank([psi[i] for i in old_points]):
            continue
        # Build a separating functional over the projected polynomial evaluations.
        h=next(w for w in range(1<<dim(m,r-1)) if (w&psi[a]).bit_count()%2 and
               all((w&psi[i]).bit_count()%2==0 for i in old_points))
        def H(i):
            return (h&psi[i]).bit_count()%2
        # Möbius inversion for the vector-valued polynomial z H(Pz).
        coeff=[z*H(P(z)) for z in range(1<<n)]
        for i in range(n):
            for z in range(1<<n):
                if z>>i&1:
                    coeff[z]^=coeff[z^(1<<i)]
        assert all(not c or z.bit_count()<=r for z,c in enumerate(coeff))
        def image(row):
            ans=0
            while row:
                bit=row&(-row)
                ans^=coeff[M[bit.bit_length()-1]]
                row^=bit
            return ans
        assert all(image(row)==0 for row in prior)
        g=groups[a,b]
        assert all(image(v)==x^(H(b)*y) for x,y,v in g)
        actual={image(v) for x,y,v in g}
        new=prior+[v for x,y,v in g]
        increment=rank(new)-rank(prior)
        assert len(actual)>=8 and increment>=rank(actual)>=3
        found.append((a,b,H(b),len(actual),increment))
        prior=new
        old_points+=[a,b]
    assert set(x[2] for x in found)=={0,1} and len(found)*2>=dim(m,r-1)
    print('n=12 split, through/exact cubic ranks',rank(ordered),rank(v&gh for v in ordered))
    print('successive projected classes (a,b,h(b),image count,rank increment)',found)

def complement_identity():
    for r,want in [(2,0),(3,132),(4,0)]:
        n=2*r-1
        full=(1<<n)-1
        mon=[s for s in range(1<<n) if s.bit_count()==r]
        failures=0
        for x in range(1<<n):
            for d in range(1<<n):
                y=x^d
                got=sum(((x&s==s)^(y&s==s)) for s in mon if d|(s)==full)%2
                failures+=got!=(d==full)
        assert failures==want
        print('complement identity, r',r,'failed pairs',failures,'of',1<<(2*n))

def finite_coefficients():
    n=4096
    K=((1<<n)-1)//n
    m=(K.bit_length()-1)//10
    # eta >= 1-5*K^(-1/5) >= 99/100. L=2^m.
    assert K>=500**5 and 2**(10*m)<=K
    R=Q(99,200)*dim(m,2)*m-(dim(n,2)-1)
    assert R>8_000_000
    print('n=4096 m',m,'cubic homogeneous certified rank lower floor',int(R))
    m=(K.bit_length()-1)-3*(n.bit_length()-1)
    assert K>=2500*(1<<m)  # gamma >= 99/100
    for r in [2,4]:
        R=(Q(99,100)*dim(m,2*r-1)-dim(m,2*r-2))/comb(m,r-1)-(dim(n,r-1)-1)
        assert 0<R<comb(n,r)
        print('n=4096 m',m,'exact degree',r,'alternative rank lower floor',int(R))

counterexample()
projected_collisions()
degree_three()
complement_identity()
finite_coefficients()
print('CPU seconds after imports',process_time()-start)
