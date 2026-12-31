"""Small exact controls for BEAMS.md. CPython 3.12, standard library."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import comb, prod
import json

SIGNS = tuple(product((-1, 1), repeat=3))


def positions(R):
    for t in (-1, 0):
        for x in product(range(-R, R+1), repeat=3):
            if sum(map(abs, x)) <= R:
                yield x, t


def basis(rows):
    piv = {}
    for x in rows:
        while x:
            b = x.bit_length()
            if b not in piv:
                piv[b] = x
                break
            x ^= piv[b]
    return tuple(piv.values())


def mask(R, x, t):
    N = 2*R+2
    return sum(1 << (N*j+R+1+t+sum(i*k for i,k in zip(x,s)))
               for j,s in enumerate(SIGNS))


def pure(R):
    V = basis(mask(R,x,t) for x,t in positions(R))
    N = 2*R+2
    for j in range(8):
        # A pure row is in the kernel of deletion of that block.
        remove = ((1 << N)-1) << (j*N)
        dim = len(V)-len(basis(m & ~remove for m in V))
        assert dim == max(0,N-6)
        W = [85 << (j*N+s) for s in range(N-6)]
        assert len(basis(list(V)+W)) == len(V) and len(basis(W)) == dim
    return [R,len(V),dim]


def parity_target(R, pnum, den):
    """Calculate all syndrome masses with a sum over classes of counts.
    Sum matching bit probabilities over derivative classes.
    Only the parity class of zero matters. On each residue modulo 8,
    the candidate differs by either no flip or a uniform flip.
    """
    I = range(-R-1,R+1)
    sizes = [sum(x%8==j for x in I) for j in (0,2,4,6)]
    probs = [[pnum**i * (den-pnum)**(s-i) for i in range(s+1)] for s in sizes]
    def prob(ns):
        return prod(row[n] for row,n in zip(probs,ns))
    error = 0
    flips = [f for f in product((0,1),repeat=4) if sum(f)%2==0]
    for ns in product(*(range(s+1) for s in sizes)):
        same,opposite = 0,0
        for f in flips:
            a = prob(tuple((s-n if bit else n) for s,n,bit in zip(sizes,ns,f)))
            if f[0]:
                opposite += a
            else:
                same += a
        # Sum over representatives, then divide by group order.
        # For short windows each orbit point occurs with its stabilizer.
        error += prod(comb(s,n) for s,n in zip(sizes,ns)) * min(same,opposite)
    e = Fraction(error, 8*den**sum(sizes))
    if R <= 8:
        masses = defaultdict(lambda:[0,0])
        for x in range(1 << len(I)):
            syndrome = (x^(x>>2)^(x>>4)^(x>>6)) & ((1<<max(0,len(I)-6))-1)
            masses[syndrome][(x>>(R+1))&1] += (
                pnum**x.bit_count() * (den-pnum)**(len(I)-x.bit_count()))
        assert e == Fraction(sum(min(v) for v in masses.values()),den**len(I))
    return e


def table():
    result=[]
    for r in [0,1,2,3,4,5,6,7,8,12,20,36,60]:
        e = parity_target(r,1,4)
        assert parity_target(r,1,2)==Fraction(1,2)
        optimal=(1+(1-2*e)**8)/2
        result.append([r, str(e), format(float(optimal),'.10f')])
    return result


if __name__=="__main__":
    print(json.dumps({"patch_ranks":[pure(i) for i in range(9)],
                      "p_quarter_R_row_error_and_parity_success":table()}, indent=1))
