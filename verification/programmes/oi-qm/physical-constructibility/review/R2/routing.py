"""R2. Rebuild selected A and B controls and a fresh repeated train."""
import json
from runpy import run_path
from pathlib import Path
m = run_path(str(Path(__file__).with_name('return_check.py')))
Field, span, cost = (m[n] for n in ('Field','span','cost'))
assert __debug__

def benchmark(graph, number=0):
    q,p = graph.blank()
    q[0],p[0],q[11] = [v<<(13*number) for v in [1,2,4]]
    for i in range(1,11):
        p[i] = 4<<(13*number+i)
    return q,p

def preset():
    ring = Field()
    ring.ring()
    passive = list(ring.history(benchmark(ring),30))
    d = 4 ^ (4<<6) ^ (4<<8) ^ (4<<10)
    assert passive[3][0][8] == d
    assert passive[3][0][10] & (4<<8)
    v = [q[9] for q,p in passive[:12]]
    dims = [len(span(v+rows)) for rows in ([],[1],[2],[d],[2,d],
            [q[8] for q,p in passive[:12]])]
    assert dims == [8,8,9,9,9,13]
    ideal = list(ring.history(benchmark(ring),3))
    ideal[3][0][8]=0
    ideal.extend(list(ring.history(ring.step(ideal[3]),7)))
    assert len(span(ideal[3][0]+ideal[3][1])) == 13
    assert [t for t in range(12) if ideal[t][0][9]!=v[t]] == [4,6,8,10]
    assert (ideal[3][0][9]^ideal[9][0][9],ideal[4][0][9]) == (1,2)
    ctrl = Field()
    ctrl.ring()
    aux = ctrl.add()[0]
    for i in [6,8,10]:
        ctrl.link(aux,i)
    active = list(ctrl.history(benchmark(ctrl),30))
    assert active[3][1][aux] == d and active[3][0][8] == 0
    assert [i for i in range(12) if active[3][0][i]!=passive[3][0][i]] == [6,8,10]
    assert active[4][0][9] == passive[4][0][9]
    vals = [q[9] for q,p in active[:26]]
    assert [len(span(vals+[z])) for z in [0,1,2]] == [11,11,12]
    # Explicit quiet-at-9 direction with Y=1. It suffices for all lags by dimension 26.
    witness = next(i for i in range(2,8192,4) if all((h&i).bit_count()%2==0 for h in vals))
    # Real impulse and subsequent reflection on long paired paths.
    kick = Field()
    kick.ring()
    path = kick.pair(31,8)[0]
    state = benchmark(kick)
    state[0][path[2]]=8192
    gate = list(kick.history(state,80))
    departures = [t for t,(q,p) in enumerate(gate)
        if q[path[0]] ^ q[kick.mates[0][1]]]
    assert departures[0]==2 and len(departures)>1 and departures[1]>30
    q,p = passive[3][0].copy(),passive[3][1].copy()
    q[8]^=8192
    justified = list(ring.history((q,p),departures[1]-3))
    assert all(s[:12]==e for t,z in enumerate(justified) for s,e in zip(gate[t+3],z))
    # Reconstruct the delayed imitation from the initial-impulse filters r_i.
    g = Field()
    g.ring()
    wires = {i:g.pair(31,i)[0] for i in (0,5,6,8,9,10,11)}
    # Formal taps at missing root 7 must cancel before any edge is installed.
    wires[7] = list(range(-31,0))
    def detector(inputs):
        taps = set()
        for w,lag in inputs:
            taps.symmetric_difference_update([w[lag-2],w[lag]])
        assert min(taps)>=0
        return g.pair(1,*sorted(taps))[0][0]
    feeds = [(wires[9],2)]
    for lag in (6,8,10,12):
        for i in (6,8,10,11):
            off = lag - int(i!=11)
            feeds.extend([(wires[i],off),(wires[i],off+2),
                (wires[i-1],off+1),(wires[(i+1)%12],off+1)])
    z = detector(feeds)
    saved = g.pair(31,z)[0]
    x,y = detector([(saved,13),(saved,7)]),detector([(saved,12)])
    u = detector([(g.pair(31,x)[0],2),(g.pair(31,y)[0],2)])
    assert g.cost() == [640,688,20]
    synth = list(g.history(benchmark(g),20))
    assert [synth[t+2][0][z] for t in range(12)] == [row[0][9] for row in ideal]
    assert [synth[14][0][i] for i in saved[:12][::-1]] == [row[0][9] for row in ideal]
    assert (synth[18][0][x],synth[18][0][y],synth[20][0][u]) == (1,2,3)
    assert all(q[:12]==passive[t][0] for t,(q,p) in enumerate(synth))
    wide = list(g.history(g.symbolic(),13))
    unc = list(ring.history(ring.symbolic(),3))
    unc[3][0][8]=0
    unc.extend(list(ring.history(ring.step(unc[3]),7)))
    mismatch = [t for t in range(12) if (wide[t+2][0][z]^unc[t][0][9]) & (1<<12)]
    assert mismatch[0]==3
    return dict(dimensions=dims,static_all_time_hidden_Y=witness,
        kick_force=departures,synthetic_wider_failure=mismatch[0])

