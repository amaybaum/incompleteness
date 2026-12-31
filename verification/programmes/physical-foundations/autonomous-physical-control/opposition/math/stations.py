"""Independent event-coordinate audit of the two-station deterministic circuit.
Use integer masks for affine expressions in all unused hidden bits. Constant one
is bit zero. Give every unneeded sensed p output its own fresh formal variable.
Identity of a passing work body remains a plain label used only by the checks.
"""
from itertools import count, product


def trial(c,k,l,inputs):
    # For each moving wire w use the conserved intercept x - speed(w)*t.
    free = (1 << i for i in count(1))
    sites = {}
    ops = {}
    charges = set()

    def put(w, x, q, tag, p=None):
        assert (w,x) not in sites
        sites[w,x] = [tag,q,next(free) if p is None else p]
    put('M',0,0,'meter')
    put('A',0,k^l,'control')
    put('A',1,1,'helper')
    for j,(a,h) in enumerate(inputs):
        t = 14*j
        put('U',-t,a,('specimen',j),h)
        put('B',-t-8,k,('correction',j))
        put('B',-t-13,0,('copy',j))
        for d in (3,7,9):
            put('W',t+d,0,(d,j))
        word = ['XTU','SATWX','HT','CTM','HT','SAMWX','SMATC',
                'CTW','CBT','HT','CTM','HT','XTW','SAMWX']
        for d,letter in enumerate(word):
            ops[t+d] = [letter,c if d == 6 else 0]
        for x,s in [(0,6),(1,2),(1,6),(1,7),(1,14)]:
            charges.add((x,t+s))

    def wire(w):
        return w, x + t*((w=='W') - (w=='U' or w=='B'))

    uses = []
    for t in range(14*len(inputs)+1):
        for x in (-2,0,1):
            event = ['CWB',0] if x == -2 else ops.get(t-x)
            if event is None:
                continue
            op = event[0]
            if op[0] == 'S':
                _,i,u,v,g = op
                y = sites.get(wire(i))
                if (x,t) not in charges or y is None:
                    continue
                charges.remove((x,t))
                assert y[1] in (0,1)
                if x == 0:
                    assert i == 'M' and event[1] == c
                    y[2] ^= (k,l)[y[1]]
                else:
                    y[2] = next(free)
                event[1] ^= y[1]
                if event[1] != (1^c if i == 'M' else 1):
                    continue
                op = g+u+v
            i = wire(op[1])
            src = sites.get(i)
            if op[0] == 'H':
                if src is not None:
                    src[1],src[2] = src[2],src[1]
                continue
            j = wire(op[2])
            dst = sites.get(j)
            if op[0] == 'X':
                sites[i],sites[j] = dst,src
            elif src is not None and dst is not None:
                assert op[0] == 'C'
                src[2] ^= dst[2]
                dst[1] ^= src[1]
                if x == -2:
                    uses.append((t,src[0],dst[0]))
    assert not charges
    assert uses == [(14*j+11,(9,j),('copy',j)) for j in range(len(inputs))]
    for j,(a,h) in enumerate(inputs):
        t = 14*j
        assert sites['W',t+12] == [('specimen',j),a,h]
        assert sites['W',t+9][:2] == [(9,j),h]
        assert sites['B',-t-13][:2] == [('copy',j),h]
    assert sites['M',0][:2] == ['meter',0]
    assert sites['A',0][:2] == ['control',k^l]
    assert sites['A',1][:2] == ['helper',1]
    assert not any(sites.get(k) for k in [('T',0),('T',1),('M',1)])


if __name__ == '__main__':
    ran = 0
    for c,k,l in product(range(2),repeat=3):
        for inputs in product(tuple(product(range(2),repeat=2)),repeat=3):
            trial(c,k,l,inputs)
            ran += 1
    print('three consecutive blocks, affine traces', ran)
    print('W intercepts relative to block start, report 9 and specimen 12')
    print('reader at -2, report at 11 and specimen at 14, separation 3')
