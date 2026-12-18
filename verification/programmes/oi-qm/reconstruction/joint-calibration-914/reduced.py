"""F1-A2. Three analytical reconstructions from the F1-A arm identities."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
import sys
from typing import NamedTuple


FIELD = tuple(range(5))
PAIRS = tuple(product(FIELD, repeat=2))
BRANCHES = ("nonidentity", "identity_nonzero_m", "identity_zero_m")


def require(condition, *diagnostic):
    if not condition:
        raise RuntimeError(diagnostic)


def save(path, data):
    encoded = json.dumps(data, sort_keys=True, separators=(",", ":")) + "\n"
    with open(path, "xb") as out:
        out.write(encoded.encode("utf-8"))


def g(t):
    return t ** 3 % 5


def step(total, lag):
    return (g(total) - lag) % 5


def conjugate(offset, t):
    return g(g(t) + offset)


def permutation(values):
    return sorted(values) == list(FIELD)


class Arm(NamedTuple):
    r: int
    s: int
    h: int
    f: int
    beta: int
    L: int
    M: int
    T: int
    j: int
    gamma: int
    delta: int
    epsilon: int


def arm(start, x):
    """PROOF 1 through the delay-independent part of tick five."""
    p, q, u, v, w, z, C, d = start
    r = step(x + p, u)
    s = step(x + q, v)
    V = step(r + s, x)
    P = step(r + w, p)
    Q = step(s + z, q)
    h = step(P + C, w)
    f = step(Q + C + d, z)
    alpha = step(V + P, r)
    beta = step(V + Q, s)
    L = step(alpha + h, P)
    M = step(beta + f, Q)
    T = step(h + f, C)
    Z = step(alpha + beta, V)
    j = step(L + T, h)
    gamma = step(Z + L, alpha)
    delta = step(Z + M, beta)
    epsilon = (M + T - d) % 5
    require(epsilon == (g(beta + f) + g(h + f) - g(f + z)) % 5,
            "epsilon identity", start, x)
    require((j == f) == (s == u) and (delta == f) == (w == u),
            "arm feedback", start, x)
    return Arm(r, s, h, f, beta, L, M, T, j, gamma, delta, epsilon)


class End(NamedTuple):
    e: int
    B: int
    A: int
    H7: int


def finish(a, d, D):
    e = step(a.f + D, d)
    B = step(a.M + a.T + e, a.f)
    h2_6 = step(a.gamma + a.j, a.L)
    f2_6 = step(a.delta + B, a.M)
    R6 = step(a.j + B, a.T)
    H7 = step(h2_6 + R6, a.j)
    A = (f2_6 + R6) % 5
    require(B == step(a.epsilon + g(a.f + D), a.f)
            and (B == D) == (a.epsilon == 0), "B identity", a, d, D)
    require(H7 == step(g(a.gamma + a.j) + g(a.j + B) - g(a.h + a.j), a.j),
            "H7 identity", a, d, D)
    return End(e, B, A, H7)


def physical_control(stock):
    """Forward evaluation for the fixed physical controls, including eta(y)."""
    u, p, bH, R, bF, q, v, a1, b2, a3, b4, a5 = (t % 5 for t in stock)
    w = step(p + R, bH)
    z = step(q + R + a1, bF)
    C = step(w + z, R)
    two1 = step(a1 + a3, b2)
    four1 = step(a3 + a5, b4)
    d = step(z + two1, a1)
    three2 = step(two1 + four1, a3)
    D = step(d + three2, two1)
    eta = []
    for y in FIELD:
        Y1 = step(a5, y)
        five2 = step(four1 + Y1, a5)
        four3 = step(three2 + five2, four1)
        eta.append(step(D + four3, three2))
    return (p, q, u, v, w, z, C, d, D), (bH, bF), eta


def slots(initial_lag, t1, t3, t5, t7):
    # The opposite sector starts and remains zero. At tick 0 the lag is
    # relevant and can be nonzero. At 4 and 6 the preceding code is the lag.
    sequence = (initial_lag, 0, t1, 0, t3, 0, t5, 0, t7)
    return tuple(zip(sequence[1:], sequence[:-1]))


def readout(rows):
    """Each row has both recipients' complete histories, in H,F order."""
    require(sorted(rows) == list(PAIRS), "incomplete label support")
    for xy, histories in rows.items():
        require(len(histories) == 2, "recipients", xy)
        for history in histories:
            require(len(history) == 8 and all(len(pair) == 2 for pair in history)
                    and all(t in FIELD for pair in history for t in pair)
                    and all(history[i][1] == history[i - 1][0] for i in range(1, 8)),
                    "invalid history", xy, history)

    def prefix(target, deadline):
        groups = {}
        leak = None
        for xy in PAIRS:
            view = tuple(hist[:deadline] for hist in rows[xy])
            previous = groups.setdefault(xy[1 - target], (xy, view))
            if view != previous[1] and leak is None:
                leak = [previous[0], xy]
        return leak

    def collision(recipient, tick, target):
        seen = {}
        conflict = None
        for xy in PAIRS:
            pair = rows[xy][recipient][tick]
            previous = seen.setdefault(pair, xy)
            if xy[target] != previous[target] and conflict is None:
                conflict = [previous, xy, pair]
        return conflict

    x_leak, y_leak = prefix(0, 3), prefix(1, 7)
    archive = [collision(0, t, 0) for t in range(3, 8)]
    first = collision(1, 3, 0)
    later = collision(1, 7, 1)
    P = x_leak is None and archive[0] is None and first is None
    H = P and not any(archive)
    U = P and y_leak is None and later is None
    return dict(P=P, H=H, U=U, J=H and U, pairs=len(rows),
                x_leak=x_leak, y_leak=y_leak, H3_to_H7_collisions=archive,
                F3_collision=first, F7_collision=later)