def reader(mode, broken=False):
    g = Field()
    g.ring()
    a,b = [g.pair(35,i)[0] for i in (8,9)]
    query, bias, clock = g.add(16),g.add(16),g.add(17)
    taps = [[], [b[11],b[13],b[5],b[7]], [a[11],a[13],b[10],b[12]]]
    sensors = []
    for i in [1,2,mode]:
        power = [] if len(sensors)<2 else [query[0],bias[0]]
        first,second = g.pair(1,*(taps[i]+power))
        if broken and len(sensors)==1:
            g.edges.remove((second[0],a[11]))
            g.vertices[second[0]].remove(a[11])
            g.vertices[a[11]].remove(second[0])
        for s in [first,second]:
            arm = g.pair(35,s[0])[0]
            if s==first:
                sensors.append(s+arm)
    x,y,r=sensors
    tests = [g.pair(1,x[d],x[d+2],y[d],y[d+2])[0][0] for d in [0,4]]
    z = benchmark(g)
    z[0][clock[-1]],z[0][bias[-1]]=1<<13,1<<14
    baseline = Field()
    baseline.ring()
    check = list(baseline.history(benchmark(baseline),35))
    diff=[]
    for t in range(36):
        q,p=z
        if t==13:
            assert not q[query[2]]
            q[query[2]] = 1<<15
        if q[:12] != check[t][0]:
            diff.append(t)
        if not broken:
            if t==13:
                assert all(q[w[12-h]]==check[h][0][i] for h in range(12) for w,i in [(a,8),(b,9)])
            assert bool(q[clock[0]]) == (t in (16,18))
            if 16<=t<=35:
                d=t-16
                assert [q[w[d]] for w in sensors]==[1,2,mode^(1<<14)^(1<<15)]
            if t in (17,21):
                assert q[tests[(t-17)//4]]==3
            if t==28:
                assert [q[w[0]] for w in [x,y]] == [1,2]
        z=g.step(z)
    if broken:
        assert diff[0]==26
        return dict(unmatched_edge_first_change=diff[0])
    assert not diff
    assert g.cost()==[631,662 if mode else 654,8]
    # Return of a whole basis containing the later query impulse as an independent direction.
    z = g.blank()
    z[0][:12],z[1][:12] = [w[:12] for w in g.symbolic()]
    for k,v in enumerate([query[-1],bias[-1],clock[-1],query[2]]):
        z[0][v]=1<<(24+k)
    h=z
    for _ in range(4896):
        h=g.step(h)
    assert h==z
    # Old query sits in the future Q2 slot exactly at P+13. It need not be gone at P.
    h=benchmark(g)
    old=1<<30
    for t in range(4896+22):
        if t==13:
            h[0][query[2]]=old
        if t==4896:
            assert all(w[:12]==r0[:12] for w,r0 in zip(h,benchmark(g)))
            assert any(r&old for block in h for r in block)
            h[0][:12],h[1][:12]=[w[:12] for w in benchmark(g,1)]
        if t==4896+13:
            assert h[0][query[2]]==old
            h[0][query[2]]=0
            assert not any(r&old for block in h for r in block)
            h[0][query[2]]=1<<29
        if t==4896+16:
            assert [h[0][w[0]] for w in sensors]==[1<<13,2<<13,(mode<<13)^(1<<29)]
        if t in (4896+17,4896+21):
            assert h[0][tests[(t-4896-17)//4]]==3<<13
        h=g.step(h)
    return dict(mode=mode, period_test=4896)

def train(n):
    g = Field()
    length = 16*n+16
    rings = [g.ring() for _ in range(2*n)]
    buses = []
    for bank in range(2):
        src=[]
        for i in range(n):
            r = rings[bank*n+i]
            a = g.pair(length,r[8])[0]
            b = g.pair(length,r[9],a[0])[0]
            src.extend([b[16*i],b[16*i+12]])
        buses.append(g.pair(length,*src)[0])
    comparator = g.pair(length,*[w[2] for w in buses])[0][1]
    time = g.add(3*length+1)
    assert g.cost()[0] == 24*n+8*n*length+9*length+1
    state=g.blank()
    for k,r in enumerate(rings):
        for j,block in enumerate(benchmark(g,k)):
            for i in range(12):
                state[j][r[i]]=block[i]
    deadlines=[16*i+8 for i in range(n)]
    for t in deadlines:
        d = 2*length-1-t
        state[0][time[d]]=state[1][time[d-1]]=1<<(26*n)
    for t,(q,p) in enumerate(g.history(state,length)):
        assert bool(q[time[2*length-1]])==(t in deadlines)
        for i,w in enumerate(deadlines):
            u,v = 1<<(13*i),1<<(13*(n+i))
            if t==w:
                for bus,letter in zip(buses,[u,v]):
                    assert (q[bus[3]],q[bus[2]],p[bus[2]])==(letter,letter<<1,letter)
            if t in [w+1,w+2]:
                assert q[comparator]==(u^v)<<(t-w-1)
    return dict(banks=2, count=n, vertices=g.cost()[0], deadlines=deadlines)

if __name__ == '__main__':
    print(json.dumps(dict(A=preset(), B=[reader(j) for j in range(3)]+[reader(2,True)],
        train=train(5))))
