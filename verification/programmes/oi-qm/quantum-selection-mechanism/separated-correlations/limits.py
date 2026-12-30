"""Independent writer checks on boundary tests suggested at review.
No random trials. Midpoint counts are solved by integer squares.
"""
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError('Use assertions')

# For |t|=sqrt(z) there are eight positive bin thresholds 1/16,...,15/16.
# Each newly crossed positive threshold changes the mean by -1/8.
def response(z, sign=1):
    assert 0 <= z <= 1 and sign in (1,-1)
    assert all(i*i != 256*z for i in range(1,16,2))
    return -sign * F(sum(i*i < 256*z for i in range(1,16,2)), 8)

# Original segments a0,a1 against b0,b1, with w perpendicular to b0,b1.
a0=(response(1),response(F(9,16)),response(0))
a1=(response(F(9,16)),response(F(9,64)),response(F(5,14)))
assert a0[:2]+a1[:2]==(-1,F(-3,4),F(-3,4),F(-3,8))
for j in range(2):
    same = abs(a0[j]-a1[j])/2
    swapped = abs(a0[j]+a1[j])/2
    assert same==(F(1,8), F(3,16))[j]
    assert swapped==(F(7,8), F(9,16))[j]
print('Switch probabilities with fixed sector 1/8, 3/16 and flipped sector 7/8, 9/16')

# Three old triangle projections in turn. A cyclic shift or reversal is harmless.
for (z1,z2) in ((1,F(1,4)), (F(9,16), F(9,64))):
    assert response(z1)+2*response(z2,-1)==0
assert response(0)+response(F(3,4))+response(F(3,4),-1)==0
# The two added binary contours have h = A*(b0 + parity*w)/sqrt(2).
def means(parity):
    return response(F(1,2)),response(F(9,32)),response(F(1,2),parity)
assert sum(means(1)[i] for i in (0,2))+means(-1)[0]-means(-1)[2]==-3
for parity, meter in product((-1,1),range(3)):
    # The mean at opposite h changes sign. At a given parity and message
    # the two opposite h are equiprobable, as checked for each (message,bit).
    for msg,bit in product((-1,1),repeat=2):
        mass=0
        for u,A in product((-1,1),repeat=2):
            if u*A==msg:
                mass+=(1+bit*A*means(parity)[meter])/8
        assert mass==F(1,4)
for u,v,meter in product((-1,1),(-1,1),(0,2)):
    target=u if meter==0 else v
    assert (1-target*u*means(u*v)[meter])/2==F(7,8)
assert (response(F(3,4))+2*response(F(3,16),-1))/3==F(-1,24)
print('Extended menu score 3, opaque delay retrieval 7/8, new triangle mean -1/24')

# Noncausal control given independent uniform choices. In the joint past
# Alice's fair sign and first-date loss determine both first-date outputs.
loss=(F(0),F(1,8),F(1,8),F(11,16))
gap=0
for i,x in product(range(4),range(2)):
    conditional = F(1-x,4) if i==1 else loss[i]
    # TV for the pair conditional on these settings equals Bernoulli TV.
    gap+=abs(conditional-loss[i])/8
assert gap==F(1,32)
print('Causal control, independent tapes with joint history defect',gap)