def evaluate(cal, lags, eta):
    """Test all native arms, delay contributions and service views."""
    p, q, u, v, w, z, C, d, D = cal
    require(all(t in FIELD for t in cal) and permutation(eta), "domain", cal, eta)
    arms = [arm(cal[:-1], x) for x in FIELD]
    ends = [finish(a, d, D) for a in arms]
    require(permutation(a.h for a in arms) and permutation(a.f for a in arms)
            and permutation(b.e for b in ends), "first arrivals", cal)
    require(all((b.H7 == b.B) == (v == z) for b in ends), "archive feedback", cal)
    rows = {}
    for x, y in PAIRS:
        a, b = arms[x], ends[x]
        two5 = step(b.e + eta[y], D)
        one6 = step(b.B + two5, b.e)
        F7 = step(b.A + one6, b.B)
        rows[x, y] = (slots(lags[0], w, a.h, a.j, b.H7),
                      slots(lags[1], z, a.f, b.B, F7))
    reads = readout(rows)
    k = ends[0].A
    release = all(b.A == k and (b.e == k or b.B == D) for b in ends)
    archive = permutation(a.j for a in arms) and permutation(b.H7 for b in ends)
    require(reads["P"] and reads["y_leak"] is None and reads["U"] == release
            and reads["H"] == archive, "record equivalence", cal, reads)
    if release:
        require(all(rows[x, y][1][7][0] == step(k + eta[y], D) for x, y in PAIRS),
                "release code", cal)
    reads["release"] = release
    reads["F5_exceptions"] = [x for x in FIELD if ends[x].B != D]
    return arms, ends, rows, reads


