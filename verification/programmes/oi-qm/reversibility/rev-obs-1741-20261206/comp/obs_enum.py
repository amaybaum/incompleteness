"""REV-OBS exact enumeration (#1741): passive conditions and intervened statistics.

Carrier V = {0, 1}; hidden H = {0, ..., n-1}, n in {1, 2, 3}; every map F on V x H and every
nonempty support S of H, with the uniform prior on S. A point (x, h) is encoded as x * n + h.

Experiments (plan section 5). An experiment of horizon K is a root x, a word a_1 ... a_K over an
alphabet of visible interventions, and the record X_1 ... X_K, where the state before step k is
mapped by the intervention a_k and then by the update: z_k = F(tau_{a_k}(z_{k-1})).
  E_perm : alphabet {id, flip}            (visible permutations)
  E_reset: alphabet {id, reset0, reset1}  (visible writes; the identity is the passive letter)
Statistics: for every root and every word of length K, the law of the record under the prior.
Probabilities are kept as integers scaled by 12 (every support size divides 12).

Reversible descriptions: every bijection of V x H' with |H'| in {1, 2, 3, 4} and the uniform prior
on H', under the same interventions. A signature table maps the statistics of horizon K to the
least |H'| that realizes them.

Columns, all from the map definitions (no kernel statement is read):
  E1   every Gamma_t, t >= 1, column sums 1 (uniform-prior double stochasticity)
  E2   some 2 x 2 unitary U has Gamma_t = |U^t|^2 for every t (decided exactly: Gamma_t is
       eventually periodic, so cos(theta) is rational and Niven's theorem limits it to
       {0, +-1/2, +-1}; the off-diagonal entry must equal c (1 - cos(t theta)), c in [0, 1/2])
  NR   Gamma_t = 1 for some t >= 1 in the periodic part (equivalently for infinitely many t)
  Rec  x != x' implies F(x, h) != F(x', h') for all h, h'
  Red  distinct h, h' in S have different visible trajectories from some root
  G, W2s, FIinf, W4 as in REV-MIN
  N(K) the stationarity condition at horizon K: for every bijective first letter a, every word w
       of length K-1 and every u in V^K, sum_x P(X_1..X_K = u | x, a w) = P(X_1..X_{K-1} =
       u_1..u_{K-1} | u_0, w)
  T(K) the response-tree condition (S = H only): the multisets of depth-(K-1) response trees of
       F(z) and of z over V x H agree
  Coup the coupling condition (E_perm, S = H, horizon 2): with p = P(y, 0 | x, id id),
       q = P(y, 0 | x, id flip) and T = P(X_1 = y | x), lo_y = sum_x max(0, p + q - T) and
       hi_y = sum_x min(p, q); Coup holds iff lo_0 <= hi_1 and lo_1 <= hi_0

Controls (a failure exits 1):
  C1  every bijective F with S = H has E1, N(K) for K <= 3 and a match on |H'| = n for K <= 3
  C2  E2 implies E1, FIinf and W4 on every member
  C3  every member with a match at horizon K satisfies N(K) (the necessity theorem)
  C4  every member with S = H and T(K) has a match on |H'| = n at horizon K (the sufficiency
      theorem), in both families
  C5  E_perm, alphabet {id} (passive): S = H and N(K) imply a match on |H'| = n at horizon K
  C7  every member with S = H matched in E_perm at horizon 2 satisfies Coup (the coupling
      necessity theorem)
  C6  named models, against the kernel statements: the six-state map (E2, Red, Rec, S = H, not G;
      intervened marginal [[1,0],[2/3,1/3]] for (id, flip); N fails at K = 2 in E_perm and
      E_reset; matched at K = 1); the probe F(x, h) = g(h) (E1, not FI_1, not W4; N fails at
      K = 2 with the passive word; matched at K = 1); the swap (x, h) -> (h, x) (G, E2); the
      constant map (not E1); F(x, h) = (x, 0) (matched by the identity at every K <= 3); the
      coupling countermodel fc on V x {0..3} (N(2), not Coup, no match within |H'| <= 4 at
      horizon 2 in E_perm, matched at horizon 1)
Reported (not a control): N(K) and the least matching |H'| for fc in each family, K <= 3.
Reported (not a control): in E_perm and E_reset, the members with S = H that satisfy N(K) for every
K <= 3, tallied by Red and G (discovery datum for the open question whether intervened agreement
together with Red forces G).
Sample (not a control): SAMPLE maps of V x {0..3}, seed 1, S = H, tallied by (N(2) and Coup,
match within |H'| <= 4) in E_perm at horizon 2.
"""
import itertools
import random
import sys
from collections import Counter
from fractions import Fraction as Fr

