"""Independent checks for the exclusion review. Standard Python, no author imports."""
from collections import Counter, deque
from itertools import combinations, combinations_with_replacement, permutations, product
from math import factorial, prod

# Encode a two-site direction by q1 + 2*p1 + 4*q2 + 8*p2.
ALL = range(16)
Q = tuple(((x & 5) & (x >> 1)).bit_count() % 2 for x in ALL)

def by_columns(columns):
    table = [0]
    for u in columns:
        if u in table:
            return
        table += [u ^ v for v in table]
    return tuple(table)

GATES = {
    "H1": by_columns((2, 1, 4, 8)),
    "H2": by_columns((1, 2, 8, 4)),
    "C12": by_columns((5, 2, 4, 10)),
    "C21": by_columns((1, 10, 5, 8)),
}
F = by_columns((3, 2, 14, 8))
assert all(Q[x] == Q[g[x]] for g in GATES.values() for x in ALL)

def image(table, plane):
    return tuple(sorted(table[x] for x in plane))

def linear_checks():
    planes = {(0, *sorted((x, y, x ^ y))) for x, y in combinations(range(1, 16), 2)}
    assert len(planes) == 35
    # Collapse arbitrary H,C stretches into connected components.
    comp = {}
    members = []
    for p in sorted(planes):
        if p in comp:
            continue
        component = {p}
        queue = deque([p])
        while queue:
            for g in GATES.values():
                s = image(g, queue[0])
                if s not in component:
                    component.add(s)
                    queue.append(s)
            queue.popleft()
        members.append(component)
        comp.update(dict.fromkeys(component, len(members)-1))
    origin = comp[(0,2,8,10)]
    conditional = {comp[p] for p in planes if all(not x&12 for x in p if not x&1)}
    direct = {comp[p] for p in planes if all(not x&12 for x in p)}
    assert origin not in conditional
    print("Two-site baseline plane components", sorted(map(len, members)))
    print("Conditional and unconditional component sizes",
          sorted(len(members[i]) for i in conditional), sorted(len(members[i]) for i in direct))
    counts = Counter()
    oracle = Counter()
    for columns in permutations(range(1, 16), 4):
        g = by_columns(columns)
        if not g:
            continue
        # Predicted minimum uses at any stock from the Q defect and its polar.
        d = tuple(Q[x] ^ Q[g[x]] for x in ALL)
        nonrad = [x for x in ALL if any(d[x ^ y] ^ d[x] ^ d[y] for y in ALL)]
        predicted = -1 if not nonrad else 1 if any(not d[x] for x in nonrad) else 2
        # Reachable with one or two uses on just the original two sites.
        curr = {origin}
        measured = []
        for _ in [1, 2]:
            curr = {comp[image(g, p)] for i in curr for p in members[i]}
            measured.append((bool(curr & conditional), bool(curr & direct)))
        def first(i):
            return next((j for j, m in enumerate(measured, 1) if m[i]), -1)
        counts[predicted, first(0), first(1)] += 1
        if predicted == 2:
            oracle[d] += 1
            assert {x for x in ALL if not d[x]} == set(ALL) - set(nonrad)
    assert counts == {(-1,-1,-1):720, (1,1,1):19008, (2,2,2):432}
    print("Minimum calls (any stock predicted, two sites conditional, two sites unconditional)")
    print(sorted(counts.items()), "(-1 means no detection in the test)")
    print("Two-call defects, multiplicities", len(oracle), sorted(oracle.values()))
    print("Two-call witness outputs (u,v), (q1,p1,q2,p2) for short and long word")
    for u, v in product(range(2), repeat=2):
        def output(word):
            x = 2*u + 8*v
            for name in word.split():
                x = (F if name == "F" else GATES[name])[x]
            return tuple((x >> i) & 1 for i in range(4))
        short = output("H1 F H2 F H1")
        long = output("H1 F H2 C21 F H1 C12")
        assert short == (v,u,v,v) and long == (0,0,v,u^v)
        print((u,v), short, long)

# Swap of the two visible wires has three orbits on profiles.
ORBITS = ((0,), (1,2), (3,))