def controls():
    results = {}
    for name, stock, expected in (
        ("U", (0,) * 12, (0,) * 9),
        ("H", (-1, 1, -1, -1, -1, 0, 0, 0, 2, 0, -2, 0),
         (1, 0, 4, 0, 1, 0, 2, 2, 0)),
    ):
        cal, lags, eta = physical_control(stock)
        require(cal == expected, "physical witness", name, cal)
        arms, ends, rows, reads = evaluate(cal, lags, eta)
        require(reads[name] and not reads["J"], "witness duties", name, reads)
        for x, y in PAIRS:
            H, F = rows[x, y]
            if name == "U":
                t = g(x)
                require(eta[y] == -g(y) % 5 and H == slots(0, 0, t, -t % 5, 0)
                        and F == slots(0, 0, t, 0, -y % 5), "U codes", x, y, H, F)
            else:
                t, r = g(x - 1), (g(x + 1) + 1) % 5
                require(H == slots(lags[0], 1, -t % 5, (4 + 3 * g(r)) % 5, r)
                        and F[3][0] == t and F[5][0] == r, "H codes", x, y, H, F)
        if name == "U":
            collisions = reads["H3_to_H7_collisions"]
            require(not any(collisions[:-1]) and collisions[-1] is not None
                    and not reads["F5_exceptions"], "U negative control", reads)
        else:
            require(reads["F7_collision"] is not None and permutation(b.B for b in ends),
                    "H negative control", reads)
        results[name] = dict(calibration=cal, eta=eta, codes_checked=True, **reads)

    valid, leak, collision = {}, {}, {}
    for x, y in PAIRS:
        H = slots(0, 0, x, x, x)
        valid[x, y] = (H, slots(0, 0, x, 0, y))
        leak[x, y] = (H, slots(0, 0, x, y, y))
        collision[x, y] = (H, slots(0, 0, x, 0, (x + y) % 5))
    lag = readout(valid)
    early = readout(leak)
    pooled = readout(collision)
    require(lag["J"], "lag-only reads", lag)
    require(early["H"] and early["y_leak"] is not None and not early["U"]
            and early["F7_collision"] is None, "prefix leak", early)
    require(pooled["H"] and not pooled["U"] and pooled["y_leak"] is None
            and pooled["F7_collision"] is not None, "pooled collision", pooled)
    results.update(lag_only=lag, prefix_leak=early, pooled_collision=pooled, passed=True)
    save("reduced-controls.json", results)


class Seed(NamedTuple):
    r: int
    s: int
    V: int
    f: int
    beta: int


def seed(p, u, x, ell):
    s = step(x, 1)
    r = step(x + p, u)
    V = step(r + s, x)
    return Seed(r, s, V, conjugate(ell, s), step(V + g(s), s))


def even(mapping):
    require(permutation(mapping), "parity domain", mapping)
    inversions = sum(mapping[i] > mapping[j] for i in FIELD for j in range(i + 1, 5))
    return inversions % 2 == 0


def repair(data):
    """Map indexed by r, never by the chronological order of the inputs."""
    r = [a.r for a in data]
    require(permutation(r) and permutation(a.f for a in data), "seed permutations", data)
    provisional = [None] * 5
    for a in data:
        provisional[a.r] = step(g(a.f) - g(a.beta + a.f), a.f)
    frequencies = [provisional.count(t) for t in FIELD]
    if sorted(frequencies) != [0, 1, 1, 1, 2]:
        return "wrong_images", None, None
    missing, doubled = frequencies.index(0), frequencies.index(2)
    choices = []
    for position in FIELD:
        if provisional[position] == doubled:
            candidate = provisional.copy()
            candidate[position] = missing
            if even(candidate):
                choices.append((tuple(candidate), r.index(position)))
    require(len(choices) == 1, "repair parity", provisional)
    mapping, star = choices[0]
    if mapping == FIELD:
        return "identity", mapping, star
    orbit = set()
    t = 0
    while t not in orbit:
        orbit.add(t)
        t = mapping[t]
    kind = "cycle" if len(orbit) == 5 else "wrong_cycle"
    return kind, mapping, star


def realize(mapping, p):
    # Each possible w fixes C-p at r=0. Demand equality on all five arguments.
    solutions = []
    for w in FIELD:
        offset = (g(mapping[0] + w) - g(w)) % 5
        if offset and all((conjugate(offset, r + w) - w) % 5 == mapping[r]
                          for r in FIELD):
            solutions.append((w, (offset + p) % 5))
    require(len(solutions) <= 1, "conjugate translation uniqueness", mapping, solutions)
    return solutions


def forced_delay(arms, star):
    """Return the necessary D or the failed necessary condition."""
    if not permutation(a.j for a in arms):
        return None, "j_repeats"
    image = {a.j: a.delta for x, a in enumerate(arms) if x != star}
    if len(set(image.values())) != 4:
        return None, "delta_repeats"
    (missing,) = set(FIELD).difference(image.values())
    image[arms[star].j] = missing
    # This completion is local. The exceptional physical delta is unchanged.
    if any(image[image[t]] != t for t in FIELD):
        return None, "not_involution"
    fixed = [t for t in FIELD if image[t] == t]
    if len(fixed) != 1:
        return None, "fixed_points"
    return (fixed[0] - 2 * arms[star].f) % 5, None


