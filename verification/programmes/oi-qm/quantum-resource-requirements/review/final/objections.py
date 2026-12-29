"""Checks on scope counterexamples and the supported reading of WP-2."""
from fractions import Fraction as F
from itertools import product
from math import comb, log, sqrt
from time import process_time
start=process_time()
# Choice bias with full support. Send exactly one fair relative bit at shift 1.
# On other shifts answer the correct shape with a random sign.
m=255
prob=[F(99,100)]+[F(1,100*(m-1))]*(m-1)
assert sum(prob)==1
v=prob[0]
u=float(v)*sqrt(2*m)
print("Menu with full support, nonuniform: v",float(v),"T cost 1 bit, wrongly applied bound in bits",(u-log(1+u))/(2*log(2)))
# Exact comparison, u > 22 and ln(1+u) < ln(24) < 4 (e>5/2).
assert v*v*2*m>22**2 and v*v*2*m<23**2 and F(5,2)**4>24
assert F(22-4,2)>1 # nats lower bound greater than ln 2
# Nearby fixed spanning states fail to identify an identity return
# at fixed tolerance. Projectors onto (1,0), (0,1), and (1,1/L) normalized.
# Represent Hermitian real 2x2 matrix as (p00,p11,p01). Determinant in
# this basis equals difference of third state from its decohered image in TV.
for L in (4,1000,10**7):
    p,q,b=F(L**2,L**2+1),F(1,L**2+1),F(L,L**2+1)
    assert p+q==1 and p*q==b*b
    assert 0<b<F(1,L)
    print("spanning test off-diagonal, trace distance after dephasing",b,"X+ omitted probe",F(1,2))
# Exact quadratics, low fixed degrees, all shifts. Local nonuniform degree cut.
n=4
subsets=[(i,j) for i in range(n) for j in range(i+1,n)]
count=0
for coeff in product((0,1),repeat=len(subsets)):
    sign=[(-1)**sum(b*((z>>i)&1)*((z>>j)&1) for b,(i,j) in zip(coeff,subsets)) for z in range(1<<n)]
    for s in range(1,1<<n):
        for i in range(1<<n):
            j=i^s
            value=0
            for b,(u,w) in zip(coeff,subsets):
                value^=b & (((i>>u)&(i>>w))^((j>>u)&(j>>w)))
            assert (-1)**value==sign[i]*sign[j]
            count+=1
print("coefficient relay, exact count of ordered quadratic input/shift/offset triples at n=4",count)
# Fixed hidden-pad order. Each component without the other conveys zero information,
# yet pair gives the whole preparation. Every pad uniform conditional on a label.
for x in range(16):
    assert sorted(x^r for r in range(16))==list(range(16))
    assert all(((x^r)^r)==x for r in range(16))
print("4-bit pad and masked word pass marginal checks, reveal 4 bits jointly.")
print("process CPU seconds %.6f"%(process_time()-start))
