"""The world of locks. One matter: balls. Ball = (mark m 0..5, tag t, spent u, pointer p, stores: partner's old tag a, own old tag b, direction c, decider's old tag e). Serial = its index+1.
Every contact uses up one unspent ball j. It acts if j is unspent, or undoes itself if j is spent by this very contact and NEITHER partner has been touched since; otherwise nothing happens.
So each contact is its own inverse, acts only on the balls that meet, contents are each ball's own, finite."""
from fractions import Fraction as F
import sys, itertools
from worldsB2 import cls,even,yes
M,T,U,Pp,A,B,C,E=range(8)
def reading(i,j,t0,t1=-1,c=None,free=False):
    """ball i is read by ball j along t0; or, decided by the pointer of ball c: along t0 if yes, t1 if no (None: no reading, but the balls have met).
    free=True: the deciding ball isn't touched (a switch that leaves no key behind)"""
    code=t0 if c is None else 10+4*(3 if t0 is None else t0)+(3 if t1 is None else t1)
    def g(s):
        x,d=s[i],s[j]; k=s[c] if c is not None else None
        if x[U] or (k is not None and not k[U]): return s      # a spent ball is not read as a body; only a fact can decide
        t=t0 if k is None or not k[Pp] else t1
        l=list(s); K=k is not None and not free
        if not d[U]:
            if any(d[q] for q in(Pp,A,B,C,E)): return s           # a fresh ball with filled stores idles
            if t is None: no=0; l[i]=(x[M],j+1)+x[2:]; m=d[M]
            else: no=0 if yes(x[M],t) else 1; l[i]=((d[M]+3*no)%6,j+1)+x[2:]; m=x[M]
            l[j]=(m,0,1,no,x[T],d[T],code,k[T] if K else 0)
            if K: l[c]=(k[M],j+1)+k[2:]
            return tuple(l)
        if d[T]==0 and x[T]==j+1 and d[C]==code and (k[T]==j+1 if K else d[E]==0) and d[Pp]==(0 if t is None or yes(d[M],t) else 1):
            if t is None: l[i]=(x[M],d[A])+x[2:]; m=d[M]
            else: l[i]=(d[M],d[A])+x[2:]; m=(x[M]-3*d[Pp])%6
            l[j]=(m,d[B],0,0,0,0,0,0)
            if K: l[c]=(k[M],d[E])+k[2:]
            return tuple(l)
        return s
    return g
def copying(i,j,clean=False):
    """pointer of ball i is copied to unspent ball j; the copy holds the key (clean=True: it doesn't)"""
    def g(s):
        x,d=s[i],s[j]
        if not x[U]: return s
        l=list(s)
        if not d[U]:
            if any(d[q] for q in(Pp,A,B,C,E)): return s
            if not clean: l[i]=(x[M],j+1)+x[2:]
            l[j]=(d[M],0,1,x[Pp],0 if clean else x[T],d[T],9,0); return tuple(l)
        if d[T]==0 and d[C]==9 and d[E]==0 and d[Pp]==x[Pp] and (d[A]==0 if clean else x[T]==j+1):
            if not clean: l[i]=(x[M],d[A])+x[2:]
            l[j]=(d[M],d[B],0,0,0,0,0,0); return tuple(l)
        return s
    return g
def explore(n,G,marks=None,limit=60000):
    """all plans of any length from: ball 0 = body in even-0/60/120, the others unspent helpers, spread as classes or (marks) at known places.
    Returns situations; largest difference between the three mixtures in everything that can be seen (spent?, pointer) of all balls; number of one-to-one checks"""
    fresh=lambda m:(m,0,0,0,0,0,0,0)
    helpers=[cls(k%3) if marks is None else {marks[k-1]:F(1)} for k in range(1,n)]
    rows=[((fresh(x),)+tuple(fresh(y) for y in ys),[even(t)[x]*w for t in range(3)]) for x in range(6)
          for ys,w in ((ys,prodw(helpers,ys)) for ys in itertools.product(*[sorted(h) for h in helpers]))]
    st=tuple(r[0] for r in rows); den=8*4**(n-1); W=[[int(x*den) for x in r[1]] for r in rows]
    assert all(F(a,den)==b for u,r in zip(W,rows) for a,b in zip(u,r[1]))
    memo=[{} for _ in G]; seen={st}; todo=[st]; worst=0; chk=0
    while todo:
        v=todo.pop(); d={}
        for s,w in zip(v,W):
            k=tuple((b[U],b[Pp]) for b in s); e=d.setdefault(k,[0,0,0])
            for i in range(3): e[i]+=w[i]
        worst=max(worst,max(sum(abs(e[i]-e[j]) for e in d.values()) for i,j in((0,1),(0,2),(1,2))))
        for g,mm in zip(G,memo):
            y=[]
            for s in v:
                r=mm.get(s)
                if r is None: r=mm[s]=g(s); assert g(r)==s; chk+=1
                y.append(r)
            y=tuple(y)
            if y not in seen:
                seen.add(y); todo.append(y)
                if len(seen)>limit: return len(seen),str(F(worst,2*den)),'STOPPED'
    return len(seen),str(F(worst,2*den)),chk