def quadratic(m, eps, rhs):
    # Q_m(t) - Q_m(t+eps) - rhs after reduction by t^5=t.
    a = -9 * m**2 * eps % 5
    b = (-6 * m * eps - 9 * m**2 * eps**2) % 5
    c = (-eps - 3 * m * eps**2 - 3 * m**2 * eps**3 - rhs) % 5
    require(a != 0, "quadratic leading coefficient", m, eps)
    roots = []
    for t in FIELD:
        value = (a * t**2 + b * t + c) % 5
        require(value == (conjugate(m, t) - conjugate(m, t + eps) - rhs) % 5,
                "quadratic expansion", m, eps, rhs, t)
        if value == 0:
            roots.append(t)
    repeated = [t for t in roots if (2 * a * t + b) % 5 == 0]
    require(len(roots) <= 2 and len(repeated) == int(len(roots) == 1),
            "root multiplicity", m, eps, rhs, roots)
    return roots


def recover_w(a, j, eps, p, D):
    """Invert the physical exceptional equation for identity repairs."""
    B = step(g(a.f + D) + eps, a.f)
    delta = step(g(a.f + B) - g(j + B), B)
    alpha = step(g(delta + a.beta) + g(a.beta + a.s) - g(a.beta + a.f), a.beta)
    w = step(g(alpha + a.r) - a.V + p, a.r)
    return w, delta


def native(cal, data, mapping, star, identity_terms):
    """Check all reconstructed candidates without short-circuit pruning."""
    p, q, u, v, w, z, C, d, D = cal
    require((q, v, z) == (0, 1, 0), "normal form", cal)
    # Take a_d1 = 0 for the initial recipient lags. Use the complete eta
    # coordinate as the second label for production. It is a permutation of
    # y independent of x, and is absent in all pre-arrival recipient slots.
    R = step(w + z, C)
    lags = step(p + R, w), step(q + R, z)
    arms, ends, _, reads = evaluate(cal, lags, FIELD)
    for x, (a, seed_x) in enumerate(zip(arms, data)):
        require((a.r, a.s, a.f, a.beta) == (seed_x.r, seed_x.s, seed_x.f, seed_x.beta)
                and a.h == mapping[a.r], "reconstructed arms", cal, x)
    support = [x for x in FIELD if arms[x].epsilon]
    require(support == [star] == reads["F5_exceptions"], "exception support", cal, star)
    fstar = arms[star].f
    regular = [x for x in FIELD if x != star]
    reflection = all(arms[x].delta == step(g(fstar + D) - g(arms[x].j + D), D)
                     for x in regular)
    physical = [(g(a.delta + b.B) + g(a.j + b.B)) % 5 == g(fstar + b.B)
                for a, b in zip(arms, ends)]
    require(reflection == all(physical[x] for x in regular), "reflection", cal)
    check_D, reason = forced_delay(arms, star)
    if reflection and permutation(a.j for a in arms):
        require(check_D == D, "reflection implies forced D", cal, reason)
    if identity_terms is not None:
        j, gamma, delta_star = identity_terms
        require(C == p and [a.j for a in arms] == j and [a.gamma for a in arms] == gamma
                and arms[star].delta == delta_star and physical[star] and ends[star].H7 == D,
                "identity inversion", cal, star)
    else:
        require(C != p and check_D == D, "nonidentity inversion", cal, reason)
    checks = {
        "v_ne_z": v != z,
        "w_ne_u": w != u,
        "epsilon_singleton": support == [star],
        "j_permutation": permutation(a.j for a in arms),
        "regular_reflection": reflection,
        "exceptional_return": physical[star],
        "H7_exception": ends[star].H7 == D,
        "H7_permutation": permutation(b.H7 for b in ends),
        "release": reads["release"],
        "P": reads["P"],
        "H": reads["H"],
        "U": reads["U"],
        "J": reads["J"],
    }
    require(all(physical) == reads["release"], "return and release agreement", cal)
    require(all(value for key, value in checks.items()
                if key not in ("release", "P", "H", "U", "J")) == reads["J"],
            "native and service agreement", cal, checks)
    return checks


