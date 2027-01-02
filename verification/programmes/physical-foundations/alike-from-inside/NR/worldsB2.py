"""Small complete worlds for the first test, exact fractions. Rational version: directions 0,60,120 (t=0,1,2); places and arrows in steps of 60 degrees.
adv = largest difference an inhabitant's adaptive plan can make between two starts (half the sum of |differences| of record chances); 1 = told apart for sure."""
from fractions import Fraction as F
from itertools import product
import sys
H=F(1,2)
def push(mu,act):
    out={}
    for s,p in mu.items():
        o,s2=act(s); d=out.setdefault(o,{}); d[s2]=d.get(s2,0)+p
    return out
def adv(mu,nu,acts,n,memo):
    a,b=sum(mu.values()),sum(nu.values()); best=abs(a-b)/2
    if n==0 or mu==nu: return best
    k=(n,frozenset(mu.items()),frozenset(nu.items()))
    if k in memo: return memo[k]
    for A in acts:
        x,y=push(mu,A),push(nu,A)
        best=max(best,sum(adv(x.get(o,{}),y.get(o,{}),acts,n-1,memo) for o in set(x)|set(y)))
    memo[k]=best; return best
def tv(mu,nu): return sum(abs(mu.get(s,0)-nu.get(s,0)) for s in set(mu)|set(nu))/2
def marg(mu,f):
    r={}
    for s,p in mu.items(): r[f(s)]=r.get(f(s),0)+p
    return r
def mix(*ps):
    r={}
    for c,m in ps:
        for s,p in m.items(): r[s]=r.get(s,0)+c*p
    return r
def prod(*ms):
    r={():F(1)}
    for m in ms: r={s+(x,):p*q for s,p in r.items() for x,q in m.items()}
    return r
# ---------- mark worlds: a ball carries one mark at place 0..5; yes(t) = mark on the side facing t
yes=lambda x,t:(x-t)%6 in(5,0,1)
def cls(c): return {(c-1)%6:F(1,4),c%6:H,(c+1)%6:F(1,4)}        # after "yes" along c; c+3 is "no" along c
even=lambda t:mix((H,cls(t)),(H,cls(t+3)))                        # even mixture of yes and no along t
flat={x:F(1,6) for x in range(6)}
def read(i,j,t,k,lossy):
    """ball i is read along t by ball j, which was turned by k; the answer comes out as an ordinary record"""
    def A(s):
        x,y=s[i],s[j]
        if x is None or y is None: return 'blank',s                 # a wiped ball is visibly blank
        y=(y+k)%6; a=yes(x,t); l=list(s); l[i]=y if a else (y+3)%6; l[j]=None if lossy else x
        return a,tuple(l)
    return A
def chance(mu,plan):
    """joint chances of the records of a fixed plan"""
    cur={():mu}
    for A in plan:
        n={}
        for h,m in cur.items():
            for o,m2 in push(m,A).items(): n[h+(o,)]=m2
        cur=n
    return {h:sum(m.values()) for h,m in cur.items()}
