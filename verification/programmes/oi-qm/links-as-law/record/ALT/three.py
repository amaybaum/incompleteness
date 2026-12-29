# three cells: every pair gets its own contact-consistent sign pattern (base bit a, reversal bit q); which of the 64 choices fit together?
import itertools
def om2(a,b): return 0 if (a==0 or b==0 or a==b) else 1     # labels 0,1=x,2=p,3=y=1^2
U=[u for u in itertools.product(range(4),repeat=3) if any(u)]
add=lambda u,v:tuple(a^b for a,b in zip(u,v))
com=lambda u,v:sum(map(om2,u,v))%2==0
lines={}
for u in U:
    for v in U:
        if u!=v and com(u,v): lines.setdefault(frozenset((u,v,add(u,v))),len(lines))
planes=set()
for l in lines:
    a,b,c=l
    for w in U:
        if w not in l and com(a,w) and com(b,w): planes.add(frozenset([*l,w,add(a,w),add(b,w),add(c,w)]))
eq=[]
for P in planes:
    ls=[lines[l] for l in set(frozenset((x,y,add(x,y))) for x in P for y in P if x!=y)]
    LL=set(frozenset((x,y,add(x,y))) for x in P for y in P if x!=y)
    for p in P: eq.append(sum(1<<lines[l] for l in LL if p not in l))
n=len(lines);C=1<<n
def pin(sig):
    out={}
    for l,i in lines.items():
        a,b,c=l
        dis=any(all(not(s and t) for s,t in zip(x,y)) for x,y in itertools.combinations(l,2))
        if dis: out[i]=0; continue      # answers of separate cells add
        sup=[k for k in range(3) if any(u[k] for u in l)]
        if len(sup)==2:
            A,B=sup
            perm=tuple({u[A]:u[B] for u in l}[k] for k in(1,2,3))
            if set(perm)!={1,2,3}: continue
            odd=sum(perm[i]>perm[j] for i in range(3) for j in range(i+1,3))%2
            a0,q=sig[(A,B)]; out[i]=a0^(q&odd)
    return out
def solvable(sig):
    p=pin(sig);bas={}
    for e in eq:
        r=0
        for i,v in p.items():
            if e>>i&1: e^=1<<i; r^=v
        v=e|(C if r else 0)
        while v&(C-1):
            h=(v&(C-1)).bit_length()-1
            if h in bas: v^=bas[h]
            else: bas[h]=v;break
        else:
            if v: return False
    return True
ok=[]
for s in itertools.product(itertools.product((0,1),repeat=2),repeat=3):
    if solvable(dict(zip([(0,1),(0,2),(1,2)],s))): ok.append(s)
print("lines",n,"planes",len(planes),"fitting choices",len(ok),"of 64")
for s in ok: print("  (a,q) for AB, AC, BC:",s)
