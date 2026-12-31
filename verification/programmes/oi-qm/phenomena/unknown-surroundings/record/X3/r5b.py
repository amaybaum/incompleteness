"""second pass of the same bit, and second request for another bit: scan of all helper times"""
from r5 import *
rng=np.random.default_rng(3)
X=rng.integers(0,2,(256,14)).astype(np.uint8); T=290
def good(F,skip=()): return all(len(F[j])>=1 for j in range(len(F)) if j not in skip)
base=ticks(dev(X,[std(1)],T=T),X); print("one request",base)
print("-- same bit 1 again, second helper pair at time 'at'")
for at in range(80,150):
    F=ticks(dev(X,[std(1),(1,at)],T=T),X)
    if len(F[1])>=3: print(at,"bit 1 at",F[1],"others read at a fixed tick:",[j for j in range(14) if j!=1 and F[j]], "read on:",good(F),flush=True)
print("-- bit 1, then another bit j2, all helper times")
for h in (28,36):
  for j2 in (2,3,4,5,6,7):
    res=[]
    for d in range(-4,9):
        k,at=std(j2,h); F=ticks(dev(X,[std(1,h),(j2,at+d)],h=h,T=T),X)
        if len(F[j2])>=2 and len(F[1])>=2: res.append((d,F[j2],good(F),len([j for j in range(14) if F[j]])))
    print("h",h,"bits 1 and",j2,"(delay, ticks of j2, all others at fixed ticks?, how many bits):",res,flush=True)
