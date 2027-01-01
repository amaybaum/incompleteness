"""Exact Gaussian integer numerator checks. Run python3 -I -B controls.py."""
from itertools import product
from fractions import Fraction
import json

# A pair (a,b) stands for a + i*b, with integer coordinates.
Z, U, N, I, M, T = (0,0), (1,0), (-1,0), (0,1), (0,-1), (2,0)

def mul(p,q):
    a,b = p
    c,d = q
    return a*c-b*d, a*d+b*c

def total(it):
    a = b = 0
    for c,d in it:
        a += c
        b += d
    return a,b

def matrix(n,m,f):
    return tuple(tuple(f(a,b) for b in range(m)) for a in range(n))

def kron(A,B):
    n = len(B)
    d = len(A)*n
    return matrix(d,d,lambda i,j: mul(A[i//n][j//n], B[i%n][j%n]))

def pairing(A,B):
    return total(mul(A[i][j],B[j][i]) for i,j in product(range(len(A)), repeat=2))

def prob(z,s):
    assert z[1] == 0 and 0 <= z[0] <= s
    return Fraction(z[0],s)

def plus(A,B):
    return matrix(len(A),len(A),lambda i,j: total((A[i][j],B[i][j])))

def scale(A,c):
    return matrix(len(A),len(A),lambda i,j: mul(A[i][j],(c,0)))

def cut(A,F):
    return matrix(4,4,lambda i,j: total(mul(F[a][b],A[2*i+b][2*j+a])
                    for a,b in product(range(2),repeat=2)))

def pointer(X,k):
    return matrix(8,8,lambda i,j: X[i//2][j//2] if i%2 == k and j%2 == k else Z)

def pure(indices):
    # scaled by 2, equal positive amplitudes on one or two entries
    assert len(indices) in (1,2)
    return matrix(8,8,lambda i,j: (2//len(indices),0) if i in indices and j in indices else Z)

# All elementary effects and preparations below are doubled.
axes = (
    (((T,Z),(Z,Z)), ((Z,Z),(Z,T))),
    (((U,U),(U,U)), ((U,N),(N,U))),
    (((U,M),(I,U)), ((U,I),(M,U))),
)
all_effects = [e for axis in axes for e in axis]
frame = [all_effects[i] for i in (0,1,2,4)]
id2 = ((U,Z),(Z,U))
id4 = kron(id2,id2)
zero4 = scale(id4,0)
first = pure((0,))
third = pure((1,))
phi = pure((0,3))   # fixed S, R and B correlated
psi = pure((1,2))
preps = (first,third,phi,psi)

def check_all(A):
    for basis in axes:
        F,G = basis
        assert plus(cut(A,F),cut(A,G)) == scale(cut(A,id2),2)
        for s_axis,r_axis in product(axes,repeat=2):
            mass = Fraction()
            for f,s,r in product(basis,s_axis,r_axis):
                e = kron(s,r)
                w = prob(pairing(A,kron(e,f)),16)
                assert w == prob(pairing(cut(A,f),e),16)
                mass += w
            assert mass == 1

for A in preps:
    check_all(A)

def description(A,w=Fraction(1)):
    return (w,"ready",0,tuple(w * prob(pairing(A,kron(kron(s,r),f)),16)
                         for s,r,f in product(frame,repeat=3)))

def sealed(latch):
    assert latch in (0,1)
    return latch, first

h0,h1 = sealed(0),sealed(1)
assert h0[0] != h1[0] and description(h0[1]) == description(h1[1])
assert description(first) != description(third)
assert description(first,Fraction(1,2)) != description(first)

z0,z1 = axes[0]
yp,ym = axes[2]
assert cut(first,z1) == zero4
mass_right = prob(pairing(cut(third,z1),id4),4)
mass_wrong = prob(pairing(third,kron(z1,id4)),4)
assert (mass_right,mass_wrong) == (1,0)
true_y = prob(pairing(cut(phi,yp),kron(id2,yp)),8)
bad_y = prob(pairing(cut(phi,ym),kron(id2,yp)),8)  # transpose of Y+
assert (true_y,bad_y) == (0,Fraction(1,2))

# Omitting correlations with R while keeping SB, or keeping R alone, fails.
def no_R(A):
    return [pairing(A,kron(kron(s,id2),f)) for s,f in product(frame,repeat=2)]
assert no_R(phi) == no_R(psi) and cut(phi,id2) == cut(psi,id2)
both = [prob(pairing(cut(A,z0),kron(id2,z0)),8) for A in (phi,psi)]
assert both == [Fraction(1,2),0]

# Lüders and measured-bit flip have the same remote branch on all inputs.
for A,f in product(preps,all_effects):
    c = cut(A,f)
    assert cut(pointer(c,0),id2) == c == cut(pointer(c,1),id2)
repeat = [prob(pairing(pointer(cut(third,z1),k),kron(id4,z1)),8) for k in (1,0)]
assert repeat == [1,0]

# Logical |+><+| encoded by (e0, (e1-e2)/sqrt(2)). To avoid radicals,
# check equality on each unnormalized code vector, preserved norms implicit.
v0 = (1,0,0)
v1 = (0,1,-1)
def swap(v):
    return v[0],v[2],v[1]
assert swap(v0) == v0 and swap(v1) == tuple(-x for x in v1)
logical_plus = axes[1][0]
sigma = (U,N)
logical_after = matrix(2,2,lambda i,j: mul(mul(sigma[i],logical_plus[i][j]),sigma[j]))
assert logical_after[0][1] == N

print(json.dumps(dict(
    exact=True, distinct_inputs=len(preps), binary_joint_weights=len(preps)*27*8,
    candidate_weights_per_input=4**3, hidden_latch_same=True, third_differs=True,
    direct_vs_filtered_success=["1","1/2"], zero_branch_matrix=True,
    right_vs_left=list(map(str,(mass_right,mass_wrong))),
    y_joint_correct_vs_transposed=list(map(str,(true_y,bad_y))),
    z_joint_positive_vs_anticorrelated=list(map(str,both)),
    repeat_luders_vs_flipped=list(map(str,repeat)), logical_plus_off_diagonal_after="-1/2"
), sort_keys=True, indent=2))
