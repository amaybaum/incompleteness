"""Reconstruct the E example from the stated phase changes and reporter rules."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from time import process_time, monotonic

cpu0, wall0 = process_time(), monotonic()
ticks, length, states, exceptional = 771, 128, 64, 3
m = 6_400_000
rate = Q(1, m)
epsilon = Q(1, 100_000)
cycle = '0010010001001110011111110011100100010111001001001100010110001001'
assert len(cycle) == states
original = ((104,49),(217,16))
alternate = ((434,43),(547,15),(666,52))
splice_at = 331


def word(phases, toggle=None):
    # Read contiguous blocks directly from the rotated repeated motif.
    events = ((0,0),) + phases + ((ticks,0),)
    assert len(set(t for t,_ in phases) | ({toggle} if toggle is not None else set())) <= exceptional
    bits = []
    tape = cycle*(2+ticks//states)
    for (start, shift), (stop, _) in zip(events, events[1:]):
        bits.extend(int(x) for x in tape[start+shift:stop+shift])
    if toggle is not None:
        bits[toggle] ^= 1
    assert len(bits) == ticks
    return tuple(bits)


def all_distances(bits):
    whole = sum(v << i for i,v in enumerate(bits))
    windows = [(whole >> i) % (1 << length) for i in range(ticks-length+1)]
    counts = Counter()
    minimum = length+1
    witness = []
    for a,b in combinations(range(len(windows)),2):
        distance = (windows[a] ^ windows[b]).bit_count()
        counts[distance] += 1
        if distance < minimum:
            minimum = distance
            witness = []
        if distance == minimum:
            witness.append((a,b))
    assert sum(counts.values()) == comb(len(windows),2) == 207046
    for a,b in witness:
        assert sum(x != y for x,y in zip(bits[a:a+length],bits[b:b+length])) == minimum
    return minimum, witness, sum(counts.values())


A, B = word(original), word(alternate)
D = tuple(i for i,(x,y) in enumerate(zip(A,B)) if x != y and i < splice_at)
first = D[0]
assert len(D) == 129 and first == 105
record = A[:splice_at] + B[splice_at:]
minimum, witness, pairs = all_distances(record)
assert minimum == 9
print('first difference / difference count / t=217 included', first, len(D), 217 in D)
print('all pairs / minimum / number of minimizers / first witnesses', pairs, minimum, len(witness), witness[:5])

# Schedules are genuinely distinct even though the deterministic rule is common.
weights = {B:Q(1,257)}
weights.update({word(original,i):Q(2,257) for i in D[1:]})
assert len(weights)==129 and sum(weights.values()) == 1
assert all((x[first] == B[first]) == (x==B) for x in weights)
assert len(set(A[:first]))==2 and all(x[:first] == A[:first] for x in weights)
unusual = {t:rate*(1-1/(2*(1-rate)**(j-1))) for j,t in enumerate(D) if j}
assert all(0<p<rate for p in unusual.values())


def on_reference_prefix(x,t):
    # On a displayed prefix A[:t] only the past marker and the current true bit
    # are needed to choose this hazard once the allowed-prefix gate has passed.
    if t not in unusual or x[t] != B[t]:
        return rate
    if x[first] == B[first]:
        return Q(1)
    return unusual[t]


def likelihood(x,prefix):
    w = weights[x]
    on_A = True
    for t, y in enumerate(prefix):
        f = on_reference_prefix(x,t) if on_A else rate
        w *= f if x[t] != y else 1-f
        on_A = on_A and y == A[t]
    return w


groups=0
balanced=0
for t in range(splice_at):
    for v in (0,1):
        schedules = [x for x in weights if x[t]==v]
        if not schedules:
            continue
        groups += 1
        if not any(on_reference_prefix(x,t) != rate for x in schedules):
            continue
        assert schedules == [B,word(original,t)]
        # Compute likelihoods from scratch rather than iterating an array of masses.
        mass = [likelihood(x,A[:t]) for x in schedules]
        assert min(mass)>0
        mixture = sum(on_reference_prefix(x,t)*p for x,p in zip(schedules,mass))/sum(mass)
        assert mixture == rate
        assert on_reference_prefix(B,t) == 1
        assert mass[0]/mass[1] == rate/(2*(1-rate)**D.index(t))
        balanced += 1
assert groups==460 and balanced==128
print('reachable time/current-bit contexts along A / nonconstant hazards exactly balanced', groups, balanced)
# Off this displayed-prefix path and at t >= splice_at, the rule always uses rate.
assert all(on_reference_prefix(x,t)==rate for t in range(splice_at,ticks) for x in weights)
mass = likelihood(B,record)
assert mass == Q(1,257)*rate*(1-rate)**642 > Q(607,10**12)
# (1-1/m)^m > 1/4 follows from ln(1+1/(m-1)) <= 1/(m-1)
# and 2 ln 2 > 4/3. No evaluation of a multi-millionth power is needed.
assert Q(m,m-1)<Q(4,3)
assert mass/4 > Q(15,10**11)
print('mass contributed by B / conservative lower bound including calibration', float(mass), float(mass/4))
print('ordinary hazard / largest hidden conditional hazard', float(rate), 1)
n_windows=ticks-length+1
clean=n_windows-exceptional*length
necessary=((clean-states)*5+length-1)//length
assert clean==260 and necessary==8
for j in (5,necessary):
    q=comb(ticks,j)*epsilon**j
    print('full-conditioning null upper for', j,'flips',float(q))
print('ratio of witness mass to five-flip upper',float(mass/(comb(ticks,5)*epsilon**5)))
power=comb(n_windows,2)*comb(length,8)*Q(55,100)**120
assert power<Q(207,10**16)
print('power miss bound',float(power))
print('elapsed and CPU seconds',monotonic()-wall0,process_time()-cpu0)
