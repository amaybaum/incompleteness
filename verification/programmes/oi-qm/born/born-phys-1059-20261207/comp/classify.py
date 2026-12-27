# BORN-PHYS (#1059): the record classifier, the K-hand route classifier and the D4 label rule.
#
# Record level (plan section 4, L4). A model's readouts are Q_t(y) = U^{-t} P_y U^t. It is
# record-monomial when the joint eigenspaces K_x of all Q_t span K (every Q_t diagonal on K) and
# U maps each joint eigenspace into a single one. Non-commuting readouts on K leave no record
# decomposition, and the model is non-monomial. A record action given as a matrix R on records
# (not a unitary) is monomial when every column has exactly one nonzero entry; otherwise it is
# nonmonomial-stochastic when R is entrywise non-negative with column sums 1, and nonmonomial
# otherwise. Exact arithmetic only.
from fractions import Fraction as Fr


def readouts(Mx, U, Uinv, P, times):
    """Q[t][y] = Uinv^t P[y] U^t for t in times; P a dict label -> projector."""
    Q = {}
    Ut = Mx.ident(len(U))
    Uit = Mx.ident(len(U))
    for t in range(max(times) + 1):
        if t in times:
            Q[t] = {y: Mx.mul(Mx.mul(Uit, Py), Ut) for y, Py in P.items()}
        Ut = Mx.mul(Ut, U)
        Uit = Mx.mul(Uinv, Uit)
    return Q


def classify_unitary(Mx, U, Uinv, P, times):
    """K is the whole space here (small explicit models whose free state has full rank).
    Returns (label, detail)."""
    Q = readouts(Mx, U, Uinv, P, times)
    ts = sorted(Q)
    for a, s in enumerate(ts):
        for t in ts[a + 1:]:
            for A in Q[s].values():
                for B in Q[t].values():
                    if Mx.mul(A, B) != Mx.mul(B, A):
                        return 'nonmonomial', 'readouts at times %d and %d do not commute on K' % (s, t)
    blocks = [Mx.ident(len(U))]
    for t in ts:
        nb = []
        for E in blocks:
            for A in Q[t].values():
                F = Mx.mul(E, A)
                if not Mx.iszero(F):
                    nb.append(F)
        blocks = nb
    hits = []
    for E in blocks:
        UE = Mx.mul(U, E)
        hits.append(sum(1 for E2 in blocks if not Mx.iszero(Mx.mul(E2, UE))))
    if all(h == 1 for h in hits):
        return 'monomial', '%d joint eigenspaces, each mapped into one' % len(blocks)
    return 'nonmonomial', 'a joint eigenspace is mapped across several'


def classify_action(R):
    cols = list(zip(*R))
    if all(sum(1 for x in c if x != 0) == 1 for c in cols):
        return 'monomial'
    if all(x >= 0 for r in R for x in r) and all(sum(c) == 1 for c in cols):
        return 'nonmonomial-stochastic'
    return 'nonmonomial'


# ---------- K-hand ----------
# A route is a function f(e, k) returning the set of readout exponents p in PS for which its
# conclusion holds; e is the exponent written explicitly into encoding, embedding norm or
# readout, k the exponent of the kinematics (unitary, orthonormal contexts, trace rule: k = 2;
# l^k-isometries, disjoint-support contexts, power readout otherwise).

PS = (1, 2, 3, 4)
RS = (1, 3, 4)


def route_label(f):
    """(i) represents: f(r, 2) == {r} for every r in RS. (ii) kinematic-2: f(2, r) != {2} for some
    r in RS. Otherwise independent."""
    if all(f(r, 2) == {r} for r in RS):
        return 'represents'
    if any(f(2, r) != {2} for r in RS):
        return 'kinematic-2'
    return 'independent'


def route_fine_graining(e, k, sizes=(1, 2, 3)):
    """e_k -> n_k^{-1/e} sum_{j in B_k} f_j, power readout p: consistent iff n_k^{1-p/e} is constant
    in k, i.e. iff n^(e-p) is constant (raised to the power e > 0)."""
    return {p for p in PS if len({Fr(n) ** (e - p) for n in sizes}) == 1}


def route_bb1(e, k):
    """Column-sum lemma: a unit vector of the kinematics with two equal nonzero entries has
    |u_j|^k = 1/2 and sum |u_j|^p = 2 (1/2)^(p/k), which is 1 iff 2^(k-p) = 1."""
    return {p for p in PS if Fr(2) ** (k - p) == 1}


def route_dq(q):
    """A DQ model (trace rule): a rotated vector has |amplitude|^k = 1/q on q points; the power
    readout reproduces the normalized counting law iff q (1/q)^(p/k) = 1 iff q^(k-p) = 1."""
    return lambda e, k: {p for p in PS if Fr(q) ** (k - p) == 1}


# ---------- D4 ----------

def d4_label(models, instance_labels):
    """Precedence, fixed before the run:
    1. a native model that is non-monomial: nonmonomial-stochastic if its record action is
       non-negative; else exponent-other if its preserved functional forces p != 2; else
       nonmonomial-native, flagged kinematic-2 when K-hand (ii) reads kinematic-2;
    2. else, if a fitted model is non-monomial: nonmonomial-fitted-only;
    3. else, if every instance is monomial-forced: monomial-forced;
    4. else undecided."""
    nat = [m for m in models if m['origin'] == 'native' and m['record'] != 'monomial']
    if nat:
        m = nat[0]
        if m['record'] == 'nonmonomial-stochastic':
            return 'nonmonomial-stochastic'
        if m.get('forces_p') not in (None, 2):
            return 'exponent-other'
        return 'nonmonomial-native' + (' (kinematic-2)' if m['khand'] == 'kinematic-2' else '')
    if any(m['origin'] == 'fitted' and m['record'] != 'monomial' for m in models):
        return 'nonmonomial-fitted-only'
    if instance_labels and all(i == 'monomial-forced' for i in instance_labels):
        return 'monomial-forced'
    return 'undecided'
