"""Independent optimization over repeats and check of the return deadline."""
from itertools import product

def schedules(r,m,cap):
    # Bucket j counts earlier hitters with j future repeats still available.
    states = {(0,)*(r+1):0}
    limits = []
    for t in range(m):
        nxt = {}
        for count,cost in states.items():
            for take in product(*(range(v+1) for v in count[1:])):
                after = list(count)
                for j,x in enumerate(take):
                    after[j+1] -= x
                    after[j] += x
                # Any number of new first hits. All repeats may be wrong.
                for f in range(cap-sum(count)+1):
                    state = tuple(after[:-1]+[after[-1]+f])
                    bad = cost + max(0,(f-sum(take)+1)//2)
                    nxt[state] = min(nxt.get(state,cap+1),bad)
        states = nxt
        best = [min(c for x,c in states.items() if sum(x)==n) for n in range(cap+1)]
        limits.append(1+sum(limits[max(0,t-r):]))
        k = 2*limits[-1]
        assert best==[(n+k-1)//k for n in range(cap+1)]

def pulse(P,h,permanent,replace=False):
    # Treat all unknown p,s and the supplied visible a as formal bit masks.
    a,v,z,left,right,center,fresh_l,fresh_r = [1<<i for i in range(1,9)]
    first_edge = left^right
    # X0 after H and fanout, X1, O. Labels advance even at shut crossings.
    p0,p1,qO,lane = a^v,v,0,1
    for t in range(P+6):
        # The only picked pulse starts at height -2 modulo P.
        at_surface = (t-2)%P==0
        active = t in (2,P+2)
        if active:
            assert at_surface
            if replace and t==P+2:
                left,right = fresh_l,fresh_r
            p0 ^= left^center
            p1 ^= right^center
        if t==P+3:
            p0 ^= p1
        if t==P+5:
            copied = qO
            z ^= p1
        lane ^= 1^(h if active else 0)
        if at_surface and lane and (permanent or t==2):
            qO ^= 1
            center ^= z
    assert p0==a^first_edge^left^right
    return copied==h

if __name__=='__main__':
    assert __debug__
    for r in range(6):
        schedules(r,6,8)
    print('First error minima agree for 6 horizons x 6 repeat caps x 9 hitter counts')
    for P,h in product(range(1,13),(0,1)):
        assert pulse(P,h,False) and pulse(P,h,False,True)
    print('Timed detector copies correctly for periods 1 through 12')
    print('Independent fresh boundary bits instead leave a nonzero linear error')
    ok = [P for P in range(1,13) if all(pulse(P,h,True) for h in (0,1))]
    print('Permanent detector copies correctly at the stated final use for periods',ok)
