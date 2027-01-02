"""Independent raw simulation for #2175. Supply embedded-readers-2173 as argv[1]."""
from itertools import product
from pathlib import Path
import json
import sys

import numpy as np

assert __debug__
drives = json.loads((Path(sys.argv[1]) / 'common/joint/additions.json').read_text())
labels = range(4)
tasks = range(3)
codes = np.array([2, 4, 3, 1])
source = np.array([5, 3, 2, 4])
queries = np.array([[0, 0, 1, 1], [0, 1, 0, 1], [0, 1, 1, 0]])


def step(x, y):
    # int8 on raw digits. Numerators in [1,43], before reduction in [-7,14].
    z = 1 + np.roll(y, -1, axis=2) + np.roll(y, 1, axis=2)
    z += np.roll(y, -1, axis=3)
    z += np.roll(y, 1, axis=3)
    z[:, 1:] += y[:, :-1]
    z[:, :-1] += y[:, 1:]
    z[:, (0, -1)] += 3
    return (z // 3 - x) & 7


def run(cases, start, stop, retain, radius=90, mode="joint", init=None, edit=None, orient=1):
    n = len(cases)
    idx = np.array([k for k, *_ in cases])
    launch = np.array([p for _, p, *_ in cases])
    a, b = divmod(launch, 2)
    ordinary = [(-4, -4, 1), (-4, -2, 1), (-4, 2, 1), (-4, 4, 1),
                (-3, -3, 1-a), (-3, 3, 1-b), (0, -4, 1), (0, -2, -1),
                (0, 2, 1), (0, 4, -1)]
    commands = {}
    for t, w, h in ordinary:
        commands.setdefault(t, []).append((w, h))
    if mode == "joint":
        for k, program in enumerate(drives):
            for t, w, h in program:
                commands.setdefault(t, []).append((w, h*(idx == k)))
    m = 1 if mode == "A" else -1
    if mode != 'bare':
        commands[-6] = [(16, m), (20, -2*m)]
    x = y = None
    out = {}
    for t in range(start, stop+1):
        if t < start+2:
            z = (np.full((n, 2*radius+1, 4, 4), 3, dtype=np.int8)
                 if init is None else init[t].copy())
        else:
            z = step(x, y)
        if init is None or t >= start+2:
            for w, h in commands.get(t, []):
                for j in range(4):
                    r = (slice(None), radius+orient*w, (-j) % 4, j)
                    z[r] = (z[r]+h*(-1)**j) & 7
        if edit is not None:
            edit(t, z, y)
        assert np.all(z[:, (0, -1)] == 3), t
        if t in retain:
            out[t] = z.copy()
        x, y = y, z
    return out


def val(rows, t, w, s=1):
    return rows[t][:, rows[t].shape[1]//2+s*w, 0, 0]


def early():
    # Every test, actual load pair, replacement for the two fresh digits,
    # and substituted single bit. Other copies remain as in the actual run.
    cases = list(product(tasks, labels, labels, range(2)))
    k, actual, now, g = np.array(cases).T
    f = queries[k, now]
    R = 47
    idle = 3
    for s in (1, -1):
        for when in (21, 22, 24, 28, 34):
            for lock in (False, True):
                def divert(t, z, y):
                    if t == 9:
                        z[:, R+s, 0, 0] = 3-now//2
                        z[:, R+3*s, 0, 0] = 4-now%2
                    if t == when:
                        z[:, R+(1 if t == 21 else 2)*s, 0, 0] = 3+(-g if t in (24, 28) else g)
                    if lock and 23 <= t <= 35:
                        z[:, R+s, 0, 0] = idle

                rows = run(cases, -6, 35, (21, 22, 24, 28, 34, 35), R, edit=divert, orient=s)
                assert np.all(val(rows, 21, 1, s) == 3+(g if when == 21 else f))
                assert np.all(val(rows, 22, 2, s) == 3+(g if when <= 22 else f))
                hit = np.sum(val(rows, 35, 3, s) == 3+g)
                assert hit == len(cases)
                print("held path", s, "replace", when, "lock", int(lock), "action", hit, "/", len(cases))


def factorial():
    # Independent raw substitutions after the whole cut (8,9) is available.
    R = 94
    early_score = late_score = 0
    natural = actual_gain = intact_rest = same_input = past_only = 0
    counts = [0]*3
    for k in tasks:
        cases = list(product([k], [0], labels, labels, labels, labels))
        _, _, now, others, old, rest = np.array(cases).T

        def edit(t, z, y):
            if t == 9:
                for j in range(4):
                    p = others if j else now
                    q = rest if j else old
                    sign = (-1)**j
                    z[:, R+1, -j, j] = 3-sign*(p//2)
                    z[:, R+3, -j, j] = 3+sign*(1-p%2)
                    y[:, R-2, -j, j] = 3-sign*(q//2)
                    y[:, R+6, -j, j] = 3-sign*(q%2)

        # Compare the fully edited 8,9 cut in each nominal subcase with a
        # separately launched actual load pair, including the receiver.
        original = run(list(product([k],labels)), -6, 9, (8,9), R)
        def verify(t, z, y):
            edit(t,z,y)
            if t == 9:
                intact = (now==others) & (now==old) & (now==rest)
                assert np.array_equal(y[intact],original[8])
                assert np.array_equal(z[intact],original[9])

        rows = run(cases, -6, 159, (21, 22, 35, 158, 159), R, edit=verify)
        ans = queries[k, now]
        passed = np.all([val(rows, t, w) == 3+ans for t, w in [(21,1), (22,2), (35,3)]], axis=0)
        early_score += np.sum(passed)
        record = val(rows, 158, 16)
        gate = val(rows, 159, 17)
        ok = record == codes[now]
        counts[k] = int(ok.sum())
        late_score += np.sum(ok)
        actual_gain += np.sum(ok & (gate == 3+queries[2,now]))
        natural += np.sum(ok & (now == others) & (now == old) & (now == rest))
        intact_rest += np.sum(ok & (others == old) & (old == rest))
        same_input += np.sum(ok & (now == others) & (old == rest))
        past_only += np.sum((record == codes[old]) & (now == others) & (old == rest))
        if k == 0:
            print("vary other copies and old digits with 9 main pair=00",
                  sorted(set(int(r) for r in record[now == 0])))
            for i in np.where((now == 0) & (others == old) & (old == rest))[0]:
                print("9 main pair=00, other three assignments", others[i], "late", record[i], gate[i])
    print("factorial early, late, by question, late with gate, intact",
          early_score, late_score, counts, actual_gain, natural)
    print("late writing 9 main pair in actual context /48", intact_rest)
    print("late writing 9 or 8 pair with separate whole-stripe assignments /48", same_input, past_only)


def broken_copies():
    # Change just ONE redundant copy. The original 8 and 9 main digits stay fixed.
    R = 48
    for t0 in (8, 9):
        cases = list(product(tasks, labels, (1,2,3), labels))
        k, p, member, donor = np.array(cases).T

        def edit(t, z, y):
            if t == 9:
                for i, (m, q) in enumerate(zip(member, donor)):
                    h = (-1)**m
                    a, b = divmod(q, 2)
                    if t0 == 8:
                        y[i,R-2,-m,m] = 3-h*a
                        y[i,R+6,-m,m] = 3-h*b
                    else:
                        z[i,R+1,-m,m] = 3-h*a
                        z[i,R+3,-m,m] = 3+h*(1-b)

        rows = run(cases, -6, 35, (21,22,35), R, edit=edit)
        out = np.array([val(rows, t, w) for t, w in [(21,1), (22,2), (35,3)]])
        ok = np.all(out == 3+queries[k,p], axis=0)
        print("one off-reader copy replaced", t0, ok.sum(), "/", len(cases))
        if np.any(~ok):
            i = np.where(~ok)[0][0]
            print("first failure k,actual,member,replacement", cases[i], "levels", *out[:, i])


def terminal():
    # Cases oriented by request. Complement the loads for the separate A reference.
    cases = list(product(tasks, labels))
    k, p = np.array(cases).T
    comps = [(q, 3-j) for q, j in cases]
    R = 114
    mask = np.abs(np.arange(-R, R+1))
    for s in (1, -1):
        a = run(comps, -6, 239, [4, 5, 6, 22, *range(97, 240)], R, mode="A", orient=s)
        h = run(cases, -6, 299, [9, 21, 22, 35, 65, 66, 118, 138, *range(157,300)], R, orient=s)
        assert np.all(val(a,4,0,s) == 4-(3-p)//2)
        assert np.all(val(a,4,6,s) == 4-(3-p)%2)
        assert np.all(val(a,22,6,s) == 4-(3-p)//2)
        assert np.all(val(h,118,16,s) != codes[p])
        for t in [5, 6, *range(97,240)]:
            assert np.array_equal(h[60+t], np.roll(a[t], (1,-1), axis=(2,3)))
        for t in range(98, 239, 20):
            assert np.all(val(a,t,16,s) == source[3-p])
            assert np.all(val(a,t+1,17,s) == 3-queries[2,p])
            assert np.all(val(h,60+t,16,s) == codes[p])
            assert np.all(val(h,61+t,17,s) == 3+queries[2,p])
        axial = np.arange(-R, R+1)*s
        for t in (178,179):
            ix = (axial + np.where(axial <= -14, 20, np.where(axial >= 42, -20, 0)))*s+R
            assert np.array_equal(a[t+60], a[t][:, ix])
            assert np.all(a[t][:, mask >= R-20] == 3)
        for t in range(178,238):
            for l,r in [(-14,6),(-13,7),(41,21),(42,22)]:
                assert np.array_equal(a[t][:,R+s*l], a[t][:,R+s*r])
        # Test all 20 restart phases. Equality over a full cycle and the next two slices.
        keep = (15 <= axial) & (axial <= 18)
        clip = {t:a[t].copy() for t in range(97,139)}
        for row in clip.values():
            row[:,~keep] = 3
        for t in range(97,117):
            c = run(comps, t, t+21, range(t,t+22), R, mode="A", init=clip, orient=s)
            assert all(np.array_equal(c[j],clip[j]) for j in c)
            assert np.array_equal(c[t], c[t+20]) and np.array_equal(c[t+1], c[t+21])
        print("aligned raw slices, seams, core phases, 8 returns, orientation", s, "pass")
        for name, original, t0, table, sign in (("A", a, 98, source, -1), ("joint",h,158,codes,1)):
            # Four replacement choices for each context. The A cases repeat over k.
            donor = np.tile(np.arange(4),len(cases))
            init = {t: np.repeat(original[t],4,axis=0) for t in (t0-1, t0)}
            init[t0][:,R+s*16,0,0] = table[donor]
            test = [c for c in cases for _ in labels]
            rows = run(test, t0-1, t0+21, (t0+1,t0+2,t0+20,t0+21), R, init=init, orient=s)
            goal = 3+sign*queries[2,donor]
            assert np.all(val(rows,t0+1,17,s) == goal)
            check = donor//2 if name == "joint" else 1-donor//2
            assert np.all(val(rows,t0+2,16,s)%2 == check)
            both = (val(rows,t0+20,16,s)==table[donor]) & (val(rows,t0+21,17,s)==goal)
            print(name, s, "local swap immediate and second pass, next complete", both.sum(), "/", len(test))


def earlier():
    # All runs initialize 60 ticks earlier, matching the idle 20-periodic phase.
    # Precursor at -48, directed like or against the target, or absent.
    cases = list(product((0, -1, 1), labels, labels))
    pr, first, last = np.array(cases).T
    R = 110
    x = y = np.full((len(cases),2*R+1,4,4),3,dtype=np.int8)
    kept = {}
    for t in range(-66,100):
        z = step(x,y) if t > -65 else np.full_like(y,3)

        def stripe(w,h):
            for j in range(4):
                idx = (slice(None),R+w,-j,j)
                z[idx] = (z[idx]+h*(-1)**j)&7

        if t == -66:
            stripe(16, 1)
            stripe(20, -2)
        for s in (1,-1):
            for origin,active,word in ((-48,pr == s,first),(0,int(s==1),last)):
                for d,m in ((-3,word//2),(3,word%2)):
                    if t-origin == -4:
                        stripe(s*(d-1), active)
                        stripe(s*(d+1), active)
                    if t-origin == -3:
                        stripe(s*d, active*(1-m))
                    if t-origin == 0:
                        stripe(s*(d-1), active)
                        stripe(s*(d+1), -1*active)
        if t in (4,22,98,99):
            kept[t] = z.copy()
        assert np.all(z[:, (0,-1)]==3)
        x,y = y,z
    a = val(kept,4,0)
    b = val(kept,4,6)
    c = val(kept,22,6)
    m = val(kept,98,16)
    u = val(kept,99,17)
    visits = (a == 4-last//2) & (b == 4-last%2) & (c == 4-last//2)
    both = (m == source[last]) & (u == 3-queries[2,last])
    for s in (0,-1,1):
        print("A matched phase previous", s, "visits", visits[pr==s].sum(), "both", both[pr==s].sum(), "/16")
    if np.any(~both):
        i = np.where(~both)[0][0]
        print("first miss, sign,first,last", cases[i], "levels", a[i],b[i],c[i],m[i],u[i])


def command_bound():
    # First differing commanded row for each pair. Its effects cannot be canceled
    # by different earlier rows because the earlier data and commands agree.
    d = [{(t,w):h for t,w,h in k} for k in drives]
    assert all(len(d[i])==len(drives[i]) for i in tasks)
    for k,l in ((0,1),(0,2),(1,2)):
        diffs = sorted((t,w) for t,w in d[k].keys() | d[l].keys()
                       if d[k].get((t,w),0) != d[l].get((t,w),0))
        first = diffs[0][0]
        axis = [w for t,w in diffs if t == first]
        dist = 4 + max(axis)-min(axis)
        print("different settings", k,l, "first", first, axis,
              "distance", dist, "latest single trigger <=", first-(dist+1)//2)


def retake():
    # Alter the bit stored on 22 on a previously intact positive-orientation run.
    cases = list(product(tasks,labels))
    k,p = np.array(cases).T
    opposite = 1-queries[k,p]
    R = 100

    def edit(t, z, y):
        if t == 22:
            z[:,R+2,0,0] = 3+opposite

    rows = run(cases, -6, 159, (35,158,159), R, edit=edit)
    assert np.all(val(rows,35,3)==3+opposite)
    m = val(rows,158,16)
    l = val(rows,159,17)
    print("invert 22, action follows 12/12, 158", m.tolist(), "159", l.tolist())
    print("original code and gate", np.sum((m == codes[p]) & (l == 3+queries[2,p])), "/12")


def independent():
    # Can arbitrary independent assignments on all four signed members spoil
    # the short tests? Check a premise for a pointwise induction over choices.
    R = 58
    for k in tasks:
        cases = list(product([k],[0],labels,labels))
        _,_,now,old = np.array(cases).T

        def edit(t, z, y):
            if t == 9:
                for j in range(4):
                    sg = (-1)**j
                    z[:,R+1,-j,j] = 3-sg*(now//2)
                    z[:,R+3,-j,j] = 3+sg*(1-now%2)
                    y[:,R-2,-j,j] = 3-sg*(old//2)
                    y[:,R+6,-j,j] = 3-sg*(old%2)

        rows = run(cases,-6,55,range(9,56),R,edit=edit)
        for t,row in rows.items():
            positive = row[:,:,0,0]
            width = positive.max(0)-positive.min(0)
            if width.max() > 1:
                print("first width >1", k,t,(np.where(width>1)[0]-R).tolist())
                assert t == 37
                break
            for i,j in product(range(4), repeat=2):
                assert np.all(row[:,:,i,j] == (3 if (i+j)%4 else 3+(-1)**j*(positive-3)))
        assert all(np.all(val(rows,t,w) == 3+queries[k,now]) for t,w in [(21,1),(22,2),(35,3)])
        print("copy-independence premises through short action, k", k, "pass")


def crossed():
    # Independently force an earlier response and the memory it should write.
    # Allow a different one of these histories on each of the four members
    # by testing the spread condition for the entire menu together.
    R = 49
    for k in tasks:
        cases = list(product([k],[0],labels,labels,range(2),range(2),(22,24,28,34),(0,1)))
        _,_,now,old,f,g,when,lock = np.array(cases).T

        def edit(t,z,y):
            for j in range(4):
                sg = (-1)**j
                if t == 9:
                    z[:,R+1,-j,j] = 3-sg*(now//2)
                    z[:,R+3,-j,j] = 3+sg*(1-now%2)
                    y[:,R-2,-j,j] = 3-sg*(old//2)
                    y[:,R+6,-j,j] = 3-sg*(old%2)
                if t == 21:
                    assert np.all(z[:,R+1,-j,j] == 3+sg*queries[k,now])
                    z[:,R+1,-j,j] = 3+sg*f
                take = t == when
                sign = -sg if t in (24,28) else sg
                assert np.all(z[take,R+2,-j,j] == 3+sign*f[take])
                z[take,R+2,-j,j] = 3+sign*g[take]
                if t >= 23:
                    z[lock==1,R+1,-j,j] = 3

        rows = run(cases,-6,35,range(9,36),R,edit=edit)
        for t,row in rows.items():
            pos = row[:,:,0,0]
            assert np.all(pos.max(0)-pos.min(0) <= 1)
            for i,j in product(range(4),repeat=2):
                assert np.all(row[:,:,i,j] == (3 if (i+j)%4 else 3+(-1)**j*(pos-3)))
        assert np.all(val(rows,35,3) == 3+g)
        print("crossed responses and memories, spread and action, k", k, len(cases), "pass")


def geometry():
    # Width 32 covers the open-space visits by t=4 in the one-motif version.
    for width, R, end in [(8,130,99), (32,24,4)]:
        for mode in ("ordinary","positional"):
            a,b = divmod(np.arange(4),2)
            for copies in (True,False):
                x = y = np.full((4,2*R+1,width,width),3,dtype=np.int8)
                kept = {}
                for t in range(-6,end+1):
                    z = step(x,y) if t > -5 else np.full_like(y,3)

                    def stripe(w,h):
                        for i,j in product(range(width),repeat=2):
                            if ((i+j)%4==0 if copies else (j<4 and i==(-j)%width)):
                                z[:,R+w,i,j] = (z[:,R+w,i,j]+h*(-1)**j)&7

                    if t == -6:
                        stripe(16,1)
                        stripe(20,-2)
                    for d,u in ((-3,a),(3,b)):
                        if mode == "ordinary":
                            if t == -4:
                                stripe(d-1,1)
                                stripe(d+1,1)
                            if t == -3:
                                stripe(d,1-u)
                            if t == 0:
                                stripe(d-1,1)
                                stripe(d+1,-1)
                        else:
                            if t == -6:
                                stripe(d-1,-2)
                            if t == -5:
                                stripe(d-2,1)
                            if t == -3:
                                stripe(d,1-u)
                                stripe(d-2,-u)
                    assert np.all(z[:,(0,-1)]==3)
                    if t in (4,22,98,99):
                        kept[t] = z.copy()
                    x,y = y,z
                print("geometry width", width, mode, "replicated", int(copies),
                      [val(kept,t,w).tolist() for (t,w) in [(4,0),(4,6),(22,6),(98,16),(99,17)] if t<=end])


def first():
    R = 69
    table = np.array([7,4,0,6])
    cases = list(product([0],labels,labels,labels))
    _,actual,now,donor = np.array(cases).T
    for s in (1,-1):
        def intervened(t,z,y):
            def add(w,h,i=0,j=0):
                z[:,R+s*w,i,j] = (z[:,R+s*w,i,j]+h)&7

            for d in (10,16):
                for j in range(4):
                    if t == 41:
                        add(d+1,2*(-1)**j,-j,j)
                    if t == 42:
                        add(d,-(-1)**j,-j,j)
            if t == 46:
                assert np.all(z[:,R+12*s,0,0] == 2+actual//2)
                assert np.all(z[:,R+16*s,0,0] == 3+actual%2)
                z[:,R+s*12,0,0] = 2+now//2
                z[:,R+s*16,0,0] = 3+now%2
                add(12,5)
                add(14,1)
            if t == 47:
                add(13,4)
                add(15,4)
            if t == 48:
                add(14,4)
                add(14,2,2)
                assert np.all(z[:,R+s*14,0,0] == table[now])
                z[:,R+s*14,0,0] = table[donor]

        rows = run(cases,-6,49,[41,42,45,49],R,mode="bare",edit=intervened,orient=s)
        assert np.all(rows[41]==3) and np.all(rows[45]==3)
        gate = rows[49][:,R+s*14,1,0]
        assert np.all((gate<=3)==(donor==2))
        print("first", s, "threshold 64/64, strict equality misses", ((gate==3)!=(donor==2)).sum())


if __name__ == '__main__':
    first()
    terminal()
    command_bound()
    early()
    broken_copies()
    independent()
    crossed()
    factorial()
    retake()
    earlier()
    geometry()
