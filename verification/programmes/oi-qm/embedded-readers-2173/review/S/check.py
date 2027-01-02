"""Independent review checks for #2175. Supply the checkpoint's package root."""
import hashlib, json, sys, re
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
root = Path(sys.argv[1])
assert __debug__
table = json.loads((root / 'common/joint/additions.json').read_text())
assert list(map(len, table)) == [99, 108, 104]

# Infinite axis, transverse quotient 4 x 4. A sparse row stores deviations
# from three. A site absent from old, drives and the current boundary
# has exactly zero next deviation by the raw six-neighbour formula.
def site(w, i=0, j=0):
    return (w, i % 4, j % 4)

def next_row(older, current, kicks):
    numerators = defaultdict(int)
    for (w, i, j), d in current.items():
        for e in (-1, 1):
            numerators[site(w+e, i, j)] += d
            numerators[site(w, i+e, j)] += d
            numerators[site(w, i, j+e)] += d
    for x, d in older.items():
        numerators[x] -= 3*d
    for x, d in kicks.items():
        numerators[x] += 3*d
    return {x: d for x, n in numerators.items() if (d := ((1+n)//3+3) % 8 - 3)}

def prep(a, b, s, k, shift=0):
    commands = defaultdict(dict)
    def stripe(t, w, delta):
        for j in range(4):
            x = site(w*s,-j,j)
            assert x not in commands[t]
            if delta:
                commands[t][x] = delta * (-1)**j
    stripe(-6, 16, -1 if k is not None else 1)
    stripe(-6, 20, 2 if k is not None else -2)
    for d, bit in ((-3, a), (3, b)):
        for e in (-1, 1):
            stripe(-4,d+e,1)
            stripe(0,d+e,-e)
        stripe(-3,d,1-bit)
    if k is not None:
        for t, w, delta in table[k]:
            stripe(t - (shift if t >= 28 else 0), w, delta)
    return commands

def run(commands, end, previous=None, edit=None, clear=False):
    if previous is None:
        rows = {-6:commands[-6], -5:{}}
    else:
        t, w, d = edit
        changed = previous[t].copy()
        changed[site(w)] = d
        rows = {t-1:previous[t-1], t:changed}
    for t in range(max(rows)+1, end+1):
        rows[t] = next_row(rows[t-2], rows[t-1], commands[t])
        if clear and t >= 23:
            rows[t].pop(site(1), None)
    return rows

def value(rows, t, w):
    return 3+rows[t].get(site(w),0)

def held():
    trials = Counter()
    successes = Counter()
    onset = Counter()
    for a,b,s in product(range(2),range(2),(1,-1)):
        ref = run(prep(1-a,1-b,s,None), 6)
        states = []
        for k in range(3):
            c = prep(a,b,s,k)
            rows = run(c,199)
            states.append([rows[i] for i in range(-6,11)])
            assert states[-1] == states[0]
            f = (a,b,a^b)[k]
            assert [value(rows,9,w*s) for w in (1,3)] == [3-a,4-b]
            assert [value(rows,t,w*s) for t,w in ((21,1),(22,2),(35,3))] == [3+f]*3
            for t in (65,66):
                assert rows[t] == {site(w,i+1,j-1):d for (w,i,j),d in ref[t-60].items()}
            word = [2,4,3,1][2*a+b]
            assert value(rows,118,16*s) != word
            onset[138 if value(rows,138,16*s) == word else 158] += 1
            for t in (158,178,198):
                assert value(rows,t,16*s) == word
                assert value(rows,t+1,17*s) == 3+(a^b)
            wrong = run(prep(a,b,s,k,4),154)
            assert value(wrong,154,16*s) == [2,2,4,1][2*a+b]
            if s == 1:
                for t,g,clear in product((21,22,24,26,28,30),range(2),(False,True)):
                    edit = (21,1,g) if t==21 else (t,2,g*(-1)**((t-22)//2))
                    assert value(rows,t,edit[1]) == 3+(1 if t==21 else (-1)**((t-22)//2))*f
                    after = run(c,35,rows,edit,clear)
                    trials[t,clear] += 1
                    successes[t,clear] += int(value(after,35,3)==3+g)
    print('Natural and omitted-hold trajectories 24 each, entry slots',sorted(onset.items()))
    for t, clear in sorted(trials):
        assert trials[t,clear] == successes[t,clear] == 24
        print('Copy set on',t,'then clear 1' if clear else 'free source',
              successes[t,clear], '/', trials[t,clear])

def prices():
    # y_j is the sum of the two neighboring pair sums. For base residue
    # r on even members the associated odd residue is 2-r.
    can = defaultdict(set)
    best = defaultdict(lambda:5)
    drives = (-2,-1,1,2)
    for sums in product(range(15),repeat=4):
        y = [sums[j-1]+sums[j] for j in range(4)]
        changes = [[((r if j%2==0 else 2-r)+y[j]-12)//3 for j in range(4)]
                   for r in range(3)]
        for r,h in enumerate(changes):
            for d in drives:
                residual = tuple(((-1)**j*d-h[j])%8 for j in range(4))
                cost = sum(bool(v) for v in residual)
                # Each coordinate is monotone and varies by at most one.
                # It suffices to compare the extreme required residues.
                for end in range(r,3):
                    if h==changes[end] and cost<best[d,r,end]:
                        best[d,r,end] = cost
                if cost <= 1:
                    can[d,r].add(residual)
    for d in drives:
        choices = [can[d,r] for r in range(3)]
        assert all((0,0,0,0) not in opt and opt for opt in choices)
        print('One direct contact, amplitude', d, 'common residuals',sorted(set.intersection(*choices)))
    assert {d for row in table for t,w,d in row} == set(drives)
    print('Load-informed prices per script',list(map(len,table)))
    costs = []
    for k in range(3):
        frames = [run(prep(a,b,1,k),66) for a,b in product(range(2),repeat=2)]
        total=0
        for t,w,d in table[k]:
            rs=[(13+value(p,t-1,w-1)+value(p,t-1,w+1))%3 for p in frames]
            total += best[d,min(rs),max(rs)]
        costs.append(total)
    assert costs == [107,120,114]
    print('Load-independent local lower bounds, combined',costs)

def broad():
    codes = (2,4,3,1)
    for k in range(3):
        c = prep(0,0,1,k)
        full = run(c,9)
        # Compute complete paths with each of 16 possible local assignments
        # repeated over all four signed members. Test the induction premises.
        pool = {}
        for u,v in product(range(4),repeat=2):
            for j in range(4):
                for z,d in ((-2,-(v//2)),(6,-(v%2))):
                    full[8][site(z,-j,j)] = (-1)**j*d
                for z,d in ((1,-(u//2)),(3,1-(u%2))):
                    full[9][site(z,-j,j)] = (-1)**j*d
            path = {8:full[8].copy(), 9:full[9].copy()}
            for t in range(10,38):
                path[t] = next_row(path[t-2],path[t-1],c[t])
            for row in path.values():
                for (w,i,j),d in row.items():
                    assert i == (-j)%4 and d == (-1)**j*row.get(site(w),0)
                    assert -3 <= d <= 3
                    assert all(row.get(site(w,-q,q),0) == (-1)**q*row.get(site(w),0)
                               for q in range(4))
            f = (u//2,u%2,(u//2)^(u%2))[k]
            for t,w in ((21,1),(22,2),(35,3)):
                assert value(path,t,w) == 3+f
            pool[u,v] = path
        for t in range(8,38):
            widths = {}
            for w in {x[0] for p in pool.values() for x in p[t]}:
                values = [value(p,t,w) for p in pool.values()]
                widths[w] = max(values)-min(values)
            if t <= 36:
                assert max(widths.values(),default=0) <= 1
            else:
                assert widths[3] == 2
        print('Question',k,'spread <= 1 through 36, spread 2 at (37,3)')
        if '--late' not in sys.argv:
            continue
        # For the author's grouped 256 substitutions per setting, apply
        # the full 3D rule from the last two safe hybrid slices onward.
        hits = [0]*4
        stable = 0
        for u,x,v,y in product(range(4),repeat=4):
            target,other = pool[u,v],pool[x,y]
            joined = {}
            for t in (36,37):
                joined[t] = {z:d for z,d in target[t].items() if z[2]==0}
                joined[t].update({z:d for z,d in other[t].items() if z[2]!=0})
            for t in range(38,160):
                joined[t] = next_row(joined[t-2],joined[t-1],c[t])
            m = value(joined,158,16)
            for i,source in enumerate([u,x,v,y]):
                hits[i] += int(m == codes[source])
            if m in codes:
                g = codes.index(m)
                stable += int(value(joined,159,17)==3+((g//2)^(g%2)))
        print('Grouped matches out of 256, in order 9 primary, 9 rest, 8 primary, 8 rest',hits,
              'on-code and followed by its parity',stable)

def faults():
    # Active but upstream change, after the two-slice cut was fixed.
    c = prep(0,1,1,0)
    rows = run(c,9)
    assert rows[8].pop(site(6,3,1)) == 1
    for t in range(10,160):
        rows[t] = next_row(rows[t-2],rows[t-1],c[t])
    levels = [value(rows,t,w) for t,w in ((21,1),(22,2),(35,3),(158,16),(159,17))]
    assert levels == [3,3,3,4,1]
    print('Drop one older copy after 9',levels)
    # Isolated code change at the intact archive, in a different trial.
    for a,b in product(range(2),repeat=2):
        c = prep(a,b,1,0)
        r = run(c,158)
        m = value(r,158,16)
        L = [3,4,3,2][2*a+b]
        assert value(r,157,15)==L
        for u,v in product(range(2),repeat=2):
            z = [2,4,3,1][2*u+v]
            P = (16+z)//3-L
            Q = 3+(u^v)
            F = 3+(1+z-m)//3
            K = ((1+P+Q+4*F)//3-z)%8
            assert K%2 == u
            changed = run(c,160,r,(158,16,z-3))
            assert [value(changed,t,w) for t,w in ((159,15),(159,17),(160,16))] == [P,Q,K]
            for i,j in ((0,1),(0,-1),(1,0),(-1,0)):
                assert 3+changed[159].get(site(16,i,j),0) == F
    print('Two-slice substituted recovery 16/16')

def tables():
    C = (root/'C/depth/ReadersService.lean').read_text()
    joint = (root/'common/joint/Combined.lean').read_text()
    for k in range(3):
        text = C.split(f'def pulses{k} : List Nat := [')[1].split(']')[0]
        c = []
        for t, row in enumerate(text.strip().splitlines(),6):
            for lane,d in re.findall(r'emit (\d+) (\d+)',row):
                c.append((t+4*(t>=24),int(lane)-16,int(d)))
        block = joint.split(f'if k.val = {k} then')[1].split(']')[0]
        j=[]
        for n,sums in re.findall(r'\((\d+), ([^)]*)\)',block):
            for lane,d in re.findall(r'put (\d+) (\d+)',sums):
                j.append((int(n)-4,int(lane)-128,int(d)))
        assert j==c==[(t,w,d%8) for t,w,d in table[k]]
    print('Both Lean schedules match the 311 extra stripes after the hold')

def inventory():
    registry = json.loads((root/'verification/formal.json').read_text())
    counts = Counter()
    authors = {str(p.relative_to(root)) for p in root.rglob('*.lean')
               if p.relative_to(root).parts[0] in ('A','B','C','D','common')}
    assert authors == registry.keys()
    for name,r in registry.items():
        p = root/name
        assert hashlib.sha256(p.read_bytes()).hexdigest()==r['sha256']
        assert r['exit']==0 and not r['warning_lines']
        lines=p.read_text().splitlines()
        assert sum(bool(re.match('^(private )?theorem ',l)) for l in lines)==len(r['declarations'])
        for decl,d in r['declarations'].items():
            assert decl.split('.')[-1] in lines[d['line']-1]
            assert set(d['axioms']) <= {'propext','Quot.sound','Classical.choice'}
            counts[tuple(d['axioms'])]+=1
    print('Static inventory',len(registry),'files,',sum(counts.values()),'theorems',
          sum(len(x['checked']) for x in registry.values()),'explicit queries')

if __name__ == '__main__':
    inventory()
    tables()
    held()
    prices()
    faults()
    broad()