if __name__=="__main__":
    print("== 1. What one-body chances force on answers that are only read off (8 lists of answers to 0,60,120)")
    import itertools
    pats=list(product((1,0),repeat=3))
    # state (q,sign): patterns with answer sign at q; chances of agreement with others
    P={(0,1):F(3,4),(0,2):F(1,4),(1,0):F(3,4),(1,2):F(3,4),(2,0):F(1,4),(2,1):F(3,4)}
    def feasible(sub,q,s):   # is there a spread on the lists in `sub` for the state "s along q"? one free parameter
        o=[m for m in range(3) if m!=q]; pr=lambda m:P[q,m] if s else 1-P[q,m]
        u,v=pr(o[0]),pr(o[1]); cell=lambda a,b:tuple({q:s,o[0]:a,o[1]:b}[i] for i in range(3))
        # weights: (1,1)=c,(1,0)=u-c,(0,1)=v-c,(0,0)=1-u-v+c ; c in [lo,hi]; missing cells force c
        lo,hi=max(0,u+v-1),min(u,v); forced=set()
        if cell(1,1) not in sub: forced.add(F(0))
        if cell(1,0) not in sub: forced.add(u)
        if cell(0,1) not in sub: forced.add(v)
        if cell(0,0) not in sub: forced.add(u+v-1)
        return all(lo<=c<=hi for c in forced) and len(forced)<=1
    for n in range(1,9):
        ok=[S for S in itertools.combinations(pats,n) if all(feasible(set(S),q,s) for q in range(3) for s in(1,0))]
        if ok: print(" smallest number of lists:",n,"; how many choices:",len(ok),";",[''.join('+-'[1-b] for b in p) for p in ok[0]]); break
    marks={tuple(int(yes(x,t)) for t in range(3)) for x in range(6)}
    print(" the six marks give lists",sorted(''.join('+-'[1-b] for b in p) for p in marks))
    print(" chances from 'yes along 0' at 0,60,120:",[str(sum(p for x,p in cls(0).items() if yes(x,t))) for t in range(3)],
          "; two fair kicks of 30 degrees give",{k-1:str(F(v,4)) for k,v in enumerate((1,2,1))})
    print(" even mixtures 0,60,120 as spreads over places:",*[[str(even(t).get(x,0)) for x in range(6)] for t in range(3)],sep="\n  ")
    print(" difference for somebody outside (0 against 60):",tv(even(0),even(1)))
    for name,l in(("one-to-one",0),("lossy",1)):
        print("== 2. Mark world,",name)
        dev=cls(0)
        for t in range(3):
            A=read(0,1,t,t,l); mu=prod(flat,dev); out=push(mu,A)
            print(f" fair ball read along {60*t}: yes",sum(out[True].values()),"; ball after yes",{x:str(p*2) for x,p in sorted(marg(out[True],lambda s:s[0]).items())},
              "; device after yes",{x:str(p*2) for x,p in marg(out[True],lambda s:s[1]).items()})
        # repeats and quantum chances over two steps, fresh aligned devices
        for a,b in product(range(3),repeat=2):
            c=chance(prod(even(a),dev,dev),[read(0,1,a,a,l),read(0,2,b,b,l)]); d=sum(p for h,p in c.items() if h[0]!=h[1]); print(f"  {60*a} then {60*b} differ: {d}",end=";")
        print()
        acts=[read(i,j,t,k,l) for i in range(3) for j in range(3) if i!=j for t in range(3) for k in range(6)]
        for n in((1,2,3) if l else(1,2)):
            print(f" body even-0 against even-60, two fresh balls as devices, every plan of {n} readings (each ball may be body or device, all turns): adv",
              adv(prod(even(0),dev,dev),prod(even(1),dev,dev),acts,n,{}),flush=True)
        if l:  # closure: every state of knowledge reachable from even-t with four balls
            acts4=[read(i,j,t,k,1) for i in range(4) for j in range(4) if i!=j for t in range(3) for k in range(6)]
            good=[cls(c) for c in range(6)]+[{None:F(1)}]
            start=prod(cls(0),dev,dev,dev); todo=[start]; seen={frozenset(start.items())}; bad=0
            while todo:
                m=todo.pop()
                parts=[marg(m,lambda s,i=i:s[i]) for i in range(4)]
                if any(p not in good for p in parts) or prod(*parts)!=m: bad+=1
                for A in acts4:
                    for o,x in push(m,A).items():
                        T=sum(x.values()); x={s:p/T for s,p in x.items()}; k=frozenset(x.items())
                        if k not in seen: seen.add(k); todo.append(x)
            print(" all plans of any length, four balls:",len(seen),"states of knowledge; balls not independent or not in one of the six classes or blank:",bad)
            for s0 in(0,1):
                pass
        else:
            plan=[read(0,1,0,0,0),read(1,2,1,1,0),read(2,0,2,2,0)]   # follow the old mark: ball0->1->2->0
            a,b=chance(prod(even(0),dev,dev),plan),chance(prod(even(1),dev,dev),plan)
            print(" follow the old mark through the used devices (read along 0, then the used device along 60, then that one along 120): adv",tv(a,b))
            print("  places the mark can have after each record:",{''.join('+-'[1-x] for x in h):sorted(x for x in range(6) if (yes(x,0),yes(x,1),yes(x,2))==h) for h in a})
            # undo: repeat the same contact; period
            def rep(s,t): return read(0,1,t,0,0)(s)[1]
            per=set()
            for s in product(range(6),repeat=2):
                n,x=1,rep(s,1)
                while x!=s: x=rep(x,1); n+=1
                per.add(n)
            print(" the same contact repeated gives the start back after",sorted(per),"contacts")
            N=max(per); back=[read(0,1,1,0,0)]*N
            for nm,m in(("even-0",even(0)),("even-60",even(1)),("fair",flat)):
                c=chance(prod(m,cls(1),cls(2)),back+[read(0,2,2,0,0)]); d=sum(p for h,p in c.items() if h[0]!=h[-1])
                print(f"  {nm}: read along 60, keep the answer, repeat the contact until undone, read along 120: differ in {d}")
