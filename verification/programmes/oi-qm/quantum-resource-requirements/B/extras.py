#!/usr/bin/env python3
"""Additional exact finite checks after PREDICT.md addendum."""
from fractions import Fraction as F
from itertools import product
from collections import Counter


def blank():
    # The difference on span {00,11} has diagonal 0,u and
    # off-diagonal sqrt(u(1-u)). The other nonzero entry is -u.
    # Choose rational Schmidt amplitudes by the rational unit circle.
    for n in range(1,21):
        a,b = F(n*n-1,n*n+1), F(2*n,n*n+1)
        u = b*b
        assert a*a + u == 1
        block = [[a*a-(1-u),a*b],[a*b,u]]
        trace = block[0][0]+block[1][1]
        det = block[0][0]*block[1][1]-block[0][1]*block[1][0]
        assert det <= 0 and trace-u == 0
        assert trace**2 - 4*det == 4*u - 3*u*u
    print("Blank Schmidt example, 20 discriminants OK")


def record():
    c,z = F(12,13), F(5,13)
    for d in [2,3,5,16,30]:
        env = [(c,z),(c,-z)]+[(F(1),F(0))]*(d-2)
        gram = [[x*u+y*v for x,y in env] for u,v in env]
        assert all(gram[j][j] == 1 for j in range(d))
        root = 1-F(2,13*d)
        assert sum(map(sum,gram))/(d*d) == root*root
        s = d*(1-root)
        assert gram[0][1] == 1-2*s+s*s/2
        # Squared pure-state trace distance and direct off-diagonal
        # magnitude in the difference of the two rank-one projectors.
        assert 1-gram[0][1]**2 == (2*c*z)**2
        assert 2*c*z == F(120,169)
        print("Record d", d, "root",root,"distance",2*c*z)


def feedback():
    for d, n in [(2,2),(3,3),(4,3)]:
        words = list(product(range(d), repeat=n))
        def distance(policy):
            actual = Counter((w, int(policy(w)==w)) for w in words)
            ideal = Counter((w,0) for w in words)
            return F(sum(abs(actual[x]-ideal[x]) for x in set(ideal)|set(actual)),
                     2*len(words))
        assert max(distance(lambda w: b) for b in words) == F(1,d**n)
        assert distance(lambda w: w) == 1
        print("Feedback d",d,"n",n,"fixed",F(1,d**n),"adaptive",1)
    for n in range(2,9):
        bins = [set(),set()]
        for x in product([0,1],repeat=n):
            bins[sum(x)%2].add(x)
        assert not bins[0] & bins[1]
        for j in range(n):
            assert (Counter(w[:j]+w[j+1:] for w in bins[0]) ==
                    Counter(w[:j]+w[j+1:] for w in bins[1]))
    print("Even/odd parity proper marginals, lengths 2 to 8 OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    blank()
    record()
    feedback()