def partitions(items):
    if not items:
        yield ()
        return
    for parts in partitions(items[1:]):
        yield (items[:1],) + parts
        for i, block in enumerate(parts):
            yield parts[:i] + (items[:1] + block,) + parts[i+1:]

def passive_counts(fix_first):
    # A component includes profiles joined by either gate or by wire swap.
    # Within an invariant block, each of the two labelled tables is of the
    # indicated type. I is the intersection.
    def total(block, kind):
        qs = [x for i in block for x in ORBITS[i]]
        sizes = [len(qs)]
        if fix_first:
            sizes = [sum(x//2 == b for x in qs) for b in [0, 1]]
        def number(m):
            if kind == 'U':
                return factorial(m) * 24**m
            if kind == 'E':
                return factorial(2*m) * 4**m
            return factorial(m) * 8**m
        return prod(number(n) for n in sizes)**2
    def connected(block, kind):
        return sum((-1)**(len(p)-1) * factorial(len(p)-1)
                   * prod(total(t,kind) for t in p) for p in partitions(block))
    def both_types(count, block):
        return count(block, 'U') + count(block, 'E') - count(block, 'I')
    all_orbits = (0,1,2)
    overall = factorial(8)**4 if fix_first else factorial(16)**2
    never = both_types(total, all_orbits)
    contributions = [prod(both_types(connected, t) for t in partition)
                     for partition in partitions(all_orbits)]
    two_protected = sum(contributions)
    print("Fixed first visible", fix_first, "component partition terms", contributions)
    print("Minimum 2, minimum 3, protected", overall-two_protected, two_protected-never, never)

def free_log():
    # The log reads every q except the fixed target after each step.
    # Include all choices of partner, even for a spectator role.
    for n in [2, 3]:
        words = [(i,j,g) for i,j in permutations(range(n), 2) for g in ('H1','C12')]
        def act(x, gate):
            i,j,g = gate
            a, b = 2*i, 2*j
            pair = (x >> a & 3) | (x >> b & 3) << 2
            delta = GATES[g][pair] ^ pair
            return x ^ (delta & 3) << a ^ (delta >> 2) << b
        # The target is the first site. For linear words, known initial q
        # translates all rows, so test just q = 0 and multiply counts.
        start = [sum(2*y << (2*i) for i,y in enumerate(bits))
                 for bits in product([0,1], repeat=n)]
        visibility = sum(1 << (2*i) for i in range(1,n))
        print(n, "sites, exterior passive history")
        for length in range(4):
            wins = 0
            for seq in product(words, repeat=length):
                rows = start
                for gate in seq:
                    rows = [z for x in rows if not ((z:=act(x, gate)) & visibility)]
                wins += all((x&3)==0 for x in rows)
            print("length, successes, cases", length, wins*(2**n), len(words)**length*(2**n))

# Recovery with three distinct classes. One digit per input in a trial
# denotes an output and a successor (0..5) or illegality (6).
STATES = (0,1,2)
PAIRS = tuple(combinations(STATES,2))
def diagnosis():
    def shortest(menu, pair):
        # Unroll all common actions until two particular starts split
        # or the same joint state recurs. Include actual mergers.
        queue = deque([(0,pair)])
        seen = set()
        while queue:
            cost, p = queue.popleft()
            if p in seen:
                continue
            seen.add(p)
            for action in menu:
                x, y = (action[i] for i in p)
                if max(x,y) == 6:
                    continue
                if x//3 != y//3:
                    return cost + 1
                queue.append((cost+1, tuple(sorted((x%3, y%3)))))
        return None

    def brute(menu):
        # The first informative binary question leaves a singleton and
        # a pair. A common constant first output either merges some starts
        # or leaves all three possible again, so can never improve the cost.
        options = []
        for a in menu:
            if max(a) == 6 or len({x//3 for x in a}) == 1:
                continue
            i,j = next((i,j) for i,j in PAIRS if a[i]//3 == a[j]//3)
            distance = shortest(menu, (a[i]%3,a[j]%3))
            if distance:
                options.append(distance+1)
        return min(options, default=-1)

    # Separately compute the safe-test fixed point on sets of residuals.
    sets = PAIRS + (STATES,)
    actions = tuple(product(range(7),repeat=3))
    def children(a,k):
        if any(a[i]==6 for i in k) or len({a[i] for i in k}) != len(k):
            return None
        return tuple(tuple(sorted(a[i]%3 for i in k if a[i]//3==bit)) for bit in [0,1])
    table = {a:{k:children(a,k) for k in sets} for a in actions}
    def depth(menu):
        reached = {(), (0,), (1,), (2,)}
        for d in range(1,5):
            extra = {k for k in sets if k not in reached and
                     any((ch:=table[a][k]) and ch[0] in reached and ch[1] in reached
                         for a in menu)}
            if not extra:
                return -1
            if STATES in extra:
                return d
            reached.update(extra)
        raise AssertionError()
    counts = Counter()
    safe = 0
    for menu in combinations_with_replacement(actions,2):
        d = brute(menu)
        assert d == depth(menu)
        counts[d] += 1
        if all(table[a][STATES] for a in menu) and len({tuple(a[i]//3 for a in menu)
                                                       for i in STATES})==3:
            # Check existence of the same two primitive trials on all starts.
            assert any(len({(a[i]//3,b[a[i]%3]//3) for i in STATES})==3
                       for a,b in product(menu, repeat=2))
            assert d == 2
            safe += 1
    print("Menus by exact adaptive depth (-1 means impossible)", sorted(counts.items()))
    print("Every trial total and safe, each pair immediately separable, fixed list succeeds", safe)

def nonlinear_check():
    # This part uses q + 8*p for the six-bit state.
    def shear(x):
        a,b,c = ((x >> j) & 1 for j in range(3))
        return x ^ ((a^b^c^(b&c)) << 3) ^ ((b^c^(a&c)) << 4) ^ ((c^(a&b)) << 5)
    def q(x):
        return (x & (x>>3)).bit_count() % 2
    values = range(64)
    assert all(shear(shear(x))==x for x in values)
    assert shear(1)^shear(2) != shear(3)^shear(0)
    assert all(q(shear(x)^shear(y)) ^ q(x^y) == int((x^y)&7 != 0)
               for x in values for y in values)
    def H(x,i):
        flip = ((x >> i) ^ (x >> (i+3))) & 1
        return x ^ (flip * (9<<i))
    def C(x,i,j):
        return x ^ (((x>>i)&1)<<j) ^ (((x>>(j+3))&1)<<(i+3))
    gates = [tuple(H(x,i) for x in values) for i in range(3)]
    gates += [tuple(C(x,i,j) for x in values) for i,j in permutations(range(3),2)]
    def closure(seeds):
        supports = set(seeds)
        todo = deque(supports)
        while todo:
            old = todo.popleft()
            for g in gates:
                new = image(g, old)
                if new not in supports:
                    supports.add(new)
                    todo.append(new)
        return supports
    before = closure([tuple(a+8*b for b in range(8)) for a in range(8)])
    after = closure(tuple(sorted(map(shear,rows))) for rows in before)
    # All target subsets follow by final site exchanges.
    for k in [1,2,3]:
        mask = (1<<k)-1
        for rows in after:
            cells = Counter(x & ~mask & 7 for x in rows)
            joint = Counter((x & ~mask & 7, x & (9*mask)) for x in rows)
            assert all(m * (2**k) == cells[c] for (c,t),m in joint.items())
    end = []
    for x in range(0,64,8):
        z = H(x,0)
        z = H(shear(z),1)
        z = C(z,1,0)
        z = C(H(shear(z),0),0,1)
        end.append(z)
    assert all((x&9)==0 for x in end) and len(set(end))==8
    print("Nonlinear shear, supports before, after one use", len(before),len(after))
    print("Two uses with q=000, terminal states in q+8p coding",end)

if __name__ == "__main__":
    linear_checks()
    nonlinear_check()
    for flag in [False,True]:
        passive_counts(flag)
    free_log()
    diagnosis()