class Branch:
    """One row per triple, including every path from a split quadratic."""

    def __init__(self, name):
        self.name = name
        self.trace = []
        self.repairs = Counter(wrong_images=0, wrong_cycle=0, identity=0, cycle=0)
        self.rejected = Counter()
        self.roots = Counter(none=0, repeated=0, distinct_pair=0)
        self.native_pass = Counter()
        self.native_fail = Counter()
        self.candidates = set()
        self.hits = set()

    def visit(self, triple):
        p, u, third = triple
        require(len(self.trace) == 25 * p + 5 * u + third, "triple order", triple)
        zero = self.name == "identity_zero_m"
        if zero:
            # s=g(x)-1 is bijective. beta does not use ell.
            prospective = g(u + 1)
            base = seed(p, u, prospective, 0)
            require(base.s == u, "s inverse", triple)
            ell = (g(base.beta) - g(u)) % 5
        else:
            ell = third
        data = [seed(p, u, x, ell) for x in FIELD]
        kind, mapping, star = repair(data)
        self.repairs[kind] += 1
        roots = []
        paths = []
        row = [triple, kind, star, roots, None, paths]
        self.trace.append(row)

        def reject(reason):
            row[4] = reason
            self.rejected[reason] += 1

        def test(cal, identity_terms=None):
            require(cal not in self.candidates, "duplicate path", cal)
            self.candidates.add(cal)
            checks = native(cal, data, mapping, star, identity_terms)
            for key, passed in checks.items():
                (self.native_pass if passed else self.native_fail)[key] += 1
            first = next((key for key, passed in checks.items() if not passed), None)
            paths.append([cal, first])
            if first is None:
                self.hits.add(cal)
            else:
                self.rejected[first] += 1

        if kind in ("wrong_images", "wrong_cycle"):
            return reject(kind)
        if self.name == "nonidentity":
            if kind != "cycle":
                return reject("identity")
            solutions = realize(mapping, p)
            if not solutions:
                return reject("unrealizable")
            (w, C), = solutions
            start = (p, 0, u, 1, w, 0, C, (ell - C) % 5)
            arms = [arm(start, x) for x in FIELD]
            require(all(a.h == mapping[a.r] for a in arms)
                    and [x for x in FIELD if arms[x].epsilon] == [star],
                    "nonidentity repair realization", start)
            D, failed = forced_delay(arms, star)
            if failed:
                return reject(failed)
            test(start + (D,))
            return

        if kind != "identity":
            return reject("nonidentity")
        if zero and star != prospective:
            return reject("different_star")
        # With h=r the C-p translation is trivial. j and gamma are w-free.
        C = p
        j = [step(g(a.r + a.s) - g(a.r + u) + g(a.r + a.f), a.r) for a in data]
        gamma = [a.beta for a in data]
        a = data[star]
        m = (j[star] - a.f) % 5
        require((m == 0) == (a.s == u), "identity m equivalence", triple)
        eps = (g(a.beta + a.f) + g(a.r + a.f) - g(a.f)) % 5
        require(eps != 0, "exceptional epsilon", triple, star)
        rhs = (g(gamma[star] + j[star]) - g(a.r + j[star])) % 5
        if zero:
            require(m == 0 and a.beta == a.f and rhs == -eps % 5,
                    "degenerate inversion", triple, ell)
            delays = [third]
        else:
            if m == 0:
                return reject("zero_m")
            roots.extend(quadratic(m, eps, rhs))
            self.roots[("none", "repeated", "distinct_pair")[len(roots)]] += 1
            if not roots:
                return reject("no_roots")
            delays = [step(t, a.f) for t in roots]
        for D in delays:
            w, delta = recover_w(a, j[star], eps, p, D)
            test((p, 0, u, 1, w, 0, C, (ell - C) % 5, D), (j, gamma, delta))

    def summary(self):
        visits = len(self.trace)
        paths = len(self.candidates)
        early = sum(row[4] is not None for row in self.trace)
        require(visits == 125 == sum(self.repairs.values())
                and all((row[4] is None) == bool(row[5]) for row in self.trace)
                and paths == sum(len(row[5]) for row in self.trace)
                and visits + self.roots["distinct_pair"] == early + paths
                and sum(self.rejected.values()) + len(self.hits) == early + paths,
                "branch accounting", self.name)
        totals = self.native_pass + self.native_fail
        require((not paths or totals["J"] == paths) and all(v == paths for v in totals.values()),
                "native accounting", self.name)
        return dict(name=self.name, visits=visits, repairs=self.repairs,
                    quadratic_roots=self.roots, rejected_before_candidate=early,
                    unrealizable=self.rejected["unrealizable"], candidate_paths=paths,
                    first_rejections=self.rejected, native_checks=paths,
                    native_pass=self.native_pass, native_fail=self.native_fail,
                    distinct_survivors=len(self.hits))


