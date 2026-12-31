"""Check wording about full rank-three support against the actual reachability requirements."""
from itertools import product
from collections import Counter,defaultdict
assert __debug__
def compose(a,b): return b.translate(a+bytes(248))
def check():
    full=[]
    sub=[]
    for l,g,r in product(range(2),repeat=3):
        for rows in product(range(2),repeat=8):
            t=bytes(l*4+2*(((i>>1)&1)^g^(r&(i>>2)))+rows[i] for i in range(8))
            if len(set(t))!=3: continue
            full.append(t)
            if min(len(set(t[:4])),len(set(t[4:])))==2:
                sub.append(t)
    assert len(set(full))==448 and len(set(sub))==320
    def reach(s):
        L,R=defaultdict(set),defaultdict(set)
        for a,b in product(s,repeat=2):
            f=compose(a,b)
            if len(set(f))==2:
                L[f].add(compose(f,b))
                R[f].add(compose(a,f))
        return dict(L),dict(R)
    L,R=reach(sub)
    assert (L,R)==reach(full)
    assert len(L)==32 and all(len(L[z])==2 and len(R[z])==6 for z in L)
    for j in range(2):
        assert len(set(Counter((((x[0]>>1)&1)^(j&(x[0]>>2)),
                                ((x[0]^x[4])>>1)&1) for x in sub).values()))==1
        laws=[Counter((x[4*j+a],x[4*j+2+b])[::sign] for x in sub)
              for a,b,sign in product([0,1],[0,1],[-1,1])]
        assert all(law==laws[0] for law in laws)
    return len(full),len(sub),len(L),sum(map(len,L.values())),sum(map(len,R.values()))
if __name__=='__main__': print(check())
