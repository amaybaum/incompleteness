"""Independent stress cases and exact comparisons for the strengthened estimate."""
from collections import Counter
from decimal import Decimal, localcontext
from fractions import Fraction
from itertools import product
from math import log, sqrt, log1p
from time import monotonic, process_time

start, cpu = monotonic(), process_time()


def parity(index, offset, table):
    return 1-2*(((table >> index) ^ (table >> (index ^ offset))) & 1)


def separate_independence():
    d = 8
    m = d-1
    query_and_record = Counter()
    query_and_input = Counter()
    outputs = Counter()
    for s, x, r in product(range(1,d), range(1 << d), range(d)):
        response = parity(r, s, x)
        query_and_record[s, r, response] += 1
        query_and_input[s, x] += 1
        outputs[s, tuple(sorted((r, r ^ s))), response] += 1
    assert len(query_and_record) == m*d*2 and set(query_and_record.values()) == {1 << (d-1)}
    assert len(query_and_input) == m*(1 << d) and set(query_and_input.values()) == {d}
    # After marginalizing away X, false independent uniform sign predictions match exactly.
    assert len(outputs) == m*d and set(outputs.values()) == {1 << d}
    u = sqrt(2*m)
    lower = (u-log1p(u))/2
    assert lower > log(2)
    print('pairwise independence failure, d / information cap / inappropriate F, nats', d, log(2), lower)


def independent_menu():
    d, menu = 8, (1, 2, 4)
    count = 0
    for choices in product(*([i for i in range(d) if i < (i^s)] for s in menu)):
        products = Counter(tuple(parity(i, s, x) for i, s in zip(choices,menu)) for x in range(1 << d))
        assert len(products) == 8 and set(products.values()) == {32}
        count += 1
    print('all forests of selected edges for three independent shifts, d=8', count)


def one_bit():
    d = 4
    choices = range(1, d)
    # Spectrum over the complete 16-element sign space. One-way deterministic maps
    # are all binary partitions. A backward prefix partitions the menu first.
    spectrum = [[tuple(parity(i, s, x) for x in range(1 << d)) for i in range(d) if i < (i ^ s)]
                for s in choices]
    best = {mask: 0 for mask in range(1, 8)}
    for subset in range(1 << (1 << d)):
        indices = [x for x in range(1 << d) if (subset >> x) & 1]
        gains = [max(abs(sum(row[x] for x in indices)) for row in rows)/8 for rows in spectrum]
        for mask in best:
            value = sum(gains[j] for j in range(3) if (mask >> j) & 1)
            if value > best[mask]:
                best[mask] = value
    maxima = [best[7]/3, max(best[k]+best[k ^ 7] for k in range(1,7))/3,
              sum(best[k] for k in [1,2,4])/3]
    for b, v in enumerate(maxima):
        u = v*sqrt(6*2**(-b))
        assert (u-log1p(u))/2 <= log(2)
    print('all d=4 deterministic one-bit codes, maximum score for b=0,1,2', maxima)


def strong():
    m, p, v = (1 << 40)-1, 16, Fraction(49,50)
    # Compute the centered even moment independently from the binomial sum.
    from math import prod, comb
    M = sum(comb(p,j)*(-1)**(p-j)*prod(range(1,2*j,2)) for j in range(p+1))
    tail = Fraction(M, (2*m)**(p//2))
    # lambda = ln(49/tail) < 200 since e exceeds 8/3.
    assert 1 < 49/tail < Fraction(8,3)**200
    assert Fraction(2*200**2,m) < Fraction(1,3000**2)
    # c(L) <= L^2/(4(1-L)) and 50 c(L) < 1/2 < ln 2.
    assert Fraction(50,4*3000*2999) < Fraction(1,2)
    # 50 times the lower bound in nats is log of the LHS below minus 50 c(L).
    assert (v/tail)**49 * (1-v) > 2**(50*265+1)
    with localcontext() as context:
        context.prec = 45
        A = Decimal(tail.numerator)/tail.denominator
        v0 = Decimal('0.98')
        entropy = -(v0*v0.ln()+(1-v0)*(1-v0).ln())
        lam = (49/A).ln()
        L = lam*(Decimal(2)/m).sqrt()
        c = (-(1-L).ln()-L)/2
        value = (-v0*A.ln()-entropy-c)/Decimal(2).ln()
        print('centered chi-square moment / tail ratio / optimized bits', M, A, value)
    print('strict 265 bit threshold by rational comparison', True)


if __name__ == '__main__':
    separate_independence()
    independent_menu()
    one_bit()
    strong()
    print('elapsed / CPU seconds internal', monotonic()-start, process_time()-cpu)