def prodw(h,ys):
    w=F(1)
    for a,y in zip(h,ys): w*=a[y]
    return w
def contacts(n,clean=False,pairs=(),free=False):
    G=[reading(i,j,t) for i in range(n) for j in range(n) if i!=j for t in range(3)]+[copying(i,j,clean) for i in range(n) for j in range(n) if i!=j]
    return G+[reading(i,j,a,b,c,free) for c in range(n) for i in range(n) for j in range(n) if len({i,j,c})==3 for a,b in pairs]
ALL=[(a,b) for a in(0,1,2,None) for b in(0,1,2,None) if a!=b]; FEW=[(0,1),(1,None)]
if __name__=="__main__":
    say=lambda *a:print(*a,flush=True)
    say("(situations, largest difference, one-to-one checks)")
    say("2 balls:",explore(2,contacts(2)))
    say("3 balls, all decisions by facts, helpers as the law prepares them:",explore(3,contacts(3,pairs=ALL)))
    say("3 balls, helpers with marks known exactly:",explore(3,contacts(3,pairs=ALL),(1,5)),explore(3,contacts(3,pairs=ALL),(0,3)))
    say("4 balls, some decisions, helpers known exactly, search stopped at a limit:",explore(4,contacts(4,pairs=FEW),(1,2,0),limit=6000))
    fresh=lambda m:(m,0,0,0,0,0,0,0)
    def run(plan,t,hs,see):
        r={}
        for x,p in even(t).items():
            for ys in itertools.product(*[sorted(h) for h in hs]):
                s=(fresh(x),)+tuple(map(fresh,ys)); w=p*prodw(hs,ys)
                for g in plan: s=g(s)
                k=tuple(s[b][Pp] for b in see); r[k]=r.get(k,0)+w
        return r
    def differ(plan,hs,see): return [str(sum(p for k,p in run(plan,t,hs,see).items() if k[0]!=k[1])) for t in(0,1)]
    h=[cls(1),cls(2),cls(2)]; R=reading; c0=cls(0)
    import random; random.seed(5); G=contacts(3,pairs=ALL); bad=0; acted=0
    rnd=lambda:(random.randrange(6),random.randrange(4),random.randrange(2),random.randrange(2),random.randrange(4) if random.random()<.5 else 0,random.randrange(4) if random.random()<.5 else 0,
                random.choice((0,0,1,2,9,10,14,17)),random.randrange(4) if random.random()<.5 else 0)
    for _ in range(150000):
        z=(rnd(),rnd(),rnd()); g=random.choice(G); y=g(z); acted+=y!=z; bad+=g(y)!=z
    say("arbitrary contents of three balls, 150000 drawn: contact twice doesn't return in",bad,"; contact did something in",acted)
    say("One-body service with fresh aligned balls, body even-0: answers along (0,60), (0,120), (0,0) differ:",
        [str(sum(p for k,p in run([R(0,1,0),R(0,2,t)],0,[c0,cls(t)],(1,2)).items() if k[0]!=k[1])) for t in(1,2,0)])
    say("Plan 'read 60, copy to ball 2, same contact again, read 120': copy and last answer differ, even-0 / even-60")
    say("   copies take the key:",differ([R(0,1,1),copying(1,2),R(0,1,1),R(0,3,2)],h,(2,3)))
    say("   copies don't:       ",differ([R(0,1,1),copying(1,2,True),R(0,1,1),R(0,3,2)],h,(2,3)))
    hs=[cls(1),{2:F(1)},cls(2)]
    for fr in(False,True):
        p=[R(0,1,1),R(2,3,1,0,1,fr),R(0,1,1),R(0,1,2)]
        r=[run(p,t,hs,(3,1)) for t in(0,1)]
        say("Decide by the fact how ball 3 reads ball 2, same contact again, read 120. Deciding",'leaves no key:' if fr else 'takes the key:',"largest difference",str(sum(abs(r[0].get(k,0)-r[1].get(k,0)) for k in set(r[0])|set(r[1]))/2))
