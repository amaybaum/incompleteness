"""Exact checks for C. Run with Python 3, with assertions enabled."""
from fractions import Fraction as Q
from itertools import product, permutations
import json

if not __debug__:
    raise RuntimeError("Enable assertions")
c, s, eta = Q(3, 5), Q(4, 5), Q(4, 5)
ports = (1, -1)
events = (1, -1, "F")
phases = {"1": (1, 0), "-1": (-1, 0), "i": (0, 1), "-i": (0, -1)}
masks = ((1, 1), (1, 0), (0, 1), (0, 0))
modes = ("pass", "mark", "undo")
axes = ("X", "Y", "Z", "E")
origin = (Q(1), Q(0), Q(0), Q(1))
empty = (Q(0),)*4

# CP branch propagation in unnormalized (mass,X,Y,Z) moments.
def scale(k, u):
    return tuple(k*v for v in u)

def add(*rows):
    return tuple(map(sum, zip(*rows)))

def update(old, cmd):
    (a, b), mode, phase, sign = cmd
    h, j = phases[phase]
    r, t = (c, s) if mode == "mark" else (Q(1), Q(0))
    m, X, Y, Z = old
    raw = {}
    for x in ports:
        e = x*sign*b
        # 2K = P I + Qrot (-iY), P=a+e*z*r and Qrot=e*z*t.
        total = a + b + 2*a*e*r*h
        diff = total - 2*b*t*t
        re = 2*t*(a*e*h + b*r)
        im = 2*a*e*j*t
        raw[x] = scale(Q(1, 4), (total*m+im*Y, diff*X+re*Z,
                                 total*Y+im*m, diff*Z-re*X))
    out = {x: scale(eta, raw[x]) for x in ports}
    out["F"] = add(scale(Q(2-a-b, 2), old),
                   scale(1-eta, add(*raw.values())))
    assert sum(v[0] for v in out.values()) == m
    for w, u, v, q in out.values():
        assert w >= 0 and u*u+v*v+q*q <= w*w
    return out

def read(row, axis, t):
    m, X, Y, Z = row
    moment = {"X": X, "Y": Y, "Z": Z, "E": s*X+c*Z}[axis]
    return (m+t*moment)*Q(1, 2)

# Independent, positive ensemble of unnormalized real quadratures
# (Re u, Im u, Re v, Im v). Each entry is (weight, field).
wave0 = [(Q(1), (Q(1), Q(0), Q(0), Q(0)))]

def rotate(w, r, t):
    u, v, g, k = w
    return r*u-t*g, r*v-t*k, t*u+r*g, t*v+r*k

def phase_shift(w, h, j):
    u, v, g, k = w
    return h*u-j*v, h*v+j*u, h*g-j*k, h*k+j*g

def propagate(ens, cmd, common=1):
    (a, b), mode, phase, sign = cmd
    out = {e: [] for e in events}
    for weight, w in ens:
        if a+b < 2:
            out["F"].append((weight*Q(2-a-b, 2), w))
        upper = scale(a, w)
        lower = scale(b, w)
        if mode != "pass":
            lower = rotate(lower, c, s)
        if mode == "undo":
            lower = rotate(lower, c, -s)
        lower = phase_shift(lower, *phases[phase])
        for x in ports:
            port = scale(Q(common, 2), add(upper, scale(x*sign, lower)))
            out[x].append((weight*eta, port))
            out["F"].append((weight*(1-eta), port))
    return out

def norm(w):
    return sum(t*t for t in w)

def probe(ens, axis, t):
    ans = Q(0)
    for weight, (u, v, g, k) in ens:
        if axis == "Z":
            value = norm((u, v) if t == 1 else (g, k))
        elif axis == "X":
            value = norm((u+t*g, v+t*k))*Q(1, 2)
        elif axis == "Y":
            value = norm((u+t*k, v-t*g))*Q(1, 2)
        elif axis == "E":
            value = norm((u+t*(c*u+s*g), v+t*(c*v+s*k)))/(2*(1+t*c))
        else:
            raise ValueError(axis)
        ans += weight*value
    return ans

def check(row, ens):
    assert row[0] == sum(w*norm(v) for w, v in ens)
    for axis in axes:
        positive = probe(ens, axis, 1)
        negative = probe(ens, axis, -1)
        assert positive == read(row, axis, 1)
        assert negative == read(row, axis, -1)
        assert positive+negative == row[0] and min(positive, negative) >= 0

