"""REV-RED exact enumeration (#1741): reducedness, transient merges and response trees.

Carrier V = {0, 1}; hidden H = {0, ..., n-1}; uniform prior on H. A point (x, h) is encoded as
x * n + h and a map F as the tuple of its values. Families (as REV-OBS):
  perm   : {id, flip}
  reset  : {id, write 0, write 1}
  passive: {id}
Every quantity is computed from the map definitions in integer or fractions.Fraction arithmetic;
no kernel statement is read. Definitions:
  N(K)     the stationarity condition at horizon K (REV-OBS)
  Red      distinct hidden values have different passive visible trajectories from some root
  G        bijectivity
  TM       transient merge: the image is V x H_E, F is injective on it, and for every root x and
           letter a the law of F(tau_a x, h) under h uniform on H equals that under h uniform on H_E
  S1       the one-step condition of L3
  TreeSep  distinct states have distinct response trees at depth d
  TreeStat the response trees of F(z) and z are equidistributed over V x H at depth d
  match    equality of the record laws for every word of length K (hence every length <= K)

Controls (a failure exits 1 and prints "a control failed"):
  R1  replays REV-OBS's tally for |H| <= 3, S = H, N(K) for K <= 3, by Red and G, in perm and
      reset: (Red, G) = (True, True) 642, (False, False) 1482, (False, True) 104
  R2  every bijective map with |H| <= 4 satisfies TM with H_E = H and TreeStat at depth |V||H|,
      in perm and reset
  R3  the TM members with |H| <= 4, built by construction, equal the TM members found by scanning
      every map (|H| <= 3) and the C sweep's count (|H| = 4); every TM member with H_E != H is
      matched by its restriction to V x H_E for every word of length <= 5 in perm, reset and
      passive; fr is matched by its restriction for every word of length <= 12 in the three
      families. TM members at |H| = 6 are built with |H_E| = 2 and 3, checked against the TM
      predicate, and tallied by Red (reported)
  R4  every member with |H| <= 3, S = H, matched within |H'| <= 4 at K <= 3 (perm, reset)
      satisfies N(K); every TM member with |H| <= 4 satisfies N(K) for K <= 5 (perm, reset); the
      C sweep reports no matched |H| = 4 candidate failing N(K)
  R5  TreeSep and TreeStat at depth |V||H| imply G for every map with |H| <= 3 (perm, reset), and
      the C sweep reports no non-bijective map with both at depth 8 (|H| = 4)
  L3  every map with |H| <= 3 satisfying S1 satisfies N(K) for K <= 3 (perm, reset, passive)
  L4s every Red map with |H| <= 3 is tree-separated at depth |V||H| (perm, reset); the C sweep
      reports the same at |H| = 4
  CS  the C helper agrees with this script on a seeded 1% sample of the 8^8 maps of V x {0..3}
  NM  named models against the kernel statements: fr (TM with H_E = {0, 2}, Red, Rec, not G,
      E2 with U = [[1+i, 1+i], [-1+i, 1-i]] / 2 for t <= 12, TreeSep at depth 8 in perm and
      reset, not TreeStat there, not TreeSep passively); fc (S1 and N(K) for K <= 6 in the three
      families, Red, not G, not TM, unmatched within |H'| <= 4 at K = 2 in perm); the six-state
      map (Red, not TM, not TreeSep passively); the swap (TreeStat and TreeSep at depth 8, perm);
      the hidden merge (TreeStat, not TreeSep, not G)
Reported (not a control): the C sweep's |H| = 4 tallies (plan section 3).
"""
import itertools
import os
import random
import subprocess
import sys
import tempfile
from collections import Counter
from fractions import Fraction as Fr

V = 2
HERE = os.path.dirname(os.path.abspath(__file__))


