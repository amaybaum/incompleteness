"""Independent controls on the supplied WP-2 consolidated decision.
No network, third-party packages, input files or author scripts.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial, comb, log2
from time import process_time

start = process_time()
def exp_under(x, k):
    assert x >= 0
    return sum(x**j/factorial(j) for j in range(k+1))
def log_interval(b, k=10):
    # ln b = 2 atanh((b-1)/(b+1)); geometric tail after k terms
    r = F(b-1,b+1)
    assert 0 < r < 1
    lo = sum(2*r**(2*j+1)/(2*j+1) for j in range(k))
    return lo, lo+2*r**(2*k+1)/((2*k+1)*(1-r*r))
l2,u2 = log_interval(2)
l3,u3 = log_interval(3)
u6 = u2 + u3
print("Exponents and inequalities use fractions. Printed decimals are illustrative.")
print("ln 2 bounds",float(l2),float(u2),"ln 3 bounds",float(l3),float(u3))
# n=20. The pole c(L) is increasing; c(.96) gives exp(c)<=5.
assert 695**2*F(2,2**20-1) < F(24,25)**2
assert 695 < 1004*l2
a=F(49,50)*695
bits=(a-u6)/u2
finite=(a-a*a/2**21-u6)/u2
assert bits>979 and finite>979
# log2(3+zeta*d^2)<1.6 and h2(.01)<.081
assert (3+F(1,2**964))**5 < 2**8
assert (100**100)**10 < 2**81 * (99**99)**10
note=F(8,5)+F(2048,100)+F(81,1000)
assert bits-note>956
print("20 carrier bits > %.8f, finite-width route > %.8f, note < %.6f after discrepancy, conditional remainder > %.8f"%(bits,finite,note,bits-note))
# n=12. exp(2 c(.8)) = 5 / exp(.8).
assert 36**2*F(2,4095) < F(4,5)**2
assert 5 < 4*exp_under(F(4,5),1) and 36 < 52*l2
v=(32*u2+u3)/36
vc=(1+v)/2
assert v<F(647,1000) and vc<F(824,1000) and vc+F(2,100)<F(85,100)
# sqrt(2/d) < .023
assert F(2,4096) < F(23,1000)**2
vn=(1+F(23,1000)+F(4096,2**52))/2
assert vn < F(512,1000)
assert F(2250,2500)-F(85,100) == F(95,100)-F(2250,2500) == F(1,20)
tail=1/exp_under(2*2500*F(1,20)**2,35)
assert tail<F(373,10**8)
print("12 carrier score < %.8f, win < %.8f, note win < %.8f, two individual tails each < %.9g"%(v,vc,vn,tail))
# Other finite claims
q1=F(69,70)**321
q2=F(23,24)**109
assert q1<F(1,100) and q2<F(1,100)
assert 2*25000*(F(19500,25000)-F(76,100))**2==20
assert 771-128+1-3*128==260
assert 7*128 < (260-64)*5 <= 8*128
hazard=F(comb(771,8),10**40)
assert hazard < F(299,10**24)
print("no failure upper bounds",float(q1),float(q2),"eight-flip tail upper bound",float(hazard))
# Exhaustive exact parity experiment, d=4.
d=4
labels=list(product(range(2),repeat=d))
shifts=range(1,d)
edges={s:[(i,j) for i,j in combinations(range(d),2) if i^j==s] for s in shifts}
def parity(x,e):
    return x[e[0]]^x[e[1]]
sizes=Counter()
for choices in product(*(edges[s] for s in shifts)):
    for answers in product(range(2),repeat=3):
        fit=[x for x in labels if tuple(parity(x,e) for e in choices)==answers]
        sizes[len(fit)]+=1
assert max(sizes)==4
print("exact deterministic decoder profiles by number of compatible inputs",dict(sorted(sizes.items())))
# Coupling: public random offset r, two relative bits (carrier cut).
# Shared r lets the fixed early basis-1 measurement use the same pair as the corresponding decoder.
# Verify the marginals and chain law by counting all tuples.
def entropy(values):
    c=Counter(values)
    return sum(f*log2(F(sum(c.values()),f)) for f in c.values())/sum(c.values())
records=[]
for x,s in product(labels,shifts):
    pairs=Counter()
    for r in range(d):
        y=[x[r]^x[r^i] for i in range(3)]
        i,j={1:(0,1),2:(0,2),3:(1,2)}[s]
        e=tuple(sorted([i^r,j^r]))
        assert e in edges[s] and y[i]^y[j]==parity(x,e)
        pairs[e]+=1
        t=(r,y[1],y[2])
        n=(tuple(sorted([r,r^1])),y[1])
        z=(e,y[i]^y[j])
        # Violation of independence of s from (x,t) while each marginal passes
        bad=(r,x[r]^x[r^s])
        records.append((x,s,t,n,z,bad))
    assert pairs==Counter({e:2 for e in edges[s]})
def H(*idx):
    return entropy([tuple(row[i] for i in sorted(set(idx))) for row in records])
def I(a,b,*cond):
    return H(a,*cond)+H(b,*cond)-H(a,b,*cond)-H(*cond)
x,s,t,n,z,bad=range(6)
values=[I(x,t),I(x,n),I(x,z,s),I(x,t,n),I(x,bad),I(s,bad),I(s,x),I(s,bad,x)]
assert all(abs(a-b)<1e-10 for a,b in zip(values[:4],[2,1,1,1]))
assert values[4]<1 and abs(values[5])<1e-10 and abs(values[6])<1e-10 and values[7]>0
print("bits for T, N, Z|S, T|N respectively",*(round(w,8) for w in values[:4]))
print("unclean shift control I(X;bad), I(S;bad), I(S;X), I(S;bad|X)",*(round(w,8) for w in values[4:]))
# Finite support/timing control. True common branch outcome independent of preparation.
# At each action use lower rational masses, drop a tiny positive branch,
# and redistribute missing mass to one certified member.
for p in (F(1,3),F(0),F(1),F(1,2**40)):
    row=(p,1-p,F(0))
    under=[F(int(1000*f),1000) for f in row]
    assert 0<=1-sum(under)<F(1,100)
    under[next(i for i,b in enumerate(under) if b>0)]+=1-sum(under)
    assert sum(under)==1 and all(b==0 or a>0 for a,b in zip(row,under))
    assert sum(abs(a-b) for a,b in zip(row,under))/2 < F(1,100)
assert sum(F(1,i*(i+1)) for i in range(1,101))==F(100,101)
print("support-preserving rounding at 4 rows and a 100-step telescoping sum passed")
print("process CPU seconds %.6f"%(process_time()-start))
