"""Independent raw-array checks for review B. No author code or data imported."""
from itertools import product
from fractions import Fraction
import numpy as np

assert __debug__
O = (0, 0, 0)
BLANK = (0, 1, -1)
K = (1, 3, -3)
T = (1, 3, 0)
S = (1, 2, 0)
P = (0, 0, -1)
Q = (3, 1, -1)
U = [(-8, T, 1), (-7, S, -1)]


def bits(n):
    return np.array(list(product([0, 1], repeat=n)), dtype=np.int16).T


def loc(a, site):
    i, j, w = site
    assert abs(w) < len(a)//2
    return len(a)//2 + w, i % 4, j % 4


def val(a, site=O):
    return a[loc(a, site)]


def row(a, site=O):
    s = val(a, site).reshape(-1, 4)
    assert np.all(s == s[0])
    return ''.join(map(str, s[0]))


def update(prev, cur):
    # Raw integers. Open axial edge, padded by 3 and checked quiet at every step.
    n = np.ones_like(cur)
    n[1:] += cur[:-1]
    n[:-1] += cur[1:]
    n[0] += 3
    n[-1] += 3
    for axis in [1, 2]:
        for sign in [-1, 1]:
            n += np.roll(cur, sign, axis)
    return (n // 3 - prev) % 8


def trajectory(schedule, count, last, retain, pad=48, restart=None):
    if restart is None:
        start = min(t for t, _, _ in schedule)
        old = now = np.full((2*pad+1, 4, 4, count), 3, dtype=np.int16)
    else:
        start, old, now = restart
    out = {}
    changes = {}
    for t, site, amount in schedule:
        assert start <= t <= last
        changes.setdefault(t, []).append((site, amount))
    for t in range(start, last+1):
        old, now = now, update(old, now)
        for site, amount in changes.get(t, []):
            k = loc(now, site)
            now[k] = (now[k] + amount) % 8
        assert (now[[0, -1]] == 3).all(), ('edge reached', t)
        if t in retain:
            out[t] = now
    return out


def stripe(t, w, h, plane):
    return [(t, (plane-j, j, w), h * (-1)**j) for j in range(4)]


def station(t, w, plane, a, b, q=None):
    s = []
    for c, bit in [(w-3, a), (w+3, b)]:
        for k in [c-1, c+1]:
            s += stripe(t-4, k, 1, plane)
        s += stripe(t-3, c, 1-bit, plane)
        if q is not None:
            s += stripe(t, c-1, 1-2*q, plane)
            s += stripe(t, c+1, 2*q-1, plane)
    return s


def sources(i, j, a, b, d=20):
    e = 14-3*d
    return station(e, -d, 2, i, a, 0) + station(e, d, 2, b, j, 1)


def relay(a, b, x, y):
    return 4 - ((x & (1-a)) | (y & (1-b)))


def ball(f):
    w, i, j = np.indices(f.shape[:3])
    return abs(w-len(f)//2) + np.minimum(i, 4-i) + np.minimum(j, 4-j)


def plane0(f):
    _, i, j = np.indices(f.shape[:3])
    return (i+j) % 4 == 0


def release():
    r, s, u, i, j, a, b, x, y = bits(9)
    prev = station(-48, 0, 0, r, s, u)
    base = prev + station(0, 0, 0, x, y)
    h = trajectory(base + sources(i, j, a, b) + U, len(x), 16,
                   [-44, -42, *range(-8, 3), 4, 6, 8, 10, 12, 16])
    ref = trajectory(base, len(x), 0, range(-8, 1))
    assert (val(h[-44]) == 4-np.where(u, s, r)).all()
    assert (val(h[-42], (2,0,-20)) == 4-i).all()
    assert (val(h[-42], (2,0,20)) == 4-j).all()
    for t in [-5, -4]:
        expected = np.full_like(h[t], 3)
        if t == -5:
            parts = [(t, S, 1)] + stripe(t, -3, -2, 2) + stripe(t, 3, -2, 2)
        else:
            parts = [(t, T, 1)] + [e for e in base if e[0] == -4]
            for side, bit in [(-1, a), (1, b)]:
                parts += stripe(t, 4*side, bit, 2) + stripe(t, 2*side, bit-2, 2)
        for _, p, v in parts:
            expected[loc(expected, p)] += v
        m = ball(expected) <= 12+t
        assert (h[t][m] == expected[m]).all()
    stripe0 = plane0(h[0])
    for t in range(-8, 1):
        if t % 2 == 0:
            ref[t][loc(ref[t], T)] += (-1)**((t+8)//2)
        assert (ref[t][stripe0] == h[t][stripe0]).all()
        off = h[t][~stripe0].reshape(-1, 4)
        assert (off == off[:, :1]).all()
    assert (val(h[0], (1,1,-2)) == 4+a).all()
    assert (val(h[0], (1,1, 2)) == 4+b).all()
    assert (val(h[0], (1,1,0)) == 1+a+b).all()
    assert (val(h[0], (0,2,0)) == 4+((a+b) == 0)).all()
    assert (val(h[0], BLANK) == 3).all()
    for side, ena, bit in [(-1, a, x), (1, b, y)]:
        assert (val(h[1], (0,0,side)) == np.where(a*b, 3, 2+bit)).all()
        assert (val(h[2], (0,0,2*side)) == 4-(1-ena)*bit).all()
    assert (val(h[4]) == relay(a, b, x, y)).all()
    rows = [row(h[4][..., 2*a+b == k]) for k in range(4)]
    print('B full launches', len(x), 'program rows', *rows)
    for k, target in enumerate([['4333','4333','3223','5557','3444'],
                                ['4433','3232','4232','6453','6442'],
                                ['4343','3322','4322','6543','6442'],
                                ['4444','3222','2332','3555','1334']]):
        m = 2*a+b == k
        readings = [row(h[t][..., m]) for t in [4, 6, 10, 12, 16]]
        assert readings == target
        print('W program', format(k, '02b'), 'origin', *readings)
        if k == 1:
            front = row(h[-6][..., m], (2,0,-2))
            assert front == '4444'
            print('W at tick -6 (2,0,-2)', front)
            z = [row(h[t][..., m], BLANK) for t in [4, 8, 16]]
            assert z == ['4433','4344','4343']
            print('W blank site', *z)
    for p, q in product([0, 1], repeat=2):
        h0 = h[0].copy()
        h0[loc(h0, (1,1,-2))] = 4+p
        h0[loc(h0, (1,1,2))] = 4+q
        out = trajectory([], len(x), 4, [4], restart=(1,h[-1],h0))
        assert (val(out[4]) == np.where(a == b, relay(p,q,x,y), relay(a,b,x,y))).all()
    print('B matched-site replacements', 4*len(x))
    return {t: z[..., :16].copy() for t, z in h.items()}


def switches(h):
    w = {t: z[..., 4:8] for t, z in h.items()}
    for sign, expected in zip((-1,0,1), ('4343','4433','4443')):
        modified = w[0].copy()
        modified[loc(modified, BLANK)] += sign
        out = trajectory([], 4, 4, [4], restart=(1, w[-1], modified))
        assert row(out[4]) == expected
        back = update(modified, w[-1])
        earlier = update(w[-1], back)
        if sign == 1:
            assert row(earlier, P) == '3322'
        if sign == -1:
            assert row(earlier, Q) == '3344'
        if not sign:
            assert (earlier == w[-3]).all() and (back == w[-2]).all()
        print('B switch', sign, 'answer', row(out[4]), 'reverse P,Q', row(earlier,P), row(earlier,Q))
    strong = h[0][..., :4].copy()
    strong[loc(strong, (1,1,0))] += 3
    out = trajectory([], 4, 4, [4], restart=(1,h[-1][..., :4],strong))
    assert row(out[4]) == '3443'
    print('B central +3', row(out[4]))
    deleted = []
    for t, p, v in station(0, 0, 0, 0, 0):
        if t != -4:
            continue
        alt = h[-4].copy()
        alt[loc(alt, p)] -= v
        x,y = bits(4)[-2:]
        events = [e for e in station(0, 0, 0, x, y) if e[0] == -3]
        out = trajectory(events, 16, 4, [4], restart=(-3,h[-5],alt))
        words = tuple(row(out[4][..., k:k+4]) for k in range(0,16,4))
        deleted.append(words)
        if p == (0,0,-4):
            print('B marker deletion', p, *words)
            assert words == ('3333','3333','3343','4444')
    assert ('3333','3333','3343','4443') not in deleted
    print('B marker deletions matching report prose',
          deleted.count(('3333','3333','3343','4443')), 'of', len(deleted))


def boundary_case():
    # Ten prescheduled increments, with standard markers and loads intact.
    patch = [
        (-5,(3,1,-3), 1), (-5,(1,1,-1),-1), (-5,(0,3,0), 1), (-5,(1,2,0),1),
        (-4,(3,1,-4), 1), (-4,(1,1,-2), 1), (-4,(3,1,-2), 1),
        (-4,(1,3, 0),-1), (-4,(2,2, 0),-1), (-4,(1,2, 1),-1)]
    r,s,u,i,j,x,y = bits(7)
    ev = station(-48,0,0,r,s,u) + sources(i,j,0,1) + U + station(0,0,0,x,y)
    times = [-3,-1,0,4]
    normal = trajectory(ev, len(x), 4, times)
    other = trajectory(ev+patch, len(x), 4, times)
    for t, changes in [(-3, [((0,2,-1),1),((1,1,-1),1)]),
                       (-1, [((3,1,-3),-1)]), (0, [(BLANK,-1)])]:
        ref = normal[t].copy()
        for pos, delta in changes:
            ref[loc(ref,pos)] += delta
        assert np.array_equal(other[t], ref)
    assert row(other[4]) == '4343'
    print('weaker release, past radius 4 and full tick 0', len(x), 'cases', row(other[4]))


def calibration(h0, nominal):
    scores = []
    for a,b in product([0,1],repeat=2):
        correct = 0
        for r,s,g,h,k in product([0,1],repeat=5):
            target = (r^s,r,s,r^s)[2*a+b]
            z = (2*(a^h)+(b^k)) if nominal else 2*a+b
            raw = val(h0[4])[4*z + 2*(r^g)+(s^g)]
            correct += int(raw == 4-target) * 3**(g+h+k) * 17**(3-g-h-k)
        scores.append(Fraction(correct, 4*20**3))
    norm = sum((2*z-1)**2 for z in scores[:3])
    assert norm == (Fraction(23562459,32000000) if nominal else Fraction(123,100))
    print('nominal' if nominal else 'actual','scores', *scores, 'bias squares', norm)


def reboot(h0):
    # Source read tests with arbitrary new triples, followed by two failure tests.
    a,b,x,y,c,d,e,f,g,k = bits(10)
    idx = (8*a+4*b+2*x+y).astype(int)
    launch = station(2,-20,2,c,d,e) + station(2,20,2,f,g,k)
    t = trajectory(launch,len(a),6,[4,6],restart=(-2,h0[-4][...,idx],h0[-3][...,idx]))
    assert (val(t[4]) == relay(a,b,x,y)).all()
    assert (val(t[6], (2,0,-20)) == 4-np.where(e,d,c)).all()
    assert (val(t[6], (2,0,20)) == 4-np.where(k,g,f)).all()
    print('receiver + two more source replies',len(x))
    a,b,x,y,c,d = bits(6)
    ev = (station(-48,0,0,0,0,0) + U + sources(0,0,a,b) + station(0,0,0,x,y)
          + station(2,-20,2,0,c,0) + station(2,20,2,d,0,1))
    t = trajectory(ev,len(a),39,[38,39],pad=72)
    for mask in [ball(t[39])<=7, np.abs(np.arange(145)-72)<=7]:
        same = np.equal(t[38][mask],3) & np.equal(t[39][mask],3)
        assert not same.reshape(-1,len(x)).all(axis=0).any()
    again = station(50,-20,2,0,0,0) + station(50,20,2,0,0,1)
    out = trajectory(again,len(a),54,[54],restart=(40,t[38],t[39]))[54]
    matched = [int((val(out,(2,0,z))==4).sum()) for z in [-20,20]]
    assert matched == [16,16]
    assert [int(val(out,(2,0,z))[4]) for z in [-20,20]] == [2,5]
    print('clearance 0 of 64, source third hits of 64', *matched)
    counts = np.zeros(4,dtype=int)
    for m,n in product([0,1],repeat=2):
        events = [(t0+48,p,v) for t0,p,v in U] + station(48,0,0,m,n)
        out = trajectory(events,len(a),52,[52],restart=(40,t[38],t[39]))[52]
        ok = val(out) == relay(c,d,m,n)
        for z in range(4):
            counts[z] += (ok & (2*c+d==z)).sum()
    assert counts.tolist()==[9,6,6,5]
    print('receiver reinstall of 64 by program', *counts)


def separation():
    # Change previous words, program and source continuations relative to the report.
    for m in [2,3]:
        d = 20+48*(m-1)
        e = 14-3*d
        x,y = bits(2)
        ev = sources(0,1,0,1,d) + U + station(0,0,0,x,y)
        wanted = [(4,O,4-x)]
        for t in range(-48,-144*m-1,-48):
            ev += station(t,0,0,1,0,(t//48)%2)
        for n in range(1,4*m-2):
            t = e+48*n
            for hand, pos in enumerate([-d,d]):
                r,s,u = (n+hand)%2, (n//2)%2, (n//3+hand)%2
                ev += station(t,pos,2,r,s,u)
                wanted.append((t+4,(2,0,pos),4-(r,s)[u]))
        out = trajectory(ev,4,6+48*(m-1),set(t for t,p,z in wanted),pad=480)
        for t,p,z in wanted:
            assert (val(out[t],p)==z).all()
        print('distance',d,'replies after receiver per source',sum(t>4 for t,p,v in wanted)//2)
    for delay in [90,92,184]:
        x,y = bits(2)
        start = station(-48,0,0,0,1,1)+station(0,0,0,x,y)
        arr = (station(-delay,-8,2,0,1,0) + stripe(15-delay,-1,2,2)
               + stripe(15-delay,1,-2,2)+[(-5,(0,1,0),-1)])
        r = trajectory(start,4,0,[-1,0],pad=128)
        t = trajectory(start+arr,4,0,[-1,0],pad=128)
        mask = plane0(t[0])
        for p in [T,(2,2,0)]:
            r[0][loc(r[0],p)] += 1
        for k in [-1,0]:
            assert (r[k][mask]==t[k][mask]).all()
        assert (val(t[0],BLANK)==3).all()
        rows = []
        for u in [-1,0,1]:
            z = t[0].copy()
            z[loc(z,BLANK)] += u
            end = trajectory([],4,4,[4],restart=(1,t[-1],z))
            rows.append(row(end[4]))
        assert rows == ['4343','4443','4433']
        print('turn age',delay,*rows)


def binary_menu(state, words=1):
    # Context axis has word/spare before the four actual loads.
    cols = []
    for t in range(4,44):
        f = state[t]
        mid = len(f)//2
        d = f[mid-8:mid+9].reshape(272,words,4)
        same = (d == d[:,:1]).all(axis=(1,2))
        ok = ((d == 3) | (d == 4)).all(axis=(1,2))
        words3 = (d[:,0] == 3) @ np.array([1,2,4,8])
        cols.append(np.where(same & ok, words3, -1))
    rows = np.stack(cols, axis=1)
    x = np.isin(rows, (3,12)).any(axis=1)
    y = np.isin(rows, (5,10)).any(axis=1)
    parity = np.isin(rows,[i for i in range(16) if (i^6).bit_count()!=2]).any(axis=1)
    return int(sum(x&y)),int(sum(x&y&parity))


def listening():
    marker = (-6,(2,2,0),-1)
    x,y = bits(2)
    for delta in [False, True]:
        for q in [0,1]:
            ev = station(0,0,0,x,y,q) + ([marker] if delta else [])
            f = trajectory(ev,4,43,range(-6,44))
            sizes = binary_menu(f)
            print('K' if delta else 'ordinary','direction',q,'both coordinates, triple',*sizes)
            assert sizes == ((11,2) if delta else (10,0))
            if delta and not q:
                for t,z in f.items():
                    assert (z[3*abs(np.arange(len(z))-len(z)//2)>t+16]==3).all()
                assert row(f[4]) == '4433' and row(f[4],(0,0,6))=='4343'
                samples = [row(f[t],K) for t in (29,33,41)]
                assert samples == ['3434','4334','4433']
                print('K at 29, 33, 41', *samples)
                a = f[33].copy()
                k = loc(a,K)
                a[k] = 7-a[k]
                pos = (1,3,-2)
                effect = [row(f[34],pos),row(update(f[32],a),pos)]
                print('K at 33, next +w natural, counterfactual', *effect)
                assert effect==['4534','3633']
    p,q,x,y = bits(4)
    for u,v in product([0,1],repeat=2):
        ev = sources(p,q,u,v) + U + station(0,0,0,x,y)
        t = trajectory(ev,len(x),43,range(-5,44),pad=72)
        ids = []
        for k in range(4,44):
            reads = val(t[k]).reshape(4,4)
            if (reads==reads[:1]).all() and len(set(reads[0]))==4:
                ids.append(k)
        counts = binary_menu(t,4)
        print('W',u,v,'both coordinates, triple',*counts,'joint origin times',ids)
        assert counts == [(6,0),(2,1),(2,1),(0,0)][2*u+v]
        assert ids == ([12] if u!=v else [])
        if (u,v)==(0,1):
            for k in range(-5,17):
                w,i,j = np.indices(t[k].shape[:3])
                far = (3*abs(w-len(t[k])//2)>k+24) & ((i+j)%4!=2)
                assert (t[k][far]==3).all()
            a = t[12].copy()
            a[loc(a,O)] = 3
            p1 = (0,1,0)
            effect = [row(t[13],p1),row(update(t[11],a),p1)]
            assert effect==['3243','2243']
            print('W at 12, next +j natural, counterfactual',*effect)
    a,b,u,x,y = bits(5)
    ev = station(-48,0,0,a,b,u) + station(0,0,0,x,y,0)
    for epoch in [-6,-54]:
        t = trajectory(ev+[(epoch,marker[1],marker[2])],len(a),41,[-44,4,29,33,41],pad=64)
        ok = ((val(t[4])==4-x) & (val(t[4],(0,0,6))==4-y) & (val(t[29],K)==3+y)
              & (val(t[33],K)==4-(x^y)) & (val(t[41],K)==4-x))
        assert (val(t[-44])==4-np.where(u,b,a)).all()
        passed = int(ok.reshape(8,4).all(axis=1).sum())
        assert passed == (8 if epoch==-6 else 0)
        print('K install',epoch,'prefixes passing of 8',passed)
    x,y,a,b,u = bits(5)
    ev = station(0,0,0,x,y,0)+[marker]+station(48,0,0,a,b,u)
    n = (val(trajectory(ev,len(a),52,[52],pad=64)[52])==4-np.where(u,b,a)).sum()
    print('K exact second replies of 32',n)
    assert n == 9


def breadth():
    x,y = bits(2)
    orig = station(0,0,0,x,y,0)
    uniform = [e for e in orig if e[0] != 0]
    for w in (-4,-2,2,4):
        uniform += stripe(0,w,-1,0)
    rows = [row(trajectory(ev,4,4,[4])[4]) for ev in [
        orig+[(0,(3,1,2),2)], uniform, orig+[(0,(0,0,2),-2)], orig+[(0,(0,1,1),1)]]]
    assert rows == ['5443','5443','3433','4333']
    print('B first, disagreement, stripe, singleton, added contact',*rows)
    r,s,u,i,x,y = bits(6)
    ev = (station(-48,0,0,r,s,u)+station(-48,-20,2,i,0,0)+station(0,0,0,x,y)
          +[(-19,S,-1)])
    h = trajectory(ev,len(x),0,[-1,0])
    pos = (1,0,-1)
    assert (val(h[0],pos)==3).all()
    answers = []
    for amount in [-1,0,1]:
        f = h[0].copy()
        f[loc(f,pos)] += amount
        out = trajectory([],len(x),4,[4],restart=(1,h[-1],f))
        answers.append(row(out[4]))
    print('B first one-source controls',3*len(x),'cases',*answers)
    assert answers == ['4343','4433','4333']


def one_site_survey():
    for t in range(-2,5):
        spots = []
        for i,j,w in product(range(4),range(4),range(-6,7)):
            if (i+j+w+t)%2==0 and min(i,4-i)+min(j,4-j)+abs(w)<=4-t:
                spots.append((i,j,w))
        n = len(spots)*32
        x,y = np.tile(bits(2),len(spots)*8)
        ev = station(0,0,0,x,y)
        for k,pos in enumerate(spots):
            commands = np.zeros(n,dtype=np.int16)
            commands[k*32:(k+1)*32]=np.repeat(np.arange(8),4)
            ev.append((t,pos,commands))
        out = trajectory(ev,n,4,[4],pad=14)[4]
        entries = val(out).reshape(len(spots),8,4)
        both = full = flipped = 0
        for table in entries:
            rows = {''.join(map(str,r)) for r in table if set(r)<={3,4}}
            parity = any(sum(a==b for a,b in zip(r,'4334'))!=2 for r in rows)
            if {'4433','4343'} <= rows:
                both += 1
                full += int(parity)
            if rows & {'4433','3344'} and rows & {'4343','3434'}:
                flipped += int(parity)
        assert full == flipped == 0
        print('bare fixed address time',t,'spots, U and V, full, full allowing inversions',
              len(spots),both,full,flipped)


def faults(h0):
    events = []
    for t,i,j,w in product([-2,-1,0], range(4), range(4), range(-6,7)):
        if min(i,4-i)+min(j,4-j)+abs(w)<=4-t and (t+i+j+w)%2==0:
            events.extend([(t,(i,j,w),u) for u in [-1,1]])
    assert len(events)==384
    total = np.zeros((2,4),dtype=int)
    batch = 16
    for k in range(0,len(events),batch):
        ev = []
        for n,(t,p,u) in enumerate(events[k:k+batch]):
            offset = np.zeros((batch,16),dtype=np.int16)
            offset[n] = u
            ev.append((t,p,offset.ravel()))
        start = (-2,np.tile(h0[-4],batch),np.tile(h0[-3],batch))
        out = trajectory(ev,batch*16,4,[4],restart=start)[4]
        response = val(out).reshape(batch,4,4)
        different = response != val(h0[4]).reshape(4,4)
        invalid = (response != 3) & (response != 4)
        total[0] += different.any(axis=2).sum(axis=0)
        total[1] += invalid.any(axis=2).sum(axis=0)
    assert total.tolist() == [[144,175,175,141],[17,17,17,8]]
    print('B 384 faults, changed rows', *total[0], 'invalid rows', *total[1])


if __name__ == '__main__':
    samples = release()
    switches(samples)
    boundary_case()
    calibration(samples, False)
    calibration(samples, True)
    faults(samples)
    reboot(samples)
    separation()
    listening()
    breadth()
    one_site_survey()
