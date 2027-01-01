"""Depth A. Whole-period binary coefficient checks and exact local trial counts."""
from collections import Counter
from itertools import product
from fractions import Fraction
import json

assert __debug__
N = 12
I = tuple(1 << i for i in range(24))
X, W, Y = I[0], I[1], I[12]
E = [i for i in range(24) if i % N]
direct = X | I[11] | sum(I[12:23])
V = direct | W


def step(s):
    return tuple(s[(j-1)%N] ^ s[(j+1)%N] ^ s[j+N] for j in range(N)) + s[:N]


def z(s, j):
    return s[(j-1)%N] ^ s[(j+1)%N]


def site(s, j):
    return s[j], s[j+N]


def span(rows):
    piv = {}
    for a in rows:
        while a:
            i = a.bit_length()
            if i not in piv:
                piv[i] = a
                break
            a ^= piv[i]
    return len(piv)


def sees(r,k):
    return span(r+[k]) == span(r)


def label(j):
    return ('q' if j < 12 else 'p')+str(j%12)


def response(t, change):
    return sum(I[j] for j, a in enumerate(ts[t]) if (a & change).bit_count()%2)


def advance(s, n):
    for _ in range(n):
        s = step(s)
    return s


def replace(s, q, p):
    return (q,)+s[1:N]+(p,)+s[N+1:]


ts = [advance(I,t) for t in range(13)]
assert ts[12] == I and I not in ts[1:12]
out = {}


def phase_table(f, name, targets):
    rows = [tuple(a & f for a in r) for r in ts[:12]]
    out[name] = {}
    for k, sym in targets:
        slots = [(t, label(j)) for t,r in enumerate(rows) for j in E if r[j]==k]
        pairs = [(t,j) for t,r in enumerate(rows) for j in range(1,N)
                 if sees(list(site(r,j)),k)]
        assert pairs == [(t,int(j[1:])) for t,j in slots]
        net = [(t,j) for t,r in enumerate(rows) for j in range(1,N) if z(r,j)==k]
        logged = [j for j in range(1,N) if sees([r[j] for r in rows],k)]
        assert all(span(list(site(rows[3],j))+[k]) == 3 for j in range(1,N))
        # Uniform unannounced phase. A local pair can give a Bayesian score
        # below the clocked one. Sum joint fibre weights for each observed pair.
        best = Fraction(0)
        for j in range(1,N):
            m = Counter()
            for r in rows:
                q,p = site(r,j)
                assert span([q,p]) == 2 or not sees([q,p],k)
                for a,b,u in product(range(2), repeat=3):
                    data = [q,p,k]
                    rhs = [a,b,u]
                    rk = span(data)
                    if rk == span([s+(v<<24) for s,v in zip(data,rhs)]):
                        m[a,b,u] += Fraction(1,12*(1<<rk))
            assert sum(m.values())==1
            best=max(best,sum(max(m[a,b,u] for u in range(2)) for a,b in product(range(2),repeat=2)))
        assert best == (Fraction(1,2) if k==Y else Fraction(13,24))
        out[name][sym] = dict(slots=slots, pair_sites=pairs, net_inputs=net,
                              clocked_single_site_traces=logged, uniform_hidden_phase_best_pair=str(best))


phase_table(direct,'direct',[(X,'X'),(Y,'Y')])
phase_table(V,'V',[(X,'X'),(Y,'Y'),(W,'w')])

# A slot equal to w on a family preserving the entire direct success set
# must vanish identically on that set. V* ties p11 to q1 on failed starts.
zero = [(t,label(j)) for t,r in enumerate(ts) if 2<=t<12 for j in E if not (r[j]&direct)]
assert zero == [(11,'q11')]
assert ts[11][11] == I[23]
corr = list(I)
corr[23] = W
corr = tuple(a & V for a in corr)
out['same_success_alternative'] = {
    'zeros_on_direct_t2_to_t11':zero,
    'q1_p11_tied_slots_t2_to_t13':[(t,label(j)) for t in range(2,14)
                                   for j,v in enumerate(advance(corr,t)) if j in E and v==W]}

