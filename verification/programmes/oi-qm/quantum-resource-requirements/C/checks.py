#!/usr/bin/env python3
"""Finite algebra controls. Run with python3 -I -B checks.py."""
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction
from functools import reduce
from itertools import combinations, product
from math import comb
from operator import xor
import resource
import time


def minimum_basis(N):
    # Translating one point to zero preserves the cover.
    for k in range(1, N + 1):
        for extra in combinations(range(1, N), k - 1):
            B = (0,) + extra
            if len({i ^ j for i, j in combinations(B, 2)}) == N - 1:
                return B
    raise AssertionError


def edges(N, d):
    return tuple((i, i ^ d) for i in range(N) if i < i ^ d)


def parity(x, i, j):
    return ((x >> i) ^ (x >> j)) & 1


def real_rank(matrix):
    basis = {}
    for row in matrix:
        v = list(map(Fraction, row))
        for i in range(len(v)):
            if v[i] == 0:
                continue
            if i not in basis:
                basis[i] = [e / v[i] for e in v]
                break
            a = v[i]
            v = [e - a * f for e, f in zip(v, basis[i])]
    return len(basis)


def exact_laws():
    for N, k in [(2, 2), (4, 3), (8, 5), (16, 6)]:
        B = minimum_basis(N)
        print("minimum basis", N, B)
        assert len(B) == k
        if N > 8:
            continue
        probs = []
        for x in range(1 << N):
            row = []
            for d in range(1, N):
                i, j = next((i, j) for i, j in combinations(B, 2) if i ^ j == d)
                counts = Counter()
                for s in range(N):
                    message = {u: parity(x, s, u ^ s) for u in B if u != 0}
                    assert len(message) == k - 1
                    message[0] = 0
                    e = tuple(sorted([i ^ s, j ^ s]))
                    counts[e, message[i] ^ message[j]] += 1
                for u, v in edges(N, d):
                    for bit in (0, 1):
                        amp = (-1) ** ((x >> u) & 1) + (-1) ** (bit ^ ((x >> v) & 1))
                        assert amp ** 2 == 2 * counts[(u, v), bit]
                        assert counts[(u, v), bit] == 2 * (bit == parity(x, u, v))
                        row.append(amp ** 2)  # common denominator 2*N
            probs.append(row)
        rank = real_rank(probs)
        print("rank", N, rank, "laws", len(probs) * (N - 1))
        assert rank == 1 + comb(N, 2)
        # Compute Fourier numerators from all real density matrices, denominator N*2^N.
        total_sq = 0
        for i, j in combinations(range(N), 2):
            for u, v in product(range(N), repeat=2):
                f = sum((-1) ** (parity(x, i, j) ^ parity(x, u, v)) for x in range(1 << N))
                total_sq += f * f
                assert f == (1 << N) * ({u, v} == {i, j})
        assert Fraction(total_sq, (N * (1 << N)) ** 2) == Fraction(N - 1, N)


def one_bit():
    N = 4
    # Fix global sign. Randomized encoders on these eight representatives are
    # mixtures of deterministic maps, and optimal response is linear per map.
    X = list(range(0, 1 << N, 2))
    best = safe = 0
    for f in product((0, 1), repeat=len(X)):
        score = accepted = 0
        for msg in (0, 1):
            cell = [x for x, m in zip(X, f) if msg == m]
            for d in range(1, N):
                advantage = max(abs(sum((-1) ** parity(x, *e) for x in cell)) for e in edges(N, d))
                score += advantage
                if advantage == len(cell):
                    accepted += len(cell)
        best = max(score, best)
        safe = max(accepted, safe)
    trials = len(X) * (N - 1)
    print("one bit", Fraction(best, trials), "zero-error acceptance", Fraction(safe, trials))
    assert 2 * best == 3 * safe == trials
    leaked = [parity(x, 0, d) for x in X for d in range(1, N)]
    assert all(sum(leaked[offset::N-1]) == len(X) // 2 for offset in range(N-1))
    assert all(bit == parity(x, 0, d) for bit, (x, d) in zip(leaked, product(X, range(1, N))))
    assert sum((-1) ** bit for bit in leaked) == 0
    assert sum((-1) ** bit for bit in leaked if bit == 0) == trials // 2
    print("setting leaked, score 1. No message, raw score 0 and cherry-picked score 1.")


def multiply(a, b, n):
    if n == 1:
        return a & b
    m = n // 2
    mask = (1 << m) - 1
    a0, a1, b0, b1 = a & mask, a >> m, b & mask, b >> m
    h = multiply(a1, b1, m)
    # t_1 = 1, t_(2m) = t_m s. Its representative is the top bit.
    lo = multiply(a0, b0, m) ^ multiply(h, 1 << (m - 1), m)
    hi = multiply(a1, b0, m) ^ multiply(a0, b1, m) ^ h
    return lo | (hi << m)


def bit_features(n, t):
    for u in range(1 << n):
        v = 1
        mask = 0
        for i in range(t):
            for j in range(n):
                mask |= (multiply(v, 1 << j, n) & 1) << (n * i + j)
            v = multiply(v, u, n)
        yield mask


def binary_rank(vectors):
    rows = {}
    for v in vectors:
        while v:
            j = v.bit_length()
            if j in rows:
                v ^= rows[j]
            else:
                rows[j] = v
                break
    return len(rows)


def fourth_moment(features):
    # Compute average fourth power by Fourier orthogonality.
    coeffs = [(a ^ b, ((11 * i + 5) % 17) - 8) for i, (a, b) in enumerate(combinations(features, 2))]
    h = Counter()
    for (a, c), (b, d) in product(coeffs, repeat=2):
        h[a ^ b] += c * d
    return sum(x * x for x in h.values())


def field_controls():
    n = 4
    N = 1 << n
    for a in range(1, N):
        assert sorted(multiply(a, b, n) for b in range(N)) == list(range(N))
    for t, expected in [(2, 5), (4, 9), (8, 15)]:
        features = list(bit_features(n, t))
        assert all(reduce(xor, S) for j in range(1, t + 1) for S in combinations(features, j))
        rank = binary_rank(features)
        parities = {a ^ b for a, b in combinations(features, 2)}
        print("t", t, "rank", rank, "parities", len(parities))
        assert rank == expected and 0 not in parities
        if t == 2:
            for d in range(1, N):
                assert len({features[u] ^ features[v] for u, v in edges(N, d)}) == 1
        else:
            assert len(parities) == comb(N, 2)
        if t == 8:
            got = fourth_moment(features)
            assert got == fourth_moment([1 << i for i in range(N)])
            print("weighted fourth moment", got)


def arithmetic():
    for p in range(2, 65, 2):
        for i in range(1 + p // 2):
            assert comb(p, 2 * i) <= comb(p // 2, i) * (p - 1) ** i
    N = 1 << 64
    p = 64
    num = (N - 1) ** (p // 2)
    den = (2 * (p - 1)) ** p
    bound = ((num - 1) // den).bit_length()
    print("n = p = 64, bit bound", bound)
    assert bound == 1602
    p = 1 << 30
    assert N - 1 > (4 * (p - 1)) ** 2
    print("n = 64, p = 2^30, bound strictly above", p)


if __name__ == "__main__":
    assert __debug__
    print("UTC", datetime.now(timezone.utc).isoformat())
    for check in [exact_laws, one_bit, field_controls, arithmetic]:
        check()
    print("All finite controls passed.")
    print("process CPU seconds", time.process_time(), "max RSS KiB", resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
    print("UTC", datetime.now(timezone.utc).isoformat())
