"""Independent arithmetic challenges to the three-score price and its interpretation."""
from collections import Counter
from itertools import product
from math import log2, prod, sqrt


def entropy(masses):
    n = sum(masses)
    return log2(n) - sum(x*log2(x) for x in masses if x)/n


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for x in range(n+1):
        for rest in compositions(n-x, k-1):
            yield (x,) + rest


def mixture_test():
    # An atom is a triple of hits. T is determined by its weight mod two.
    # Aggregate arbitrary mixtures of both T classes with a common denominator.
    n = 10
    seen = both = tight = 0
    for masses in compositions(n, 8):
        bins = [[masses[i] for i in range(8) if i.bit_count() % 2 == j] for j in range(2)]
        cond = sum(sum(row)*entropy(row) for row in bins if sum(row))/n
        bias = [max(0, sum(w if i & (1 << j) else -w for i, w in enumerate(masses)))
                for j in range(3)]
        u, v, t = sorted(bias, reverse=True)
        h = max(n*t, u*v)
        fit = [n*n + x*n*u + y*n*v + x*y*h for x, y in product((-1, 1), repeat=2)]
        assert min(fit) >= 0
        p = (1 + sqrt(3*sum(b*b for b in bias))/n)/4
        assert cond <= entropy(fit)+1e-12
        assert entropy(fit) <= entropy([p]+[(1-p)/3]*3)+1e-12
        seen += 1
        both += int(all(map(sum,bins)))
        tight += abs(entropy(fit) - cond) < 1e-12
    print("denominator 10 triples / both T values / tight", seen, both, tight)


def finite_test():
    # Exhaust all launches of a small reversible script. Selection, guesses,
    # and disagreement depend on the post-step digit and later inputs.
    n = 3
    state = range(8)
    weights = [(i-3)**2 for i in state]
    for numerators, d in [((7, 5, 8), 3), ((6, 7, 2), 2)]:
        z = prod(numerators)+sum(numerators)*d*d
        upper = ((4*z)**n)*sum(weights)
        for variable in (False, True):
            value = 0
            images = set()
            for launch in product(state, *([range(4)]*n)):
                f, *word = launch
                errors = []
                payment = 1
                for i, x in enumerate(word):
                    f = (3*f + x + 1 + i) % 8
                    suffix = sum((j+1)*y for j, y in enumerate(word[i+1:]))
                    a = (f+3*suffix+i) % 4
                    e = a ^ x
                    errors.append(e)
                    mismatch = int(variable and ((f+suffix+i) % 2))
                    if (f+2*suffix+i) % 3 == 0:
                        payment *= z
                    else:
                        misses = (e >> 1, e & 1, (e.bit_count()+mismatch) % 2)
                        payment *= 4*prod(d if b else k for b, k in zip(misses, numerators))
                images.add((f, *errors))
                value += payment * weights[f]
            assert len(images) == 8*4**n
            assert value <= upper
            assert (value < upper) == (variable and d < min(numerators))
            print("finite odds", numerators, d, "variable", variable, "paid / cap", value, upper)


def singleton_test():
    # One reversible step, two octal digits. Four equiprobable inputs.
    # 00 keeps stock. Other inputs shift the support through a distinct tag.
    start = [3**(6-j)*2**j for j in range(7)]+[0]*57
    n = sum(start)
    final = [0]*64
    table = []
    for x in range(4):
        perm = list(range(64))
        if x:
            perm[0], perm[1:7], perm[6+x] = 6+x, list(range(6)), 6
        assert sorted(perm) == list(range(64))
        row = [0, 0, 0]
        for s, mass in enumerate(start):
            f = perm[s]
            final[f] += mass
            for j, tag in enumerate((8,9,7)):
                row[j] += mass*(f == tag)
        table.append(row)
    assert table == [[0,0,0],[0,0,729],[729,0,0],[0,729,0]]
    assert 3*729 > n == 2059
    # L = H(final)-H(start) < 4/7 < j(1), exact integer comparisons.
    def pows(z):
        return prod(a**a for a in z if a)
    assert pows(final)**7 > 2**(40*n)*pows(start)**28
    # (1+sqrt(3))/4 > 51/75, and j increases with its largest mass.
    assert 3*75**2 > (4*51-75)**2
    assert 75**(7*75) < 2**(10*75)*pows([51,8,8,8])**7
    print("singleton numerators /", n, table)
    print("initial deficit %.9f, consumed %.9f, sum of true positives %.9f" %
          (6-entropy(start), entropy(final)-entropy(start), 3*729/n))
    # The same three mean scores separately have a qubit fit.
    bob = 729/(2*n)
    print("bias length %.9f" % (sqrt(3)*bob))


def joint_test():
    # Rounded positive contacts and one negative contact on each side.
    # Give unforced positive contact parities weights (5,1,1,1).
    total = Counter()
    for x, y in product(range(2), repeat=2):
        rows = Counter()
        for a, b, c, d in product(range(8), repeat=4):
            k = 5 if a % 2 == b % 2 == 0 else 1
            out = ((a+1-x)%8, (b+1-y)%8, (c-1+x)%8, (d-1+y)%8)
            rows[out] += k
            q = 1-(out[0] & 1), 1-(out[1] & 1)
            assert (x ^ q[0], y ^ q[1]) == (a & 1, b & 1)
        assert len(rows) == 4096
        total.update(rows)
    assert set(total.values()) == {8}
    cost = 2-entropy([5,1,1,1])
    assert cost < 4/7
    print("joint example price %.9f, loaded success %d/8, common-flip success %d/160" %
          (cost, 5, 17*5+3))


def partial_choice():
    # Uniform independent original labels. Each row of this matrix is
    # Pr(seed | setting) in tenths. The setting is still uncertain at every seed.
    channel = ((7,2,1), (2,7,1), (0,0,10))
    assert all(sum(1 for p in col if p) >= 2 for col in zip(*channel))
    assert all(sum(row)==10 for row in channel)
    # Equivalent forward implementation first samples the seed with
    # probabilities (9,9,12)/30 then picks a setting from its normalized column.
    for a,b in product(range(2), repeat=2):
        facts = (a,b,a^b)
        for j,row in enumerate(channel):
            total = 0
            for k,p in enumerate(row):
                sent = facts[k]
                # Use the bit when it matches the setting, a fair guess otherwise.
                total += p*(2*(sent==facts[j]) if k==j else 1)
            assert total == (17,17,20)[j]
    print("partial setting leak with a bit, hits at each label /20", (17,17,20))


def contrast_test():
    for gain in (1.0, .7):
        # Necessity by Parseval. Equality by signed orthogonal Bloch coordinates.
        a = 8/(gain*gain)+4
        b = 8*.7/(gain*gain)+4
        c = 2*(.7/gain)**2
        eps = (b-sqrt(b*b-4*a*c))/(2*a)
        coord = (.7-2*eps)/gain
        parity = 1-2*eps
        assert abs(2*coord**2+parity**2-1) < 1e-12
        print("input gain %.1f, optimum TV %.9f" % (gain, eps))


if __name__ == "__main__":
    assert __debug__
    mixture_test()
    finite_test()
    singleton_test()
    joint_test()
    partial_choice()
    contrast_test()
