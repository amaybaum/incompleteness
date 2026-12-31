"""Independent schedule and collision controls updated to use the corrected B table.
Uses B's packet table, not the joint driver's timing, transport, or assertions.
Python standard library. No writes.
"""
from itertools import product
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise SystemExit("Assertions required")
B = run_path(str(Path(__file__).parent / 'B' / 'check.py'))
step, collision = B['step'], B['collision']
O = ()
bits = (0, 1)
maybe = (0, 1, None)
roles = 'LMR'


def closure():
    # One conservative alphabet completion. Use a common packet alphabet for
    # both directions and allow unused combinations of declared bit fields.
    T = {(t,) for t in ('raw', 'source', 'tail', 'syncing', 'off')}
    T |= set(product(('ask', 'wait'), roles))
    T |= set(product(('start', 'guard'), roles, bits, bits))
    T |= set(product(('drain',), bits, bits))
    T |= set(product(('reader',), bits, bits, bits, maybe, maybe))
    T |= set(product(('middle',), bits, bits, bits, bits, maybe, maybe))
    P = {O, ('L',), ('R',), ('yes',)}
    P |= set(product(('gas',), bits, bits))
    P |= set(product(('data',), bits, bits, maybe))
    P |= set(product(('command', 'sync', 'seed'), bits))
    assert (len(T), len(P)) == (255, 26)

    def guarded(x):
        # All current token, packet and b fields in this test are valid.
        w = x[-1]
        if w and not (len(w) == 3 and w[0] in T and w[1] in P and w[2] in P):
            return x
        return collision(x)

    count = 0
    for a,p,m,q in product(T,P,P,range(8)):
        x = (a, ('raw',), p, m, q, O)
        y = guarded(x)
        assert y[0] in T and y[2] in P and y[3] in P
        assert y[1] == x[1] and y[4] == q and y[5] == (a,p,m)
        assert guarded(y) == x
        count += 1
    # Restrict any reverse transition to valid nonempty old tokens.
    malformed = (('off',), O, O, O, 0, (O,O,O))
    assert guarded(malformed) == malformed
    print("token and packet counts, checked forward/reverse pairs",len(T),len(P),count)


def advance(state, q):
    out = tuple(step(d, gas) for d,gas in zip(state,q))
    # Same spacing class every two ticks. No input packets from beyond the line.
    after = tuple((r[0],out[i-1][1] if i else O,out[i+1][2] if i+1 < len(out) else O)
                  for i,r in enumerate(out))
    return out,after


def formation():
    count = 0
    for start in product(range(4),repeat=7):
        state = ((('raw',),O,O),)*7
        for row in (start,(0,)*7,(0,)*7):
            _, state = advance(state,row)
        word = ''.join('LMMR'[q] for q in start)
        wanted = [('off',)]*7
        for i in range(5):
            if word[i:i+3] == 'LMR':
                wanted[i:i+3] = [('start',r,0,0) for r in roles]
                count += i == 2
        assert state == tuple((tok,O,O) for tok in wanted)
    assert count == 4**7 // 32
    print("seven-site formation inputs, successes at center",4**7,count)


class Tap:
    def __init__(self,q):
        self.q, self.used = q,[]
    def __rshift__(self,i):
        self.used.append(i)
        return self.q >> i
    def __and__(self,v):
        assert v == 3
        self.used.extend((0,1))
        return self.q & 3


