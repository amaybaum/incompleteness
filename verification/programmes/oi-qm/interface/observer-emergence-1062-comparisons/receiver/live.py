"""Robustness during reception. Classify exact return after one tick."""
from receiver import *
region=set(product(range(7),range(4),range(4)))
good=[region.copy() for _ in range(9)]
for b,c in product(bits,repeat=2):
    seq=b,c,0,0
    s=set().union(*(sites(x,ideal(x,0,seq)) for x in range(-16,0)),
                  *(sites(i,v) for i,v in enumerate(end)))
    for t in range(9):
        expected=step(s,t-16)
        good[t]={v for v in good[t] if step(s^{v},t-16)==expected}
        s=expected
for t,ok in enumerate(good):print(t,len(ok),[sum(p[0]==x for p in ok) for x in range(7)])
assert list(map(len,good))==[42,42,42,52,48,64,64,84,72]
print("PASS")