def cmd(phase="1", mode="mark", sign=1, mask=(1, 1)):
    return mask, mode, phase, sign

def rates(dist):
    return {str(k): v[0] for k, v in dist.items()}

# Origin, contact, one-arm counts. Bypassed contact fixes constructive phase.
assert c*c+s*s == 1
assert rates(update(origin, cmd(mode="pass"))) == {"1": eta, "-1": 0, "F": 1-eta}
for mask in masks[1:3]:
    assert rates(update(origin, cmd(mask=mask))) == {
        "1": eta/4, "-1": eta/4, "F": 1-eta/2}
lit = update(origin, cmd(mask=(0, 1)))[1]
assert lit == scale(eta/4, (1, 2*c*s, 0, c*c-s*s))
cal = update(origin, cmd())
assert rates(cal) == {"1": Q(16, 25), "-1": Q(4, 25), "F": 1-eta}
assert update(origin, cmd(sign=-1))[1] == cal[-1]

# Mathematical spectator control on a Bell input, in marker-first order.
# The output vector below omits the common 1/sqrt(2) until the outer product.
def bell_output(sign):
    v = scale(sign, (c, -s, s, c))
    return tuple(tuple(x*y/2 for y in v) for x in v)

assert bell_output(1) == bell_output(-1)
assert sum(row[k] for k, row in enumerate(bell_output(1))) == 1

# Withheld tests, no fitted values.
first = update(origin, cmd("i"))
second = {str(e): update(row, cmd("i")) for e, row in first.items()}
assert first[1][0] == first[-1][0] == eta/2
assert read(first["F"], "X", 1) == Q(37, 250)
assert read(first[1], "Y", 1) == Q(9, 25)
assert read(first[1], "Y", -1) == Q(1, 25)
for x in ports:
    assert read(cal[x], "Y", 1) == read(cal[x], "Y", -1)
    assert read(first[x], "Y", 1) == read(first[-x], "Y", -1)
assert second["1"][1][0] == Q(164, 625)
assert second["1"][-1][0] == Q(36, 625)
after_flip = second["1"][-1]
assert after_flip == scale(Q(36, 625), (1, 2*c*s, 0, c*c-s*s))
assert read(after_flip, "X", 1) == Q(882, 15625)
assert update(first[1], cmd("-i"))[1] == after_flip
assert sum(second[str(e)][e][0] for e in ports) == Q(328, 625)
assert sum(v[0] for u in second.values() for v in u.values()) == 1

# Posterior rank, with command and history labels factored out.
def unit(p):
    assert p[0] > 0
    return scale(1/p[0], p)

def determinant(rows):
    result = 0
    for perm in permutations(range(len(rows))):
        val = 1
        for i, j in enumerate(perm):
            val *= (-1)**sum(k > j for k in perm[:i])*rows[i][j]
        result += val
    return result

rank_witness = determinant([origin, unit(cal[1]), unit(cal[-1]), unit(first[1])])
assert rank_witness != 0

# Full single-slot grid and a prespecified subset of continuations.
n1 = n2 = 0
for settings in product(masks, modes, phases, ports):
    result = update(origin, settings)
    waves = propagate(wave0, settings)
    global_sign = propagate(wave0, settings, common=-1)
    neg = update(origin, (*settings[:-1], -settings[-1]))
    for e, p in result.items():
        check(p, waves[e])
        check(p, global_sign[e])
        assert p == neg[-e if e != "F" else e]
    if settings[1] == "undo":
        assert result == update(origin, (settings[0], "pass", *settings[2:]))
    n1 += 1
    if settings[0] == (1, 1) and settings[-1] == 1:
        for phase in phases:
            continuation = cmd(phase)
            for e, p in result.items():
                result2 = update(p, continuation)
                waves2 = propagate(waves[e], continuation)
                for f, q in result2.items():
                    check(q, waves2[f])
                # Mass and Y alone predict all path-only continuations here.
                small = update((p[0], 0, p[2], 0), continuation)
                assert all((u[0], u[2]) == (small[f][0], small[f][2])
                           for f, u in result2.items())
                n2 += 1

# Recover port contrasts from individual-arm weights and the two phase contrasts.
def contrast_test(row, mode):
    for axis, t in product(axes, ports):
        def arm_read(mask, phase="1", port=1):
            return read(update(row, cmd(phase, mode, mask=mask))[port], axis, t)
        direct = arm_read((1, 0))+arm_read((0, 1))
        real = arm_read((1, 1))-direct
        minus_imag = arm_read((1, 1), "i")-direct
        for phase, (h, j) in phases.items():
            for x in ports:
                assert arm_read((1, 1), phase, x) == direct+x*(h*real+j*minus_imag)

