"""Two ticks of the pinned binary and rounded rules on a sparse infinite background."""
from itertools import product

A,B = (0,0,0), (8,0,0)
PX,PY = (1,0,0), (10,0,0)

def neighbors(u):
    for i in range(3):
        for s in (-1,1):
            v = list(u)
            v[i] += s
            yield tuple(v)

def rule(t,q):
    assert q in (2,8)
    return t if q == 2 else (t+1)//3

def advance(prev,now,q):
    # Only these sites may have nonzero next digits on the zero background.
    region = set(prev) | {v for u in now for v in neighbors(u)}
    out = {u:(rule(sum(now.get(v,0) for v in neighbors(u)),q)-prev.get(u,0))%q
           for u in region}
    return {u:v for u,v in out.items() if v}

def shot(q,rr,kk,xx,yy):
    # Two free prior digits rr,kk. xx=0,+ phase and xx=1,- phase.
    # yy=0 corresponds to Z and yy=1 to X in the comparison.
    neg = {A:kk}
    zero = {A:rr,B:rr^kk,PX:xx*(1 if q==2 else 3),PY:yy*(1 if q==2 else 6)}
    one = advance(neg,zero,q)
    two = advance(zero,one,q)
    restored = advance(two,one,q)
    assert restored == {u:v for u,v in zero.items() if v}
    r = (-1)**restored.get(A,0)
    a = (-1)**one.get(A,0)
    b = (-1)**two.get(B,0)
    assert (r,a,b)==((-1)**rr,(-1)**(kk^xx),(-1)**(rr^kk^yy))
    return r,a,b

def main():
    for q in (2,8):
        for rr,kk in product(range(2), repeat=2):
            score = 0
            for xx,yy in product(range(2), repeat=2):
                r,a,b = shot(q,rr,kk,xx,yy)
                score += a*b if yy == 0 else -((-1)**xx)*r*a*b
            assert score==2
        print('q',q,'16 launches, pointwise score 2, original slice recovered')
    # Transcribed out(T,opp), ObservationCycle.lean, no trajectory claim here.
    lags = [[(-12,348,488),(-12,468,590)],[(280,374,518),(280,494,620)]]
    for band,msg in product(range(2), repeat=2):
        _,s,t = lags[band][msg]
        gap = t-s
        assert (gap<130)==bool(msg)
        assert gap==140-18*msg+4*band
        print('phase band',band,'message',msg,'outgoing spacing',gap)

if __name__=='__main__':
    main()
