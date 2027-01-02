# own check of SEC's store for the rule "flip iff 0 or 2 of six neighbours are 1", from the written description only. Endless lattice, no borders.
from itertools import product,combinations
SEVEN={(1,1,1),(0,1,2),(1,0,2),(0,2,1),(1,2,0),(2,0,1),(2,1,0)}
def med(c):
    x,y,z=c
    if c in SEVEN: return 0
    if x<=-1 and (y,z) in ((0,1),(1,0),(2,1)): return 0
    if y<=-1 and (x,z) in ((0,1),(2,1),(1,0)): return 0
    if z<=-1 and (x,y) in ((0,1),(1,0),(2,1)): return 0
    return 1
ST=[(1,0,0),(0,1,0),(0,0,1)]
def nb(c):
    x,y,z=c; return ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1))
def base(content):
    d=dict(zip(ST,content)); return lambda c: d[c] if c in d else med(c)
def flips(val,c,K=(0,2)): return sum(val(n) for n in nb(c)) in K
# 1 rest: every cell of a box; the medium repeats along each line below -1, so the box covers all kinds of surroundings
R=range(-6,8)
for con in ((1,1,1),(0,0,0)): print("rest",con,"cells that would flip:",sum(flips(base(con),c) for c in product(R,R,R)))
def run(b,D,phase,T,rec=None):
    """D: set of cells that differ from the resting background b"""
    D=set(D); hist=[frozenset(D)]
    for t in range(T):
        val=lambda c:b(c)^(c in D)
        cand={n for c in D for n in nb(c)}
        ch=[c for c in cand if (sum(c)+t+phase)%2==0 and flips(val,c)]     # far cells are at rest
        ch+=[c for c in D if c not in cand and (sum(c)+t+phase)%2==0 and flips(val,c)]
        D^=set(ch); hist.append(frozenset(D))
    return hist
def shape(D):
    left=set(D);out=[]
    while left:
        q=[left.pop()];g=set(q)
        while q:
            for n in nb(q.pop()):
                if n in left: left.discard(n);g.add(n);q.append(n)
        out.append(frozenset(g))
    return out
def leaves(h,t):
    """at tick t every connected piece is far off and moves straight on: same shape two ticks later, shifted by 2 along an axis, on a line where the medium no longer changes"""
    A,B=shape(h[t]),shape(h[t+2]); used=0
    for g in A:
        ok=False
        for ax in range(3):
            for s in (2,-2):
                sh=tuple(s if i==ax else 0 for i in range(3)); m=frozenset(tuple(a+b for a,b in zip(c,sh)) for c in g)
                if m in B:
                    # surroundings of the piece: medium the same after the shift, and out where nothing changes any more
                    far=all((c[ax]<-3 if s<0 else c[ax]>5) for c in g)
                    around={n for c in g for n in nb(c)}|{q for c in g for n in nb(c) for q in nb(n)}
                    same=all(med(c)==med(tuple(a+b*k for a,b in zip(c,sh))) for c in around for k in range(1,6))
                    ok|=far and same
        used+=ok
    return used==len(A)==len(B),[len(g) for g in A]
for con in ((1,1,1),(0,0,0)):
    b=base(con)
    for c in ST:
        for ph in (0,1):
            h=run(b,[c],ph,42); bad=[t for t in range(43) if any(s in h[t] for s in ST)]
            print("content",con[0],"flip",c,"phase",ph,"| store wrong at ticks",bad,"| all damage leaves:",*leaves(h,40))
    for k in (2,3):
        for cs in combinations(ST,k):
            h=run(b,cs,0,42); print("   flip together",cs,"-> store differs at the end in",[s for s in ST if s in h[-1]])
# single pulses coming in on the exit lines: take an outgoing pulse and let time run backwards
res={}
for con in ((1,1,1),(0,0,0)):
    b=base(con); seen=set()
    for c in ST:
        for T in (30,31):
            h=run(b,[c],0,T)
            for g in shape(h[T]):
                key=(con[0],tuple(sorted(g)))
                if key in seen: continue
                seen.add(key)
                # last tick used parity (T-1): backwards the same half comes first
                back=run(b,g,(T-1)%2,100); end=[s for s in ST if s in back[-1]]; near=[x for x in back[-1] if max(map(abs,x))<9]
                vals=[b(s)^(s in back[-1]) for s in ST]; res.setdefault((con[0],"value cells after one incoming pulse",tuple(vals),"left near the store",len(near)),0); res[(con[0],"value cells after one incoming pulse",tuple(vals),"left near the store",len(near))]+=1
for k,v in res.items(): print(v,"x",k)
