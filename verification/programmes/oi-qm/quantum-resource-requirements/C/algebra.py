#!/usr/bin/env python3
"""Supplementary finite checks for low-degree preparations."""
from datetime import datetime, timezone
from itertools import combinations, product
import resource
import time
from checks import binary_rank, edges


def mask_terms(n, r):
    return [sum(1 << i for i in term) for term in combinations(range(n), r)]


def features(n):
    terms = mask_terms(n, 1) + mask_terms(n, 2)
    return [sum(1 << j for j, m in enumerate(terms) if m & u == m) for u in range(1 << n)]


def choose_rank():
    F = features(3)
    rows = [[F[u] ^ F[v] for u, v in edges(8, d)] for d in range(1, 8)]
    ranks = [binary_rank(selection) for selection in product(*rows)]
    print("n=3 rank histogram", {i: ranks.count(i) for i in sorted(set(ranks))})
    assert min(ranks) == 4 and len(ranks) == 4 ** 7


def shifted_table():
    n = 4
    F = features(n)
    for coeff in range(1 << 10):
        values = [(coeff & f).bit_count() & 1 for f in F]
        for t in range(16):
            message = [values[t ^ i] ^ values[t] for i in (1, 2, 4, 8)]
            message.extend([(coeff >> i) & 1 for i in (4, 9)])
            assert len(message) == 6
            for d in range(1, 16):
                mask = (d & 3 == 3) * 16 + (d & 12 == 12) * 32 + d
                answer = sum(value for i, value in enumerate(message) if (mask >> i) & 1) & 1
                assert answer == values[t ^ (d & 3)] ^ values[t ^ (d & 12)]
    print("n=4 shifted-table parity checks", 1024 * 16 * 15)


def cancellation():
    for r in (2, 3, 4):
        n = 2 * r - 1
        terms = mask_terms(n, r)
        mask = (1 << n) - 1
        bad = []
        for u, d in product(range(1 << n), repeat=2):
            v = u ^ d
            got = sum(((u & m == m) ^ (v & m == m)) for m in terms if (mask ^ m) & d == mask ^ m) & 1
            if got != (d == mask):
                bad.append((u, d))
        print("r", r, "counterexamples", len(bad), "out of", 1 << (2 * n))
        if r == 3:
            assert (0, mask) in bad
        else:
            assert not bad


if __name__ == "__main__":
    assert __debug__
    print("UTC", datetime.now(timezone.utc).isoformat())
    choose_rank()
    shifted_table()
    cancellation()
    print("All supplementary controls passed, including the expected failure at degree 3.")
    print("process CPU seconds", time.process_time(), "max RSS KiB", resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
    print("UTC", datetime.now(timezone.utc).isoformat())
