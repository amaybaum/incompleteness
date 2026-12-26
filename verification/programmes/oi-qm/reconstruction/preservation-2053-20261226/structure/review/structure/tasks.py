"""Finite counter-controls on arbitrary recoupling and binary distributed tasks."""
from itertools import product,combinations
from collections import Counter
B=(0,1)
def parity(H,n,a,b):
    return tuple(H[a[i]*n+b[j]] for i,j in product(B,B))
def rectangle(H,n,m,tests):
    return all(tests(parity(H,m,a,b)) for a in combinations(range(n),2) for b in combinations(range(m),2))
def nested(H,n,m):
    ok=[{j for j in range(m) if H[i*m+j]} for i in range(n)]
    return all(a.issubset(b) or b.issubset(a) for a,b in combinations(ok,2))
def alt(z): return z in ((1,0,0,1),(0,1,1,0))
def gap(z): return z[0]+z[3]-z[1]-z[2]
def agree(z): return sum(int(x==y) for x,y in zip(z,(1,0,0,1)))

for n,m in [(2,2),(2,3),(3,3)]:
    distrib=Counter()
    for H in product(B,repeat=n*m):
        small=nested(H,n,m)
        assert small==rectangle(H,n,m,lambda z:not alt(z))
        feasible=[parity(H,m,a,b) for a in product(range(n),repeat=2) for b in product(range(m),repeat=2)]
        best=max(map(agree,feasible))
        assert (best<4)==small
        for z in feasible:
            assert abs(gap(z))<=1+alt(z)
            assert agree(z)==2+gap(z)
            if small: assert agree(z)<=3
        distrib[small,best]+=1
    print("Binary tasks rows,cols",n,m,"nested,best count out of 4",dict(distrib))
N=[(0,1,1,1),(1,0,0,1),(0,1,1,0)]
for z,w in combinations(N,2):
    print("same weight true/false orientations",z,w,"q*2",alt(z)+alt(w),"contrast*4",gap(z)+gap(w))
H=(1,0,0,1)
assert alt(H) and parity(H,2,B,(0,0))==(1,1,0,0)
print("Bare alternation in H does not yield an attainable one if second leg is forced constant")
# Universal recoupling obstruction for vector/categorical deterministic H.
def fixed(z): return sorted([z[0],z[3]])==sorted([z[1],z[2]])
for n,m,k in [(2,2,3),(2,3,3),(3,3,2)]:
    c=Counter()
    for H in product(range(k),repeat=n*m):
        one_side=all(len(set(H[i*m:i*m+m]))==1 for i in range(n))
        other_side=all(len(set(H[j::m]))==1 for j in range(m))
        cond=rectangle(H,n,m,fixed)
        assert cond==(one_side or other_side)
        c[cond]+=1
    print("Categorical tasks",n,m,k,"all exchanges invariant",dict(c))
    assert c[True]==k**m+k**n-k
for paired in [[(0,0),(1,1)],[(0,1),(1,0)]]:
    print("Two separate readings as local menu, fixed companion:",paired,"read laws",*[sorted(t) for t in zip(*paired)],"xor",[x^y for x,y in paired])
for noise in [[(0,0)],list(product(B,B)),[(0,0)]*3+[(0,1),(1,0)]+[(1,1)]*3]:
    rates=[]
    for i,j in product(B,B):
        counts=Counter((i^a,j^b) for a,b in noise)
        rates.append(counts[1,1])
        print("Noise population",len(noise),"record",i,j,"outputs",dict(counts))
    print("both active numerators",rates,"gap",gap(rates),"/",2*len(noise))
# P1 control using small equal weight primitive histories, both parities up to relabelling.
# Three primitive histories of each type, arbitrary local successful-edge sets.
def paired_edges(mask):
    pairs=[(i,j) for i,j in product(range(3),repeat=2) if mask>>(3*i+j)&1]
    return (len(pairs),len({i for i,j in pairs}),len({j for i,j in pairs}))
sizes=Counter(map(paired_edges,range(1,2**9)))
total=tight=weaker=0
for (p,i,j),u in sizes.items():
    for (q,k,l),v in sizes.items():
        crossed=i*l+j*k
        assert crossed**2>=4*p*q
        tight+=(crossed**2==4*p*q)*u*v
        weaker+=(crossed<p+q)*u*v
        total+=u*v
print("Failed local pairing check, finite supports of size 3 per branch",total,"at 2sqrt(pq)",tight,"below p+q",weaker)