# Receiver row identities and the activated transition table.
U = sum(I[j+N] for j in (1,3,5,7,9))
H = U ^ I[13]
B = I[11] ^ Y ^ sum(I[j+N] for j in (4,6,8,10))
for j, target, outrow in [(5,X,U),(7,X,H),(8,W,B)]:
    assert z(ts[6],j)&V == target
    assert ts[6][j+12]&V == target ^ outrow
    assert ts[7][j]&V == outrow
    for r in (ts[6],ts[7]):
        assert span([v&V for v in site(r,j)]+[target]) == 3

# Only a one-off replacement of site zero at tick 2. a, b denote XOR changes.
a,b = 1<<24, 1<<25
r2 = replace(ts[2],ts[2][0]^a,ts[2][12]^b)
r6 = advance(r2,4)
for j,d in ((5,a),(7,a),(8,b)):
    assert z(r6,j)^z(ts[6],j) == d and r6[j+N]==ts[6][j+N]
    assert step(r6)[j]^ts[7][j] == d
assert all(site(r6,j)==site(ts[6],j) for j in (5,6,7))
assert ts[2][0]&V == X^I[13] and ts[2][12]&V == W^Y^I[11]
# Conditional failure shift d changes w and reaches only the source p at 2.
# Replacing that slot by a fixed value annihilates d for all future times.
d = W ^ I[11] ^ Y ^ I[14] ^ I[22]
assert not (d & ~V) and response(2,d)==I[12]
# Same local state at 6 and opposite next currents on genuinely allowed starts.
for j,change in ((5,X^I[13]),(7,X^I[15]),(8,d)):
    assert not (change & ~V)
    assert not (response(6,change)&(I[j]|I[12+j]))
    assert response(7,change)&I[j]
constant_cut = replace(ts[2],a,b)
constant_frames = [advance(constant_cut,t) for t in range(13)]
assert constant_frames[-1] == constant_cut
assert all((r&d).bit_count()%2==0 for state in constant_frames for r in state)
assert (z(constant_frames[4],8) & V) == Y ^ I[11]
assert z(constant_frames[4],8) & (a|b) == b
assert all(z(constant_frames[4],j)&(V|a|b) == I[13]^a for j in (5,7))
assert all(constant_frames[t-2][j]&(V|a|b) == expected
           for t,j,expected in ((2,23,X),(11,1,X^a),(12,13,X^a),(13,11,X)))
out['common_clamp'] = {
    'w_shift_at_2_before_clamp':[label(i) for i in range(24) if response(2,d)&I[i]],
    'w_shift_nonzero_rows_over_12_phases':sum((r&d).bit_count()%2
        for state in constant_frames[:12] for r in state),
    'X_slots_t2_to_t13_up_to_public_offset':[(2+t,label(i)) for t,r in enumerate(constant_frames[:12])
                                            for i in E if r[i]&V==X]}

# If clamped again, use c for total deviation in q0 *at 3* from free
# evolution. Other changes after 2 do not reach the specified outputs.
c = 1<<26
again = replace(step(r2),ts[3][0]^c,1<<27)
for t in (4,5):
    again = replace(step(again),1<<(2*t+20),1<<(2*t+21))
again = step(again)
for j,d in ((5,a),(7,a),(8,c)):
    assert z(again,j)^z(ts[6],j) == d and again[j+N]==ts[6][j+N]
assert all(site(again,j)==site(ts[6],j) for j in (5,6,7))

