"""Challenge on the same 462-coordinate window, using the two named shells.
Compare 16 original cut inputs x 4 shell marks. No extra horizon.
"""
from contextlib import redirect_stdout
import io
with redirect_stdout(io.StringIO()):
    import local as L
    import cones as C
from collections import Counter
def shell(n):
    s={(-i,-j,i+j-n) for i in range(n+1) for j in range(n-i+1)}
    assert all(not C.covered(C.trace([(p,6)]),C.everything) for p in s)
    return s
def conflicted(h,x,y):
    # Original form, including I[-1] rather than the transformed O[0] constraint.
    required=[{L.I} if x else set(),
        {L.opp(a) for a in L.units}|{L.P,L.J}|({L.I} if y else set()),
        {p for p in L.diag if sum(p)==-2}|{L.P}]
    support=[{L.I},set(L.near(L.O))|set(L.near(L.I))-{L.O},set(L.near(L.O))|L.diag|{L.I2,L.J2,L.K2}]
    return [(t,len((h[t]&support[t+1])^required[t+1])) for t in (-1,0,1)]
L3,L4=shell(3),shell(4)
print("Shell sizes",len(L3),len(L4))
cnt=Counter()
for w in L.dice(4):
    orig=L.trial(*w)
    data=[]
    for x,y in L.dice(2):
        h={6:orig[6]|(L3 if y else set())|(L4 if x else set()),7:orig[7]}
        for i in range(5,-2,-1): h[i]=L.nxt(h[i+2],h[i+1])
        for i in range(1,13):
            new=L.nxt(h[i-2],h[i-1])
            if i<=7: assert h[i]==new
            h[i]=new
        X,Y=(int(L.O in h[i]) for i in (2,3))
        assert all((p in h[t])==(p in orig[t]) for p,t in C.writes+C.reads)
        k=conflicted(h,X,Y)
        cnt[X,Y,x,y,all(n==0 for t,n in k)]+=1
        data.append((x,y,X,Y,[n for _,n in k]))
    print('R6,P6,R7,P7',w,'shell4,3, observed X,Y, K conflict counts at -1,0,1',data)
print("X,Y,x,y,archive match",dict(cnt))
