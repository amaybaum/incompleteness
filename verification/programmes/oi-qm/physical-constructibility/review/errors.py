"""Test the qualification to the retained-table bridge by forward bit planes."""
import json

assert __debug__
N = 8192
ONES = (1 << N)-1
def plane(bit):
    return sum(1 << i for i in range(N) if (i >> bit) & 1)

def wire(menu):
    edges = [(i,(i+1)%12) for i in range(12)]
    for k, taps in enumerate([[8], [9,12], [30,29],
                              [76]+([30] if menu&1 else [])+([29] if menu&2 else [])]):
        for t in (12+16*k,20+16*k):
            edges.extend((z,t) for z in taps)
            edges.extend((a,a+1) for a in range(t,t+7))
    return edges

def step(state,edges):
    q,p = state
    z = p.copy()
    for u,v in edges:
        z[u] ^= q[v]
        z[v] ^= q[u]
    return z,q

def launch(c,h):
    q,p = [0]*77,[0]*77
    q[0],q[11]=plane(0),plane(12)
    p[:11] = [plane(i) for i in range(1,12)]
    # Positive consumer paths start at 44 and 60, depths 8 at 51 and 67.
    q[51],q[67]=c*ONES,h*ONES
    return q,p

def check():
    hits=0
    for menu in range(4):
        edges = wire(menu)
        for c in range(2):
            for h in range(2):
                q,p = launch(c,h)
                baseline = (q[:12],p[:12])
                for tick in range(6):
                    q,p = step((q,p),edges)
                    baseline = step(baseline,edges[:12])
                    assert (q[:12],p[:12]) == baseline
                assert q[76]==0
                u,v=q[30],q[29]
                assert (u,v)==(plane(0),plane(1))
                for j in range(2):
                    b = q.copy()
                    b[76] ^= j*ONES
                    a,r = step((b,p),edges)
                    assert (a[:12],r[:12]) == step(baseline,edges[:12])
                    assert (r[30],r[29]) == (u,v)
                    assert a[44] == u ^ v ^ (c*ONES)
                    assert a[60] == (u if menu&1 else 0) ^ (v if menu&2 else 0) ^ ((j^h)*ONES)
                    hits += N
    return dict(menus=4, ring_starts=N, late_requests=2, tail_pairs=4,
                trials=hits, observed_reply_offsets=[[0,0],[0,1],[1,0],[1,1]],
                ring_equal_through=7, retained_pair_unchanged=True)

print(json.dumps(check(),sort_keys=True,indent=2))