def expand(representatives):
    bitmap = bytearray((5**9 + 7) // 8)
    for rep in representatives:
        p, q0, u, v0, w, z0, C, d, D = rep
        require((q0, v0, z0) == (0, 1, 0) and u != w, "orbit representative", rep)
        size = 0
        for q, z, k in product(FIELD, FIELD, FIELD[1:]):
            inv = g(k)
            require(k * inv % 5 == 1, "nonzero scale", k)
            raw = ((q + p * inv) % 5, q, (k * u - z) % 5, (z + k) % 5,
                   (k * w - z) % 5, z, (q + C * inv) % 5, d * inv % 5, (z + k * D) % 5)
            index = 0
            for digit in raw:
                require(digit in FIELD, "base-five digit", raw)
                index = 5 * index + digit
            byte, bit = divmod(index, 8)
            require(not (bitmap[byte] & (1 << bit)), "orbit overlap", rep, raw)
            bitmap[byte] |= 1 << bit
            size += 1
        require(size == 100, "orbit cardinality", rep, size)
    total = sum(byte.bit_count() for byte in bitmap)
    require(total == 100 * len(representatives) and len(bitmap) == 244141
            and bitmap[-1] >> (5**9 % 8) == 0, "bitmap encoding", total)
    with open("expanded.bin", "xb") as out:
        require(out.write(bitmap) == len(bitmap), "short bitmap write")
    return dict(orbit_size=100, expanded=total, expanded_sha256=sha256(bitmap).hexdigest())


def production():
    branches = [Branch(name) for name in BRANCHES]
    summaries = []
    hits = set()
    candidates = set()
    for branch in branches:
        for triple in product(FIELD, repeat=3):
            try:
                branch.visit(triple)
            except Exception as problem:
                problem.add_note(f"branch={branch.name} triple={triple}")
                raise
        summaries.append(branch.summary())
        require(candidates.isdisjoint(branch.candidates) and hits.isdisjoint(branch.hits),
                "branches overlap", branch.name, sorted(candidates & branch.candidates))
        candidates.update(branch.candidates)
        hits.update(branch.hits)
    representatives = sorted(hits)
    visits = [s["visits"] for s in summaries]
    before = sum(s["distinct_survivors"] for s in summaries)
    require(visits == [125] * 3 and before == len(representatives),
            "branch union", visits, before)
    save("trace.json", dict(
        columns=["triple", "repair", "x_star", "lambda_roots", "early_rejection", "paths"],
        path_columns=["calibration", "first_rejection"],
        branches={branch.name: branch.trace for branch in branches}))
    save("reduced.json", dict(visits=visits, branches=summaries, representatives=representatives,
                              candidate_overlap=sum(len(b.candidates) for b in branches)
                              - len(candidates),
                              before_deduplication=before, distinct=len(representatives),
                              survivor_overlap=before - len(representatives),
                              **expand(representatives)))


if __name__ == "__main__":
    if sys.argv[1:] == ["controls"]:
        controls()
    elif sys.argv[1:] == ["production"]:
        production()
    else:
        raise SystemExit("usage: reduced.py controls|production")