# Exhaustively read both old and new local pair. The interventions
# are distinct tests, never interpreted as selectable native operations.
tables = {j:Counter() for j in (5,7,8)}
clamp = {(i,h):Counter() for i,h in product(range(2), repeat=2)}
for start in range(1<<14):
    v = tuple((start>>j)&1 for j in range(14))
    s=(v[0],v[1])+(0,)*9+v[2:]+(0,)
    x,w=s[:2]
    v2=advance(s,2)
    v6=advance(v2,4)
    v7=step(v6)
    for j,u in ((5,x),(7,x),(8,w)):
        q,p=site(v6,j)
        qp,pp=site(v7,j)
        assert pp==q and qp==p^u
        tables[j][w,q,p,qp,pp]+=1
    assert v6[6]^v6[17]==x and v6[7]^v6[18]==s[12]^w
    for h,k in clamp:
        changed=advance(replace(v2,h,k),4)
        assert all(site(changed,j)==site(v6,j) for j in (5,6,7))
        assert z(changed,5)==z(changed,7)==s[13]^h
        assert z(changed,8)==s[11]^s[12]^k
        clamp[h,k][w,int(z(changed,5)==x),int(z(changed,8)==w)]+=1
assert all(len(t)==8 and set(t.values())=={2048} for t in clamp.values())
assert all(len(tables[j])==16 and set(tables[j].values())=={1024} for j in (5,7))
assert len(tables[8])==8 and set(tables[8].values())=={2048}
out['V_w_oldqp_newqp_by_site'] = {j:{''.join(map(str,k)):n for k,n in sorted(tab.items())}
                                for j,tab in tables.items()}
out['each_clamp_counts_w_Xhit_whit'] = {''.join(map(str,command)):
    {''.join(map(str,row)):count for row,count in sorted(tab.items())} for command,tab in clamp.items()}

# Block perturbation and survival of two tests for bypass.
block = sum(I[k] for k in (8,9,10,20,21,22))
through = response(3,X)&block
assert through==I[9]^I[22]
assert response(3,through)==I[6]^I[19]
assert response(6,X)^response(4,X)==I[17]^I[19]
out['X_flip_path'] = {'only_block_t3':[label(i) for i in range(24) if through&I[i]],
                      'its_t6_effect':[label(i) for i in range(24) if response(3,through)&I[i]],
                      'shared_clamp_t6_effect':[label(i) for i in range(24)
                                                if (response(6,X)^response(4,X))&I[i]]}

# Retrospective new stock. Only two extra parity constraints, no new gate.
m = I[19]^I[21]
n = I[13]^I[17]
assert ts[3][9]&direct == X^m and z(ts[4],9)&direct == n
assert ts[5][9]&direct == X^m^n
assert (ts[6][7]^ts[6][18])&direct == Y
needed3 = {k: (ts[3][k]&direct)^X for k in E if block&I[k] and ts[3][k]&X}
needed6 = {k: (ts[6][k]&direct)^X for k in E if block&I[k] and ts[6][k]&X}
assert all(span([d,e])==2 for d in needed3.values() for e in needed6.values())
assert needed6[21]==m^n
assert response(3,I[9])&I[21] and response(3,I[22])&I[21]
assert (r6[21]^ts[6][21])==a
assert ts[7][9]&direct == X^m^n and ts[8][21]&direct==X^m^n
assert z(ts[6],9)&direct==0
out['extra_parity_X_repair'] = {
    't3_candidates':[label(i) for i in needed3],
    't6_candidates':[label(i) for i in needed6],
    'q9_p9_exact_times_after_two_constraints':[(t,label(j)) for t,r in enumerate(ts[:12])
                                               for j in (9,21) if sees([m,n],(r[j]&direct)^X)]}

# A load-enable truth table is not one affine physical output.
truth = list(product(range(2),repeat=3))
best = max(sum((k^a*r^b*h^c*d)==(d if r else h) for r,h,d in truth)
           for k,a,b,c in product(range(2),repeat=4))
assert best == 6
out['load_selector_best_affine_hits_of_8'] = best
print(json.dumps(out,indent=2,sort_keys=True))
