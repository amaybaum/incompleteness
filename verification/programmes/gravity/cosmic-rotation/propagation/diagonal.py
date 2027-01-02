"""Exact scalar strip pulses on the rounded cubic rule. Python 3.10+, stdlib."""
from itertools import permutations, product
import json

if not __debug__:
    raise RuntimeError("Run without -O")

axes = range(3)
pairs = list(permutations(axes, 2))
tips = [tuple(int(p == i) - int(p == j) for p in axes) for i,j in pairs]


def F(a,b,c):
    C = (1,0,-1,0)
    return ((-1)**b*((a+b)%2)*C[c%4]
            + (-1)**c*((b+c)%4 == 1)*C[a%4]
            + (-1)**a*((c+a)%4 == 3)*C[b%4])


def strip(d,A):
    d %= 16
    return max(0, min(d,A,6+A-d))


def base(r,t,hand):
    if not hand:
        return 2
    return 2 + (1,1,-1,-1)[t%4]*F(hand*r[0],r[1],r[2])


def pulse(r,t,i,j,A):
    return strip(r[i]-r[j],A) if sum(r)==t else 0


def receiver(delta,r):
    v = [0]*3
    for e in tips:
        signal = delta(tuple(a+3*b for a,b in zip(r,e)))
        for p in axes:
            v[p] += e[p]*signal
    return tuple(v)


def replay():
    for A in (1,2,3):
        for d in range(16):
            assert abs(strip(d+1,A)+strip(d-1,A)-2*strip(d,A)) <= 1
    # Test all phases and all spatial residues of the period-four control.
    for r,t,hand in product(product(range(4),repeat=3),range(4),(-1,0,1)):
        assert sum(base(tuple(r[p]+s*(i==p) for p in axes),t,hand)
                   for i in axes for s in (-1,1))==12
        assert base(r,t-1,hand)+base(r,t+1,hand)==4
    # Actual two-slice evolution on the shrinking backward cone of each receiver.
    checks = 0
    for hand,((i,j),e),A in product((-1,0,1),zip(pairs,tips),(1,2,3)):
        kmax=4
        reads={3*k: (k,)*3 for k in range(kmax+1)}
        needed = {t:set() for t in range(-1,3*kmax+1)}
        for t,r in reads.items():
            needed[t].update(tuple(a+3*b for a,b in zip(r,u)) for u in tips)
        for t in range(3*kmax,0,-1):
            needed[t-2].update(needed[t])
            for r in needed[t]:
                x,y,z=r
                needed[t-1].update(((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)))
        prev,now = [{r:base(r,t,hand)+pulse(r,t,i,j,A) for r in needed[t]} for t in (-1,0)]
        for t in range(3*kmax+1):
            if t in reads:
                R=receiver(lambda r:now[r]-base(r,t,hand), reads[t])
                assert R==tuple(2*A*b for b in e)
                checks+=1
            if t==3*kmax: break
            nxt={}
            for x,y,z in needed[t+1]:
                n = (now[x+1,y,z]+now[x-1,y,z]+now[x,y+1,z]+now[x,y-1,z]
                     +now[x,y,z+1]+now[x,y,z-1])
                r=(x,y,z)
                nxt[r]=((n+1)//3-prev[r])%8
                assert nxt[r]==base(r,t+1,hand)+pulse(r,t+1,i,j,A)
            prev,now=now,nxt
    return dict(receivers=checks, backgrounds=3, directions=6, amplitudes=3, times=list(reads))

if __name__ == '__main__':
    print(json.dumps(replay(),sort_keys=True))