V = 2
NS = tuple(int(a) for a in sys.argv[1:]) or (1, 2, 3)
SCALE = 12
KMAX = 3


def acts(n, fam):
    if fam == 'perm':
        return [lambda z: z, lambda z: (1 - z // n) * n + z % n]
    if fam == 'reset':
        return [lambda z: z, lambda z: z % n, lambda z: n + z % n]
    if fam == 'passive':
        return [lambda z: z]
    raise ValueError(fam)


BIJ_LETTERS = {'perm': (0, 1), 'reset': (0,), 'passive': (0,)}


def stats(F, n, S, fam, K):
    """{(x, word): Counter(record -> scaled probability)} for words of length K."""
    A = acts(n, fam)
    w = SCALE // len(S)
    out = {}
    for x in range(V):
        for word in itertools.product(range(len(A)), repeat=K):
            c = Counter()
            for h in S:
                z = x * n + h
                rec = []
                for a in word:
                    z = F[A[a](z)]
                    rec.append(z // n)
                c[tuple(rec)] += w
            out[(x, word)] = c
    return out


def stats_all(F, n, S, fam):
    """[stats at K for K = 0..KMAX], the lower horizons read off the top one."""
    top = stats(F, n, S, fam, KMAX)
    res = {KMAX: top}
    for K in range(KMAX - 1, -1, -1):
        d = {}
        for (x, word), c in top.items():
            if all(a == 0 for a in word[K:]):
                cc = Counter()
                for r, v in c.items():
                    cc[r[:K]] += v
                d[(x, word[:K])] = cc
        res[K] = d
    return res


def signature(st):
    return tuple(sorted((k, tuple(sorted(v.items()))) for k, v in st.items()))


def N_holds(st, prev, n, fam, K):
    if K == 0:
        return True
    nA = len(acts(n, fam))
    for a in BIJ_LETTERS[fam]:
        for wp in itertools.product(range(nA), repeat=K - 1):
            for u in itertools.product(range(V), repeat=K):
                lhs = sum(st[(x, (a,) + wp)][u] for x in range(V))
                rhs = prev[(u[0], wp)][u[1:]]
                if lhs != rhs:
                    return False
    return True


def tree(F, n, fam, z, d):
    A = acts(n, fam)
    vals = []
    for L in range(d + 1):
        for word in itertools.product(range(len(A)), repeat=L):
            y = z
            for a in word:
                y = F[A[a](y)]
            vals.append(y // n)
    return tuple(vals)


def T_holds(F, n, fam, K):
    pts = range(V * n)
    return Counter(tree(F, n, fam, F[z], K - 1) for z in pts) == Counter(tree(F, n, fam, z, K - 1) for z in pts)


def cheb(t, c):
    a, b = Fr(1), c
    if t == 0:
        return a
    for _ in range(t - 1):
        a, b = b, 2 * c * b - a
    return b


def passive(F, n, S):
    N = V * n
    T = 2 * N + 2  # covers preperiod (<= N) plus a period (lcm of cycle lengths, <= 6 for N <= 6)
    p = Fr(1, len(S))
    traj = {}
    for x in range(V):
        for h in S:
            z = x * n + h
            tr = []
            for _ in range(T + 1):
                tr.append(z)
                z = F[z]
            traj[(x, h)] = tr
    G = []
    for t in range(T + 1):
        M = [[Fr(0)] * V for _ in range(V)]
        for x in range(V):
            for h in S:
                M[x][traj[(x, h)][t] // n] += p
        G.append(M)
    I = [[Fr(int(i == j)) for j in range(V)] for i in range(V)]
    E1 = all(sum(M[x][y] for x in range(V)) == 1 for M in G[1:] for y in range(V))
    E2 = False
    if E1:
        q = [M[0][1] for M in G]
        if q[1] == 0:
            E2 = all(v == 0 for v in q)
        else:
            cs = q[2] / (2 * q[1]) - 1
            if cs in (0, Fr(1, 2), Fr(-1, 2), -1):
                c = q[1] / (1 - cs)
                if 0 <= c <= Fr(1, 2):
                    E2 = all(q[t] == c * (1 - cheb(t, cs)) for t in range(T + 1))
    # periodic part of the rooted family: F^t restricted to the support points is eventually periodic
    W4 = any(G[t] == I for t in range(1, T + 1))
    NR = any(G[t] == I for t in range(N + 1, T + 1))
    FIinf = all(len({traj[(x, h)][t] for x in range(V)}) == V for h in S for t in range(1, T + 1))
    FI1 = all(len({traj[(x, h)][1] for x in range(V)}) == V for h in S)
    Red = all(any(traj[(x, h)][t] // n != traj[(x, k)][t] // n for x in range(V) for t in range(T + 1))
              for h, k in itertools.combinations(S, 2))
    W2s = all(any(traj[(x, h)][t] == x * n + h for t in range(1, T + 1)) for x in range(V) for h in S)
    Gb = len(set(F)) == N
    Rec = all(F[x * n + h] != F[y * n + k] for x in range(V) for y in range(V) if x != y
              for h in range(n) for k in range(n))
    return dict(E1=E1, E2=E2, NR=NR, W4=W4, FIinf=FIinf, FI1=FI1, Red=Red, W2s=W2s, G=Gb, Rec=Rec,
                Gamma=G)


def coup(st):
    """Coupling condition from E_perm horizon-2 statistics (scaled counts)."""
    lo = [0, 0]
    hi = [0, 0]
    for y in range(V):
        for x in range(V):
            p = st[(x, (0, 0))][(y, 0)]
            q = st[(x, (0, 1))][(y, 0)]
            T = st[(x, (0, 0))][(y, 0)] + st[(x, (0, 0))][(y, 1)]
            lo[y] += max(0, p + q - T)
            hi[y] += min(p, q)
    return lo[0] <= hi[1] and lo[1] <= hi[0]


SAMPLE = 20000


def bijection_tables(fams):
    tab = {(fam, K): {} for fam in fams for K in range(1, KMAX + 1)}
    for m in range(1, 5):
        pts = list(range(V * m))
        S = list(range(m))
        for perm in itertools.permutations(pts):
            for fam in fams:
                sa = stats_all(perm, m, S, fam)
                for K in range(1, KMAX + 1):
                    tab[(fam, K)].setdefault(signature(sa[K]), m)
    return tab


def main():
    fams = ('perm', 'reset', 'passive')
    tab = bijection_tables(fams)
    print('REV-OBS enumeration: |V| = 2, |H| in {1,2,3}, every map and support, uniform prior on S')
    print('bijection signatures (|H\'| <= 4):', {f'{f},K={K}': len(v) for (f, K), v in tab.items()})
    fails = Counter()
    cnt = Counter()
    ex = {}
    for n in NS:
        N = V * n
        members = 0
        for F in itertools.product(range(N), repeat=N):
            for r in range(1, n + 1):
                for S in itertools.combinations(range(n), r):
                    members += 1
                    d = passive(F, n, S)
                    full = (r == n)
                    if d['G'] and full and not d['E1']:
                        fails['C1-E1'] += 1
                    if d['E2'] and not (d['E1'] and d['FIinf'] and d['W4']):
                        fails['C2'] += 1
                    for fam in fams:
                        first_N_fail = None
                        first_nomatch = None
                        sa = stats_all(F, n, S, fam)
                        for K in range(1, KMAX + 1):
                            m = tab[(fam, K)].get(signature(sa[K]))
                            Nk = N_holds(sa[K], sa[K - 1], n, fam, K)
                            Tk = T_holds(F, n, fam, K) if full else None
                            if m is not None and not Nk:
                                fails['C3'] += 1
                                ex.setdefault('C3', (F, S, fam, K))
                            if full and Tk and m is None:
                                fails['C4'] += 1
                                ex.setdefault('C4', (F, S, fam, K))
                            if full and Tk and m is not None and m > n:
                                fails['C4'] += 1
                            if fam == 'passive' and full and Nk and (m is None or m > n):
                                fails['C5'] += 1
                                ex.setdefault('C5', (F, S, fam, K))
                            if d['G'] and full and (not Nk or m is None or m > n):
                                fails['C1'] += 1
                            if not Nk and first_N_fail is None:
                                first_N_fail = K
                            if m is None and first_nomatch is None:
                                first_nomatch = K
                            if fam == 'perm' and full and K == 2:
                                cp2 = coup(sa[2])
                                if m is not None and not cp2:
                                    fails['C7'] += 1
                                    ex.setdefault('C7', (F, S))
                                cnt[('perm', 2, 'N and Coup', Nk and cp2, 'match', m is not None)] += 1
                            if Nk and m is None:
                                cnt[(fam, K, 'N and no match within |H\'|<=4', full)] += 1
                                ex.setdefault((fam, K, 'Nnomatch', full), (F, S))
                            if full and Nk and not Tk:
                                cnt[(fam, K, 'N and not T', 'match' if m is not None else 'nomatch')] += 1
                                ex.setdefault((fam, K, 'NnotT', m is not None), (F, S))
                        cnt[(fam, 'first N failure', first_N_fail, 'first no-match', first_nomatch)] += 1
                        if fam != 'passive' and full and first_N_fail is None:
                            cnt[(fam, 'S=H and N(K) for K<=3', 'Red', d['Red'], 'G', d['G'])] += 1
                    # passive verdict tallies
                    for E in ('E1', 'E2', 'NR'):
                        if d[E]:
                            for C in ('FI1', 'FIinf', 'W4', 'W2s', 'G'):
                                if not d[C]:
                                    cnt[(E, 'without', C, 'S=H' if full else 'S<H')] += 1
                    if d['E2'] and d['Red'] and d['Rec'] and full and not d['G']:
                        cnt[('E2&Red&Rec&S=H&notG',)] += 1
                        ex.setdefault('E2RedRec', (F, S))
        print(f'|H|={n} members={members}')
        sys.stdout.flush()
    # C6 named models
    six = {(0, 0): (0, 0), (0, 1): (0, 0), (0, 2): (1, 0), (1, 0): (0, 2), (1, 1): (1, 1), (1, 2): (1, 1)}
    F6 = tuple(six[(z // 3, z % 3)][0] * 3 + six[(z // 3, z % 3)][1] for z in range(6))
    d6 = passive(F6, 3, (0, 1, 2))
    S3 = (0, 1, 2)
    s6 = {f: stats_all(F6, 3, S3, f) for f in fams}
    st6 = s6['perm'][2]
    marg = [[sum(v for r, v in st6[(x, (0, 1))].items() if r[1] == y) for y in range(V)] for x in range(V)]
    c6 = (d6['E2'] and d6['Red'] and d6['Rec'] and not d6['G'] and marg == [[12, 0], [8, 4]]
          and not N_holds(s6['perm'][2], s6['perm'][1], 3, 'perm', 2)
          and not N_holds(s6['reset'][2], s6['reset'][1], 3, 'reset', 2)
          and all(N_holds(s6['passive'][K], s6['passive'][K - 1], 3, 'passive', K) for K in (1, 2, 3))
          and tab[('perm', 1)].get(signature(s6['perm'][1])) == 3
          and tab[('reset', 1)].get(signature(s6['reset'][1])) == 3)
    probe = tuple([1, 2, 1, 2])  # (x,0) -> (0,1), (x,1) -> (1,0)
    dp = passive(probe, 2, (0, 1))
    sp = {f: stats_all(probe, 2, (0, 1), f) for f in fams}
    cp = (dp['E1'] and not dp['FI1'] and not dp['W4']
          and not N_holds(sp['passive'][2], sp['passive'][1], 2, 'passive', 2)
          and tab[('perm', 1)].get(signature(sp['perm'][1])) == 2
          and tab[('reset', 1)].get(signature(sp['reset'][1])) == 2)
    swap = (0, 2, 1, 3)  # (x,h) -> (h,x) on Fin 2 x Fin 2
    ds = passive(swap, 2, (0, 1))
    csw = ds['G'] and ds['E2'] and ds['Gamma'][1] == [[Fr(1, 2)] * 2] * 2
    const = (0, 0, 0, 0)
    cc = not passive(const, 2, (0, 1))['E1']
    hid = (0, 0, 2, 2)  # (x,h) -> (x,0)
    ch = all(tab[(f, K)].get(signature(stats_all(hid, 2, (0, 1), f)[K])) is not None
             for f in fams for K in range(1, KMAX + 1))
    fc = (4, 3, 3, 4, 6, 6, 1, 1)
    sf = stats_all(fc, 4, (0, 1, 2, 3), 'perm')
    cfc = (N_holds(sf[2], sf[1], 4, 'perm', 2) and not coup(sf[2])
           and tab[('perm', 2)].get(signature(sf[2])) is None
           and tab[('perm', 1)].get(signature(sf[1])) is not None)
    named = dict(six_state=c6, probe=cp, swap=csw, constant=cc, hidden_merge=ch, coupling_fc=cfc)
    for f in fams:
        sf = stats_all(fc, 4, (0, 1, 2, 3), f)
        print(f'fc {f}: (K, N(K), least matching |H\'| or None) =',
              [(K, N_holds(sf[K], sf[K - 1], 4, f, K), tab[(f, K)].get(signature(sf[K]))) for K in range(1, KMAX + 1)])
    rng = random.Random(1)
    samp = Counter()
    for _ in range(SAMPLE):
        F = tuple(rng.randrange(8) for _ in range(8))
        sa = stats_all(F, 4, (0, 1, 2, 3), 'perm')
        Nc = N_holds(sa[2], sa[1], 4, 'perm', 2) and coup(sa[2])
        samp[(Nc, tab[('perm', 2)].get(signature(sa[2])) is not None)] += 1
    print('sample |H|=4, E_perm, K=2, (N(2) and Coup, match within |H\'|<=4):', dict(sorted(samp.items())))
    print('six-state intervened marginal (id, flip), scaled by 12:', marg)
    for k in sorted(cnt, key=str):
        print('count', k, cnt[k])
    for k in sorted(ex, key=str):
        print('example', k, ex[k])
    for c in ('C1', 'C1-E1', 'C2', 'C3', 'C4', 'C5', 'C7'):
        print(f'{c}=' + ('pass' if fails[c] == 0 else f'FAIL ({fails[c]})'))
    for k, v in named.items():
        print(f'C6 {k}=' + ('pass' if v else 'FAIL'))
    ok = all(fails[c] == 0 for c in ('C1', 'C1-E1', 'C2', 'C3', 'C4', 'C5', 'C7')) and all(named.values())
    print('VERDICT: ' + ('every control holds; controls green' if ok else 'a control failed'))
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
