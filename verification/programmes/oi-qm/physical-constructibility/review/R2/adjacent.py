"""R2. Attack the adjacent installation with independent launches and fresh stock."""
from pathlib import Path
from runpy import run_path
import json

m = run_path(str(Path(__file__).with_name('routing.py')))
Field, span, cost, benchmark = [m[n] for n in ('Field','span','cost','benchmark')]
assert __debug__

def check():
    g = Field()
    g.ring()
    a,b,kick = [g.pair(31,i)[0] for i in (8,9,8)]
    clock,query = g.add(45),g.add(45)
    def echo(path,d):
        return [path[d-2],path[d]]
    def read(nodes):
        return g.pair(1,*nodes)[0][0]
    u = echo(b,5) + echo(b,11)
    v = echo(b,10) + echo(a,11)
    x,y,r = read(u),read(v),read(u+[query[25],query[27]])
    ax,ay,ar = [g.pair(31,i)[0] for i in (x,y,r)]
    gate = read(echo(ax,2)+echo(ay,2))
    reply = read(echo(ar,2))
    assert g.cost()==[484,512,8] and len(g.mates)==191
    # Independent basis directions for two launches, two requests, clock
    # and kick, costed separately. No exterior erasure on source replacement.
    for replace in (False, True):
        z = benchmark(g)
        z[0][clock[12]]=z[1][clock[11]]=z[0][clock[0]]=1<<26
        if not replace:
            z[0][kick[2]]=1<<27
        shifted = (z[0].copy(),z[1].copy())
        shifted[0][query[12]]=shifted[1][query[11]]=1<<28
        shifted[0][query[0]]=1<<29
        outside = set(g.vertices)-set(query)
        for t in range(31):
            q,p=z
            if t in [10,22]:
                assert q[query[22]]==p[query[21]]==0
                q[query[22]]=p[query[21]]=1<<(28+(t==22))
            if t==12 and replace:
                for state in [z,shifted]:
                    state[0][:12],state[1][:12]=[row[:12] for row in benchmark(g,1)]
            assert all(q[i]==shifted[0][i] and p[i]==shifted[1][i] for i in outside)
            assert bool(q[clock[26]])==(t in [14,26])
            if t in [9,10]:
                assert len(span(q[v] & 8191 for v in a[:t]+b[:t]))==t+3
            for start in [14,26]:
                j=1<<(28+(start==26))
                f=1<<(13*(replace and start==26))
                target = [f,2*f,f^j]
                if t==start:
                    assert [q[k] for k in [x,y,r]]==target
                if t==start+1:
                    assert [p[k] for k in [x,y,r]]==target
                if t in [start+1,start+2]:
                    assert [q[w[t-start-1]] for w in [ax,ay,ar]]==target
                if t==start+2:
                    assert [q[gate],q[reply]]==[3*f,f^j]
            z=g.step(z)
            shifted=g.step(shifted)
    # Free initial slots. Check the required stock after installing all external consumers.
    state=g.symbolic()
    h=list(g.history(state,16))
    equal = [row[i]^row[j] for row in state for i,j in g.mates]
    source = [state[0][i] for i in range(1,11)]+[state[1][11]]
    aux = [h[t][0][i]>>24<<24 for i,t in [(x,14),(y,14),(gate,16),(r,14)]]
    assert [s.bit_count() for s in aux[:2]]==[85,107]
    for i in range(5):
        assert cost(source+equal+aux[:i])==[393+i,i]
    # A deliberate misload. No reader clipping.
    bit=state[0][x]
    first=next(t for t,(q,p) in enumerate(h) if any(v&bit for v in q[:12]))
    assert first==5
    return dict(graph=g.cost(), first_misload=first, two_records_pairing_rank=4,total_checks_with_ring=395)

print(json.dumps(check()))
