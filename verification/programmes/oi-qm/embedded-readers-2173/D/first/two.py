"""Check exact protocols and discrete incidence premises on two 7-bit cuts."""
from collections import Counter
from itertools import product

def low_parity(x):
    return (x&15).bit_count()%2

A=[i for i in range(16) if low_parity(i)==0]
B=[1,3,8,10,5,6,12,15]
H=A+[16*i for i in B]
X=range(256)
def pi(x,v):
    return min(x,x^v)
def proj(p,x):
    return sum(((k&x).bit_count()%2)<<j for j,k in enumerate(p))

# Conditional probability numerators for an output after erasure.
for v in (3,144):
    sx=sorted({pi(x,v) for x in X})
    assert len(sx)==128
    mx=Counter(pi(e,v) for e in H)
    assert max(mx.values())==2
    for y in sx:
        peak={x for x in X if mx[pi(y^x,v)]==2}
        if v==3:
            assert peak=={y^a for a in A}
        else:
            assert peak=={y^(16*b) for b in B}
        for r in range(16):
            for c in (0,1):
                row=[(16*r)|i for i in range(16) if i.bit_count()%2==c]
                all_possible=all(mx[pi(x^y,v)] for x in row)
                assert all_possible==((pi(16*r,v)>>4)==(y>>4) and c==low_parity(y))
    print('loss, outcomes, number of maximizers per output',v,len(sx),len(peak))

# First response. Split H into two equal parts. Send a point in a fixed fibre after
# a common draw of the part and the syndrome s, independent of the input.
for group,p in [(61590,[60,164,40]),(65535^61590,[164,223,40])]:
    assert proj(p,3)==0
    b={proj(p,e):e for j,e in enumerate(H) if (group>>j)&1}
    assert len(b)==8
    for s in range(8):
        allowed={pi(x,3) for x in X if proj(p,x)==s}
        assert len(allowed)==16
        for x in X:
            assert pi(x^b[proj(p,x)^s],3) in allowed
print('v=3, 2 parts x 8 syndromes x 256 inputs')

# Second response. Per parity use eight symbols (one per high row mod 9)
# in the quotient.
# Fill 2 columns twice with differences 1 and 4 singly. Prioritize vertical hits.
# This code trial checks what overlaps the projection creates.
def peakrows(r):
    return {pi(r^b,9) for b in B}
V={pi(b,9) for b in B}
assert len(V)==4 and not V.intersection({v^1 for v in V})
print('vertical quotient', sorted(V))
print('clique test',sorted({pi(t,9) for t in [0,3,5,6]}))
assert all(i==j or (i^j) in B for i,j in product([0,3,5,6],repeat=2))
assert all((b^9) in B for b in B)
book=[0,0,1,1,2,3,4,5]
freq=Counter()
for low,r in product(range(8),range(8)):
    possible=[j for j,k in enumerate(book) if k==low and j in peakrows(r)]
    assert len(possible)<=1
    send=possible[0] if possible else r
    freq[(low^book[send],r^send)]+=1
assert freq[0,0]==4
assert all(freq[0,d]==8 for d in V)
assert sum(freq[d,0] for d in range(1,8))==28
print('v=144, per parity histogram before horizontal symmetrization',sorted(freq.items()))
print('size-16 separate menu certificates checked')