def timeline(n1,n2,h,r1,r2,a0,g1,g2,c):
    # Infinite-profile samples at x=y=z=0 for M. Offsets -2,0,2 for L,M,R.
    # No mod or wrap. Pick the other free values deterministically.
    first, second = 3,3+n1+6
    end = second+n2+6
    index = 2*(first+n1+3)
    b = {j: (j*j+17*j+3).bit_count() & 1 for j in range(-2,2*end+4)}
    b.update({-2:0,0:g2,2:1,4:a0,6:h,8:r1,index:c,2*second+2:r2})
    gas = [[b[2*t+y] | ((((7*t+13*y)**2+3).bit_count() % 4)<<1)
            for y in (-2,0,2)] for t in range(end)]
    gas[0] = [0, 1 if b[0] else 2, 3]
    predicted = [None]*end
    expected_taps = [[[],[],[]] for _ in range(end)]
    expected_taps[0] = [[0,1]]*3
    old = h
    for k, tau, n, rinit, g in [(0,first,n1,r1,g1),(1,second,n2,r2,g2)]:
        change = lambda j: rinit ^ (j == n)
        # R_0 from R, R_1 from M, R_(j+2) from L_j.
        gas[tau][1] = (gas[tau][1]&1) | (g<<1) | (change(1)<<2)
        for j in range(n+4):
            gas[tau+j][0] = (gas[tau+j][0]&5) | (change(j+2)<<1)
        a = [b[2*(tau+j-1)] for j in range(n+4)]
        ell = [(gas[tau+j][0]>>1)&1 for j in range(n+4)]
        R = [b[2*(tau+1)],gas[tau][1]>>2] + ell
        assert next(i for i in range(1,n+1) if R[i] != R[i-1]) == n
        if k == 0:
            assert (a[0],a[1],a[2]) == (a0,h,rinit)
            assert gas[tau-1][2]&1 == h
            assert gas[tau+n+2][2]&1 == gas[tau+n+3][1]&1 == gas[tau+n+4][0]&1 == c
        G = (gas[tau][2]>>1)&1
        gs = [g]
        for d in a:
            gs.append(gs[-1]^d)
        v = [gs[i]^(R[i]&old) for i in range(n+2)]
        H = c if k == 0 else 0
        for j in range(n+6):
            if j < n+4:
                L = (('source',),('gas',a[j],ell[j]),O)
                expected_taps[tau+j][0] = [0,1]
            else:
                L = (('guard' if j==n+4 else 'start','L',1-k,0),O,O)
            if j == 0:
                M = (('middle',k,old,g,R[1],None,None),O,O)
                expected_taps[tau][1] = [1,2] if k else [0,1,2]
            elif j <= n+2:
                i = j-1
                M = (('middle',k,old,gs[i+1],ell[i],R[i+1],a[i]),
                     ('data',v[i],R[i+1],a[i-1] if i else None),O)
            elif j == n+3:
                M = (('drain',1-k,H),('sync',1-k),('sync',1-k))
            else:
                M = (('guard' if j==n+4 else 'start','M',1-k,H),O,O)
            if j < 2:
                Q = (('reader',k,rinit,G,None,None),O,('seed',rinit) if j==0 else O)
                if j == 0:
                    expected_taps[tau][2] = [0,1,0]
            elif j < n+2:
                i = j-2
                G ^= v[i]
                Q = (('reader',k,R[i+1],G,R[i],v[i]),O,O)
            elif j == n+2:
                assert v[n]^v[n-1]^a[n-1] == old
                Q = (('tail',),O,('command',old^H))
                if not k:
                    expected_taps[tau+j][2] = [0]
            elif j == n+3:
                Q = (('syncing',),O,O)
            else:
                Q = (('guard' if j==n+4 else 'start','R',1-k,0),O,O)
            predicted[tau+j] = L,M,Q
        old = H
    state = ((('raw',),O,O),)*3
    contact = []
    for t in range(end):
        samples = [Tap(q) for q in gas[t]]
        if t==first+4 and n1>2:
            # R already has H in the explicit delayed field before success.
            assert state[2][0][0]=='reader' and state[2][1][-1] == h
        out, state = advance(state,samples)
        assert [s.used for s in samples] == expected_taps[t]
        if t>=first:
            assert out == predicted[t], (t,out,predicted[t])
        if t < first+n1+2:
            contact.append((tuple(gas[t]),out))
    assert state == tuple((('start',r,0,0),O,O) for r in roles)
    # Lag at the shuttled L token's site at the beginning of guard N+5.
    assert b[2*(first+n1+5)-1-1-2] == c
    return contact


def schedules():
    pairs = 0
    for params in product((1,2,3,5,9),(1,2,4,7), *([bits]*6)):
        x,y = [timeline(*params,c) for c in bits]
        assert x == y
        pairs += 1
    print("unwrapped paired cycle schedules, total paths",pairs,2*pairs)


def profile_alias():
    for c in bits:
        b = [0,1,1,0,1,1,c,0,1,1,0,1]
        assert b[6] == b[(14+4)%12] == c
        walls = sum(v^b[(i-2)%12] for i,v in enumerate(b))
        print("periodic c, L first gas, wall residues, count",c,b[6],walls,12*48*walls)
    # Physical role at a different location can force the candidate bit.
    # Condition on a second LMR centered at y+12, independent of the
    # local formation. The endpoint y+14 then has low bit 1.
    counts = [0,0]
    for l,m,r,r0,R0,later in product(range(4),range(4),range(4),bits,bits,bits):
        if ''.join('LMMR'[q] for q in (l,m,r))=='LMR':
            counts[r&1 if R0!=r0 else later] += 1
    assert counts == [4,12]
    print("first c=0,1 counts after conditioning on later-spaced triple",*counts)


if __name__=='__main__':
    if len(sys.argv)==1 or 'schedules' in sys.argv:
        formation()
        schedules()
        profile_alias()
    if len(sys.argv)==1 or 'closure' in sys.argv:
        closure()
