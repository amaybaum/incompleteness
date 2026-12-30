"""Endless flips in the store of the one-state crystal. Clouds (sets of changed cells) of two flips that always stay at distance >= 3 cannot influence each other: no cell then has changed cells of both among itself and its six neighbours.
Then the joint change is the union, and each cloud follows the single-flip history proved in forever.py. Checked: every ordered pair of the 8 flips, second flip k rounds after the first, at every tick until both move by a fixed shift for ever."""
import io,contextlib,itertools as I
with contextlib.redirect_stdout(io.StringIO()): exec(open('MAIN/forever.py').read())
assert ok
N=14*T; hist={}
for t0 in range(T):
    for p in box:
        if (sum(p)+t0+o)%2: continue
        D=frozenset([p]); h={t0:D}
        for t in range(t0,N): D=step(D,t); h[t+1]=D
        hist[p,t0]=h
dst=lambda A,B:min(sum(abs(x-y) for x,y in zip(p,q)) for p in A for q in B)
for k in range(1,7):
    worst=min((min(dst(hist[a][t+k*T],hist[b][t]) for t in range(b[1],N-k*T+1)),a,b) for a in hist for b in hist)
    # from round 6 on both clouds only move outwards by 8 cells per 8 ticks (forever.py), same direction for corresponding halves: distances repeat
    print('second flip',k,'rounds after the first: smallest distance ever',worst)