for row, mode in product((origin, *first.values()), modes):
    contrast_test(row, mode)

# The terminal real sort groups sum back to each port and no-click.
for phase, (h, j) in phases.items():
    branch = update(origin, cmd(phase))
    for t in ports:
        for x in ports:
            assert read(branch[x], "E", t) == eta*(1+t*c)*(1+x*t*h)/4
        assert read(branch["F"], "E", t) == (1-eta)*(1+t*c)/2

# Follow-up. Insert the X resolution at a marker cut between R and its inverse.
# Each summand is an amplitude vector. Squaring before addition would dephase.
def x_component(w, t):
    a, b, d, e = w
    return scale(Q(1, 2), (a+t*d, b+t*e, d+t*a, e+t*b))

for phase in phases:
    for wgt, w in propagate(wave0, cmd(phase))["F"]+wave0:
        mid = rotate(w, c, s)
        terms = [rotate(x_component(mid, t), c, -s) for t in ports]
        assert add(*terms) == w
parts = [x_component(rotate(wave0[0][1], c, s), t) for t in ports]
mid_wrong = sum(norm(u[:2]) for u in parts)
wrong = sum(norm(rotate(u, c, -s)[:2]) for u in parts)
assert mid_wrong == Q(1, 2) and wrong == Q(1201, 1250)

# A reference bit holds the earlier click or its complement, with a common
# failure flag. Ignoring the bit gives the same retained state.
reference_joint = {}
for rel in ports:
    labelled = {rel*x: first[x] for x in ports}
    assert add(*labelled.values()) == add(first[1], first[-1])
    assert labelled[1][0] == eta/2
    reference_joint[rel] = read(labelled[1], "Y", 1)
assert reference_joint == {1: Q(9, 25), -1: Q(1, 25)}

# Filter H. F keeps the marker. A reported click terminates preparation.
# The discarded micro-counter x remains a block label for loss.
def filter_h(sign):
    d = update(origin, cmd("i", sign=sign))
    micro = {x: scale((1-eta)/eta, d[x]) for x in ports}
    assert add(*micro.values()) == d["F"]
    return rates(d), d["F"], read(micro[1], "Y", 1)

hp, hm = filter_h(1), filter_h(-1)
assert hp[:2] == hm[:2] and hp[2] == Q(9, 100) and hm[2] == Q(1, 100)
assert read(update(origin, cmd("i", "pass"))["F"], "X", 1) == Q(1, 10)
for settings in product(masks, modes, phases, ports):
    assert update(hp[1], settings) == update(hm[1], settings)
recurring = {sgn: update(hp[1], cmd(sign=sgn))[1][0] for sgn in ports}
assert recurring == {1: Q(16, 125), -1: Q(4, 125)}
rejected = {sgn: update(update(origin, cmd("i", sign=sgn))[1], cmd("i"))[1][0]
            for sgn in ports}
assert rejected == {1: Q(164, 625), -1: Q(36, 625)}
fresh_equal = sum(first[x][0]**2 for x in ports)
assert fresh_equal == Q(200, 625)

output = {
    "order": ["mass", "X", "Y", "Z"],
    "settings_checked": n1,
    "conditional_second_maps_checked": n2,
    "one_arm": rates(update(origin, cmd(mask=(0, 1)))),
    "origin_marked": cal,
    "i_marked": first,
    "i_then_i": {e: rates(u) for e, u in second.items()},
    "i_then_minus_i": {str(e): rates(update(v, cmd("-i"))) for e, v in first.items()},
    "plus_minus_Xplus": read(after_flip, "X", 1),
    "i_failure_Xplus": read(first["F"], "X", 1),
    "posterior_determinant": rank_witness,
    "spectator_plus_and_Yplus": reference_joint,
    "filter_H_hidden_plus_and_Yplus": {1: hp[2], -1: hm[2]},
    "recurring_sign_F_then_plus": recurring,
    "continuing_after_plus_then_plus": rejected,
    "fresh_equal_clicks": fresh_equal,
    "dephased_intermediate_Zplus": mid_wrong,
    "dephased_then_inverse_Zplus": wrong,
    "status": "assertions passed"
}
print(json.dumps(output, default=str, indent=2))
