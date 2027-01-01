"""R1 local probes for the preset and the delayed transcript."""
from runpy import run_path
from json import dumps
from collections import Counter

r = run_path('attack.py')
Graph,q,p,rank=[r[name] for name in ('Experiment','q','p','rank')]
ring,stock=r['ring_mask'],r['ring_mask']^sum(r['given'])

def trial():
    bare=Graph().run(30)
    erased=bare[3][0][8]
    assert erased&stock==q(11)^p(6)^p(8)^p(10)
    assert bare[3][0][10]&p(8) and erased&p(10)
    # Erasure at the cut, then a fresh direct simulation of the ring.
    Q,P=bare[3][0][:],bare[3][1][:]
    Q[8]=0
    log=[bare[t][0][9] for t in range(3)]
    for _ in range(9):
        log.append(Q[9])
        Q,P=[P[i]^Q[i-1]^Q[(i+1)%12] for i in range(12)],Q
    assert (log[3]^log[9])&stock==q(0) and log[4]&stock==p(0)
    # Every one-vertex enlargement with arbitrary adjacency to the ring.
    best=Counter()
    for mask in range(4096):
        g=Graph()
        v=g.vertex()
        for i in range(12):
            if mask>>i&1: g.link(i,v)
        s=g.run(3)[3][0]
        reset=s[8]&stock
        collateral=(s[10]^bare[3][0][10])&stock
        assert reset or collateral
        assert bool(s[8]&p(10))==bool(s[10]&p(8))
        best['raw_zero' if not reset else 'nonconstant']+=1
    g=Graph()
    v=g.vertex()
    for i in (6,8,10): g.link(v,i)
    z=g.run(30)
    assert not (z[3][0][8]&stock) and z[3][0][8]&q(7)
    assert z[3][1][v]&stock==erased&stock
    assert z[4][0][9]&stock==bare[4][0][9]&stock
    tape=[w[0][9]&stock for w in z]
    assert [rank(tape+tail) for tail in ([],[q(0)],[p(0)])]==[11,11,12]
    # The separate 640-site delayed log. Cancel parallel edges mod two.
    h=Graph()
    lanes={i:h.paths(31,[i],31) for i in (0,5,6,8,9,10,11)}
    def detector(inputs):
        taps=Counter(v[t] for v,d in inputs for t in (d-1,d+1))
        return h.paths(1,[v for v,m in taps.items() if m&1],1)[1]
    shifts=((6,-1),(8,-1),(10,-1),(5,0),(6,1),(8,1),(0,1),(11,2))
    Z=detector([(lanes[9],2)]+[(lanes[i],2+t+dt) for i,dt in shifts
                                for t in (4,6,8,10)])
    bus=h.paths(31,[Z],31)
    X=detector([(bus,13),(bus,7)])
    Y=detector([(bus,12)])
    use=detector([(h.paths(31,[i],31),2) for i in (X,Y)])
    s=h.run(30)
    assert len(h.edges)==640
    assert all(s[t][0][i]&ring==bare[t][0][i] for t in range(31) for i in range(12))
    assert all(s[t+2][0][Z]&stock==s[14][0][bus[12-t]]&stock==log[t]&stock for t in range(12))
    first=next(t for t in range(12) if (s[t+2][0][Z]^log[t])&q(6))
    assert first==3
    assert [s[t][0][i]&stock for t,i in ((18,X),(18,Y),(20,use))]==[q(0),p(0),q(0)^p(0)]
    # Reinject independent source coordinates on each subsequent time slice.
    for cut in range(14,21):
        for t,i in ((18,X),(18,Y),(20,use)):
            if cut<=t: assert not s[t-cut][0][i]&ring
    return dict(one_vertex=best,raw_tape_rank=11,synthetic_vertices=len(h.edges),
                wider_failure_index=first,synthetic_log_length=len(log))

if __name__=='__main__':
    assert __debug__
    print(dumps(trial(),sort_keys=True,indent=2))
