"""All subsets of available sum tests on four labelled carriers.

Use p=2 or 3. For p=3 also test the extension with difference gates.
A repeated reading contributes the same equation. For each graph enumerate
the complete output partition, then test every coordinate and permitted
pair reading on the zero fibre. Translation carries this to every fibre.
"""
from itertools import product, combinations
from collections import Counter
from time import process_time

def check(p, signs):
    pairs = list(combinations(range(4), 2))
    tests = [(i, j, s) for i, j in pairs for s in signs]
    states = list(product(range(p), repeat=4))
    vals = [tuple((x[i] + s*x[j]) % p for i, j, s in tests) for x in states]
    graphs = all_states = fibres = rooted = 0
    counts = Counter()
    for mask in range(1 << len(tests)):
        graphs += 1
        chosen = [t for t in range(len(tests)) if (mask >> t) & 1]
        adj = [[] for i in range(4)]
        for t in chosen:
            i, j, s = tests[t]
            adj[i].append((j, -s))
            adj[j].append((i, -s))
        coeff = [None]*4
        groups = [None]*4
        free = set()
        for root in range(4):
            if coeff[root] is not None:
                continue
            stack = [root]
            coeff[root] = 1
            groups[root] = root
            free.add(root)
            while stack:
                i = stack.pop()
                for j, gain in adj[i]:
                    value = (coeff[i]*gain) % p
                    if coeff[j] is None:
                        coeff[j] = value
                        groups[j] = root
                        stack.append(j)
                    elif coeff[j] != value:
                        free.discard(root)
        outcomes = [tuple(v[t] for t in chosen) for v in vals]
        hist = Counter(outcomes)
        assert set(hist.values()) == {p**len(free)}
        kernel = [i for i, outcome in enumerate(outcomes) if not any(outcome)]
        assert len(kernel) == p**len(free)
        all_states += len(states)
        fibres += len(hist)
        rooted += int(len(free) == 0)
        counts[len(free)] += 1
        def compare(values, fixed):
            freq = Counter(values)
            want = {0:len(kernel)} if fixed else dict.fromkeys(range(p), len(kernel)//p)
            assert freq == want
        for i in range(4):
            compare([states[k][i] for k in kernel], groups[i] not in free)
        for t, (i, j, s) in enumerate(tests):
            fixed = all(((int(groups[i] == root)*coeff[i] +
                          int(groups[j] == root)*coeff[j]*s) % p) == 0 for root in free)
            compare([vals[k][t] for k in kernel], fixed)
    print(p, signs, 'graphs', graphs, 'graph-state pairs', all_states, 'fibres', fibres,
          'all labels fixed', rooted, 'graphs by free roots', sorted(counts.items()))
    # Exhaust all ordered pair inputs for each table, then test positive powers.
    pair_states = list(product(range(p), repeat=4))
    def C(a,x,b,y): return (a,x,(b+a)%p,(y+a)%p)
    def H(a,x,b,y): return (a,x,(b+x+y)%p,y)
    for gate in (C,H):
        assert len({gate(*w) for w in pair_states}) == p**4
        for w in pair_states:
            z = w
            for _ in range(p):
                z = gate(*z)
            assert z == w
    assert all((sum_x + delta) % p == 2*x % p
               for x,y,z in product(range(p),repeat=3)
               for sum_x in [(x+y)%p] for delta in [(x+z)-(y+z)])
    assert len({((x+y)%p, (x-y)%p) for x,y in product(range(p), repeat=2)}) == (p if p==2 else p*p)
    # C, H, inverse C, inverse H increments just the visible target for a=1.
    for a,x,b,y in pair_states:
        w = H(*C(a,x,b,y))
        for gate in (C,H):
            for _ in range(p-1):
                w = gate(*w)
        assert w == (a,x,(b+a)%p,y)
    for v in range(p):
        assert Counter((v+x+y)%p for x,y in product(range(p), repeat=2)) == dict.fromkeys(range(p), p)

def check_disturbance():
    def W(a,x,b,y): return (a,x^y,b^x^(a*y),y)
    for a,x,b,y in product(range(2),repeat=4):
        state = (a,x,b,y)
        first = W(*state)
        second = W(*first)
        assert second == (a,x,b^y,y)
        y_read = second[2]^b
        assert x == (first[2]^b^(a*y_read))
        assert W(*W(*second)) == state
    print("16 disturbed inputs recovered and restored")

if __name__ == '__main__':
    start = process_time()
    check(2, (1,))
    check(3, (1,))
    check(3, (1,-1))
    check_disturbance()
    print('All checks passed. CPU seconds %.3f' % (process_time()-start))
