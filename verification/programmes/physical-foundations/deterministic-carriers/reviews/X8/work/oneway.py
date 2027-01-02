# Exact two-carrier law with ONE pointer that goes 1 -> 2 and carries on what it met. Carrier 1: two plain digits + its first and last single test since the last joint visit.
# Carrier 2: two digits, one bit c (third answer = sum + c), and the joint context.  The sign table enters in one place: c = 1 iff the pairing keeps the sense.
import itertools
from collections import Counter
from quarter import mul,comm,sense,qafter,norm
val=lambda d,p,c=0: (0,d[0],d[1],d[0]^d[1]^c)[p]      # label 1=X, 2=Z, 3=Y; d = answers to X and Z
def kick(d,p,h): return (d[0]^(h and p!=1),d[1]^(h and p!=2))
def upd(L,p):
    if p in L: return L
    K=[q for q in L if comm(p,q)]; return frozenset(K+[tuple(a^b for a,b in zip(p,q)) for q in K])
def test(st,p,h):
    d1,j,d2,c,L=st; m=0
    if p[0]:
        m^=val(d1,p[0]); d1=kick(d1,p[0],h)
        if not p[1]: j=(j[0] if j else p[0],p[0])
    if p[1]:
        m^=val(d2,p[1],c); d2=tuple(map(int,kick(d2,p[1],h)))
        if p[0]:                       # pointer brings j; carrier 1 empties its list of single tests
            for q in j: L=upd(L,(q,0))
            j=()
        M=upd(L,p)
        if p not in L and p[0] and all(a and b for a,b in M if a or b):
            (a,b),(a2,b2),_=[q for q in M if any(q)]; c2=int(sense(a,a2)==sense(b,b2))
            if c2!=c:                  # turn only the third answer of carrier 2
                o=[q for q in M if q in L and any(q)][0]; t=6-p[1]-o[1]
                v={x:val(d2,x,c)^(x==t) for x in (1,2,3)}; d2=(v[1],v[2]); c=c2
        L=M
    return m,(tuple(map(int,d1)),j,d2,c,L)
def closure(cap=10**6):
    I=(0,0); L0=frozenset([I,(1,0),(0,1),(1,1)]); S0={q:0 for q in L0}
    H=Counter({((0,z1),(),(0,z2),0,L0):1 for z1 in (0,1) for z2 in (0,1)}); k=(frozenset(S0.items()),norm(H)); seen={k}; todo=[k]
    T=[p for p in itertools.product(range(4),repeat=2) if any(p)]; hid=set()
    while todo:
        Sf,Hf=todo.pop(); S=dict(Sf)
        for p in T:
            out={0:Counter(),1:Counter()}
            for s,c in Hf:
                hid.add(s)
                for h in (0,1): m,s2=test(s,p,h); out[m][s2]+=c
            a,b=sum(out[0].values()),sum(out[1].values()); q=S.get(p)
            if (q is None and a!=b) or (q==0 and b) or (q==1 and a): return False,len(seen),p,S,a,b
            for r in (0,1):
                if out[r]:
                    k=(frozenset(qafter(S,p,r).items()),norm(out[r]))
                    if k not in seen: seen.add(k); todo.append(k)
        if len(seen)>cap: return None,len(seen),len(hid)
    return True,len(seen),len(hid)
if __name__=='__main__':
    import time; t=time.time(); print(closure(),round(time.time()-t,1))