def acts(n, fam):
    if fam == 'perm':
        return [lambda z: z, lambda z: (1 - z // n) * n + z % n]
    if fam == 'reset':
        return [lambda z: z, lambda z: z % n, lambda z: n + z % n]
    if fam == 'passive':
        return [lambda z: z]
    raise ValueError(fam)


BIJ = {'perm': (0, 1), 'reset': (0,), 'passive': (0,)}
FAMS = ('perm', 'reset', 'passive')


def laws(F, n, hs, fam, K):
    """{(x, word): Counter(record -> Fraction)} for words of length K, h uniform on hs."""
    A = acts(n, fam)
    p = Fr(1, len(hs))
    out = {}
    for x in range(V):
        for word in itertools.product(range(len(A)), repeat=K):
            c = Counter()
            for h in hs:
                z = x * n + h
                rec = []
                for a in word:
                    z = F[A[a](z)]
                    rec.append(z // n)
                c[tuple(rec)] += p
            out[(x, word)] = c
    return out


def laws_all(F, n, hs, fam, Kmax):
    """[laws at K for K = 0..Kmax], the lower horizons read off the top one (the identity letter
    is letter 0, so a word padded with identity letters has the shorter word's law as a marginal)."""
    top = laws(F, n, hs, fam, Kmax)
    res = {Kmax: top}
    for K in range(Kmax - 1, -1, -1):
        d = {}
        for (x, word), c in top.items():
            if all(a == 0 for a in word[K:]):
                cc = Counter()
                for r, v in c.items():
                    cc[r[:K]] += v
                d[(x, word[:K])] = cc
        res[K] = d
    return res


def sig(st):
    return tuple(sorted((k, tuple(sorted(v.items()))) for k, v in st.items()))


def N_from(L, fam, K, nA):
    if K == 0:
        return True
    st, pr = L[K], L[K - 1]
    for a in BIJ[fam]:
        for wp in itertools.product(range(nA), repeat=K - 1):
            for u in itertools.product(range(V), repeat=K):
                if sum(st[(x, (a,) + wp)][u] for x in range(V)) != pr[(u[0], wp)][u[1:]]:
                    return False
    return True


def N_holds(F, n, fam, K):
    if K == 0:
        return True
    hs = range(n)
    st = laws(F, n, hs, fam, K)
    pr = laws(F, n, hs, fam, K - 1)
    nA = len(acts(n, fam))
    for a in BIJ[fam]:
        for wp in itertools.product(range(nA), repeat=K - 1):
            for u in itertools.product(range(V), repeat=K):
                if sum(st[(x, (a,) + wp)][u] for x in range(V)) != pr[(u[0], wp)][u[1:]]:
                    return False
    return True


def is_G(F):
    return len(set(F)) == len(F)


def red(F, n):
    N = V * n
    tr = {}
    for z in range(N):
        y, t = z, []
        for _ in range(N + 1):
            t.append(y // n)
            y = F[y]
        tr[z] = t
    return all(any(tr[x * n + h] != tr[x * n + k] for x in range(V)) for h, k in itertools.combinations(range(n), 2))


def rec_prong(F, n):
    return all(F[x * n + h] != F[y * n + k] for x in range(V) for y in range(V) if x != y
               for h in range(n) for k in range(n))


def tm(F, n):
    """(holds, H_E)"""
    img = set(F)
    HE = sorted({z % n for z in img})
    if img != {x * n + h for x in range(V) for h in HE}:
        return False, HE
    if len({F[x * n + h] for x in range(V) for h in HE}) != V * len(HE):
        return False, HE
    for v in range(V):
        l1 = Counter(F[v * n + h] for h in range(n))
        l2 = Counter(F[v * n + h] for h in HE)
        if any(len(HE) * l1[t] != n * l2[t] for t in set(l1) | set(l2)):
            return False, HE
    return True, HE


def restriction(F, n, HE):
    m = len(HE)
    idx = {h: i for i, h in enumerate(HE)}
    return tuple((F[x * n + h] // n) * m + idx[F[x * n + h] % n] for x in range(V) for h in HE), m


def s1(F, n, fam):
    A = acts(n, fam)
    for y in range(V):
        for b in A:
            c1 = Counter(F[b(y * n + F[z] % n)] for z in range(V * n) if F[z] // n == y)
            c2 = Counter(F[b(y * n + h)] for h in range(n))
            if c1 != c2:
                return False
    return True


def trees(F, n, fam, d):
    """Depth-d response trees as canonical integer labels (refinement: a state's depth-(k+1) tree
    is its visible value with the depth-k trees of its successors under every letter)."""
    A = acts(n, fam)
    T = [z // n for z in range(V * n)]
    for _ in range(d):
        keys = [(z // n,) + tuple(T[F[a(z)]] for a in A) for z in range(V * n)]
        lab = {k: i for i, k in enumerate(sorted(set(keys)))}
        T = [lab[k] for k in keys]
    return T


def tree_sep_stat(F, n, fam, d):
    T = trees(F, n, fam, d)
    sep = len(set(T)) == len(T)
    stat = Counter(T[F[z]] for z in range(V * n)) == Counter(T)
    return sep, stat


def coup(F, n):
    lo, hi = [0, 0], [0, 0]
    for y in range(V):
        for x in range(V):
            p = q = T = 0
            for h in range(n):
                z1 = F[x * n + h]
                if z1 // n != y:
                    continue
                T += 1
                p += F[z1] // n == 0
                q += F[(1 - z1 // n) * n + z1 % n] // n == 0
            lo[y] += max(0, p + q - T)
            hi[y] += min(p, q)
    return lo[0] <= hi[1] and lo[1] <= hi[0]


def matched_restriction(F, n, HE, fam, Kmax):
    """Depth-first over words: F (h uniform on H) and F|E (uniform on H_E) have equal record
    laws for every root and every word of length <= Kmax."""
    G, m = restriction(F, n, HE)
    A = acts(n, fam)
    Am = acts(m, fam)

    def dfs(sF, sG, depth):
        cF = Counter()
        for rec, _ in sF:
            cF[rec] += Fr(1, n)
        cG = Counter()
        for rec, _ in sG:
            cG[rec] += Fr(1, m)
        if cF != cG:
            return False
        if depth == Kmax:
            return True
        for a in range(len(A)):
            nF = [(rec + (F[A[a](z)] // n,), F[A[a](z)]) for rec, z in sF]
            nG = [(rec + (G[Am[a](z)] // m,), G[Am[a](z)]) for rec, z in sG]
            if not dfs(nF, nG, depth + 1):
                return False
        return True

    return all(dfs([((), x * n + h) for h in range(n)], [((), x * m + i) for i in range(m)], 0)
               for x in range(V))


def tm_construct(n, sizes):
    """Every TM map with |H_E| in sizes, by construction."""
    return list(tm_gen(n, sizes))


def tm_gen(n, sizes):
    for k in sizes:
        if n % k:
            continue
        rep = n // k  # each target is hit rep times over H from each root
        for HE in itertools.combinations(range(n), k):
            E = [x * n + h for x in range(V) for h in HE]
            extra = [h for h in range(n) if h not in HE]
            for img in itertools.permutations(E):
                base = dict(zip(E, img))
                per_root = []
                for v in range(V):
                    targets = [base[v * n + h] for h in HE]
                    # extra hidden values: rep - 1 more hits of each target
                    pool = [t for t in targets for _ in range(rep - 1)]
                    per_root.append(sorted(set(itertools.permutations(pool))))
                for choice in itertools.product(*per_root):
                    F = [None] * (V * n)
                    for z, t in base.items():
                        F[z] = t
                    for v in range(V):
                        for h, t in zip(extra, choice[v]):
                            F[v * n + h] = t
                    yield tuple(F)


def gamma(F, n, t):
    M = [[Fr(0)] * V for _ in range(V)]
    for x in range(V):
        for h in range(n):
            z = x * n + h
            for _ in range(t):
                z = F[z]
            M[x][z // n] += Fr(1, n)
    return M


def cmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def mmul(X, Y):
    return [[(sum(cmul(X[i][k], Y[k][j])[0] for k in range(2)), sum(cmul(X[i][k], Y[k][j])[1] for k in range(2)))
             for j in range(2)] for i in range(2)]


def main():
    fails = Counter()
    out = []

    def check(name, ok):
        if not ok:
            fails[name] += 1

    # ---- |H| <= 3, full support: R1, R4 (part), R5, L3, L4s, TM scan ----
    tab = {(f, K): {} for f in ('perm', 'reset') for K in (1, 2, 3)}
    for m in range(1, 5):
        for perm in itertools.permutations(range(V * m)):
            for f in ('perm', 'reset'):
                L = laws_all(perm, m, range(m), f, 3)
                for K in (1, 2, 3):
                    tab[(f, K)].setdefault(sig(L[K]), m)
    r1 = Counter()
    matched3 = Counter()
    tm_scan = Counter()
    s1c = Counter()
    for n in (1, 2, 3):
        N = V * n
        for F in itertools.product(range(N), repeat=N):
            g = is_G(F)
            rd = red(F, n)
            t, HE = tm(F, n)
            if t:
                tm_scan[(n, len(HE))] += 1
            for f in ('perm', 'reset'):
                L = laws_all(F, n, range(n), f, 3)
                Ns = [N_from(L, f, K, len(acts(n, f))) for K in (1, 2, 3)]
                if all(Ns):
                    r1[(f, rd, g)] += 1
                for K in (1, 2, 3):
                    if sig(L[K]) in tab[(f, K)]:
                        matched3[(f, K)] += 1
                        check('R4', Ns[K - 1])
                sep, stat = tree_sep_stat(F, n, f, V * n)
                if sep and stat:
                    check('R5', g)
                if rd:
                    check('L4s', sep)
            for f in FAMS:
                if s1(F, n, f):
                    s1c[f] += 1
                    L = laws_all(F, n, range(n), f, 3)
                    check('L3', all(N_from(L, f, K, len(acts(n, f))) for K in (1, 2, 3)))
    for f in ('perm', 'reset'):
        got = {(True, True): r1[(f, True, True)], (False, False): r1[(f, False, False)],
               (False, True): r1[(f, False, True)], (True, False): r1[(f, True, False)]}
        out.append(f'R1 {f}: |H|<=3, S=H, N(K) for K<=3, by (Red, G): {sorted(got.items())}')
        check('R1', got == {(True, True): 642, (False, False): 1482, (False, True): 104, (True, False): 0})
    out.append(f'R4 |H|<=3, S=H, matched within |H\'|<=4 (count by family, K): {sorted(matched3.items())}')
    out.append(f'L3 |H|<=3 maps satisfying S1, by family: {sorted(s1c.items())}')

    # ---- R2: bijections, |H| <= 4 ----
    nb = 0
    for m in range(1, 5):
        for perm in itertools.permutations(range(V * m)):
            nb += 1
            t, HE = tm(perm, m)
            check('R2', t and HE == list(range(m)))
            for f in ('perm', 'reset'):
                check('R2', tree_sep_stat(perm, m, f, V * m)[1])
    out.append(f'R2 bijections with |H|<=4 checked: {nb}')

    # ---- R3: TM members by construction ----
    built = {}
    for n in (1, 2, 3, 4):
        B = tm_construct(n, range(1, n + 1))
        check('R3', len(B) == len(set(B)))
        for F in B:
            t, HE = tm(F, n)
            check('R3', t)
        built[n] = B
        cnt = Counter(len(tm(F, n)[1]) for F in B)
        out.append(f'R3 TM members built, |H|={n}, by |H_E|: {sorted(cnt.items())}')
        if n <= 3:
            check('R3', cnt == Counter({k: v for (nn, k), v in tm_scan.items() if nn == n}))
    tm4 = Counter(len(tm(F, 4)[1]) for F in built[4])
    nontriv = [(F, n) for n in (1, 2, 3, 4) for F in built[n] if not is_G(F)]
    red_nt = Counter()
    for F, n in nontriv:
        HE = tm(F, n)[1]
        for f in FAMS:
            check('R3', matched_restriction(F, n, HE, f, 5))
        for f in ('perm', 'reset'):
            check('R4', all(N_holds(F, n, f, K) for K in range(1, 6)))
        red_nt[(n, red(F, n))] += 1
    out.append(f'R3 non-bijective TM members matched by the restriction for words of length <= 5 in perm, reset, passive: {len(nontriv)}')
    out.append(f'R3 non-bijective TM members by (|H|, Red): {sorted(red_nt.items())}')
    fr = (2, 6, 6, 2, 4, 4, 0, 0)
    for f in FAMS:
        check('R3', matched_restriction(fr, 4, [0, 2], f, 12))
    out.append('R3 fr matched by its restriction (|H\'| = 2) for every word of length <= 12 in perm, reset, passive: '
               + str(all(matched_restriction(fr, 4, [0, 2], f, 12) for f in FAMS)))
    c6 = Counter()
    for F in tm_gen(6, (2, 3)):
        t, HE = tm(F, 6)
        check('R3', t)
        c6[(len(HE), red(F, 6), is_G(F))] += 1
    out.append(f'R3 |H|=6 TM members built, by (|H_E|, Red, G): {sorted(c6.items())}')

    # ---- C helper: full sweep and sample agreement ----
    with tempfile.TemporaryDirectory() as td:
        exe = os.path.join(td, 'red_sweep')
        subprocess.run(['cc', '-O2', '-o', exe, os.path.join(HERE, 'red_sweep.c')], check=True)
        sw = subprocess.run([exe, 'sweep'], check=True, capture_output=True, text=True).stdout
        rng = random.Random(1)
        codes = rng.sample(range(1 << 24), (1 << 24) // 100)
        sm = subprocess.run([exe, 'sample'], input='\n'.join(map(str, codes)) + '\n', check=True,
                            capture_output=True, text=True).stdout
    for line in sw.strip().split('\n'):
        out.append('C sweep: ' + line)
    lines = sw.strip().split('\n')
    check('R3', 'TM members 40904 (|H_E| = 1..4: 8 576 0 40320)' in lines)
    check('R3', sum(tm4.values()) == 40904 and tm4 == Counter({1: 8, 2: 576, 4: 40320}))
    check('R5', any(l.startswith('E_perm: TreeSep and TreeStat at depth 8') and l.endswith('not bijective 0') for l in lines))
    check('R5', any(l.startswith('E_reset: TreeSep and TreeStat at depth 8') and l.endswith('not bijective 0') for l in lines))
    check('L4s', any(l.startswith('Red maps') and l.endswith('E_perm 0, E_reset 0') for l in lines))
    check('R4', 'matched candidates failing the stationarity condition at the matched horizon 0' in lines)
    mism = 0
    for row in sm.strip().split('\n'):
        vals = list(map(int, row.split()))
        F = []
        c = vals[0]
        for _ in range(8):
            F.append(c & 7)
            c >>= 3
        F = tuple(F)
        n12 = N_holds(F, 4, 'perm', 1) and N_holds(F, 4, 'perm', 2)
        py = [int(n12), int(red(F, 4)), int(is_G(F)), int(coup(F, 4)), int(tm(F, 4)[0]),
              int(all(tree_sep_stat(F, 4, 'perm', 8))), int(all(tree_sep_stat(F, 4, 'reset', 8)))]
        if py != vals[1:]:
            mism += 1
    out.append(f'CS sample of {len(codes)} maps (seed 1): mismatches {mism}')
    check('CS', mism == 0 and len(sm.strip().split('\n')) == len(codes))

    # ---- named models ----
    t, HE = tm(fr, 4)
    G1 = [gamma(fr, 4, t) for t in range(13)]
    U = [[(Fr(1, 2), Fr(1, 2)), (Fr(1, 2), Fr(1, 2))], [(Fr(-1, 2), Fr(1, 2)), (Fr(1, 2), Fr(-1, 2))]]
    P = [[(Fr(1), Fr(0)), (Fr(0), Fr(0))], [(Fr(0), Fr(0)), (Fr(1), Fr(0))]]
    e2 = True
    for k in range(13):
        if any(G1[k][i][j] != P[i][j][0] ** 2 + P[i][j][1] ** 2 for i in range(2) for j in range(2)):
            e2 = False
        P = mmul(P, U)
    UU = mmul(U, [[(Fr(a), Fr(-b)) for (a, b) in (U[j][i] for j in range(2))] for i in range(2)])
    unitary = UU == [[(Fr(1), Fr(0)), (Fr(0), Fr(0))], [(Fr(0), Fr(0)), (Fr(1), Fr(0))]]
    fr_ok = (t and HE == [0, 2] and red(fr, 4) and rec_prong(fr, 4) and not is_G(fr) and e2 and unitary
             and all(tree_sep_stat(fr, 4, f, 8)[0] and not tree_sep_stat(fr, 4, f, 8)[1] for f in ('perm', 'reset'))
             and not tree_sep_stat(fr, 4, 'passive', 8)[0])
    fc = (4, 3, 3, 4, 6, 6, 1, 1)
    sigfc = sig(laws(fc, 4, range(4), 'perm', 2))
    fc_ok = (all(s1(fc, 4, f) for f in FAMS) and all(N_holds(fc, 4, f, K) for f in FAMS for K in range(1, 7))
             and red(fc, 4) and not is_G(fc) and not tm(fc, 4)[0] and sigfc not in tab[('perm', 2)])
    six = (0, 0, 3, 2, 4, 4)
    six_ok = red(six, 3) and not tm(six, 3)[0] and not tree_sep_stat(six, 3, 'passive', 6)[0]
    swap = (0, 2, 1, 3)
    swap_ok = all(tree_sep_stat(swap, 2, 'perm', 8))
    hid = (0, 0, 2, 2)
    hs, hst = tree_sep_stat(hid, 2, 'perm', 8)
    hid_ok = hst and not hs and not is_G(hid)
    named = dict(fr=fr_ok, fc=fc_ok, six_state=six_ok, swap=swap_ok, hidden_merge=hid_ok)
    out.append('fr Gamma_t, t = 0..6: ' + str([[[str(v) for v in row] for row in G1[k]] for k in range(7)]))

    for line in out:
        print(line)
    for c in ('R1', 'R2', 'R3', 'R4', 'R5', 'L3', 'L4s', 'CS'):
        print(f'{c}=' + ('pass' if fails[c] == 0 else f'FAIL ({fails[c]})'))
    for k, v in named.items():
        print(f'NM {k}=' + ('pass' if v else 'FAIL'))
    ok = all(fails[c] == 0 for c in ('R1', 'R2', 'R3', 'R4', 'R5', 'L3', 'L4s', 'CS')) and all(named.values())
    print('VERDICT: ' + ('every control holds; controls green' if ok else 'a control failed'))
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
