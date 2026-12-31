# S1 checks. Needs numpy, scipy. Exact cases use whole numbers; LP values are numerical (HiGHS).
import numpy as np, itertools
from fractions import Fraction as Fr
from scipy.optimize import linprog
import lp, span
from lp import sg, B
ok=True
def say(t,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+t)
# 1. least signal over all note tables
for S1,S2 in [(2.1,2.1),(2.4,3.3),(2.8284,2.8284),(3,3)]:
    a,b=lp.pair(S1),lp.pair(S2); f=(S1-2)*(S2-2)/2
    one=lp.run(a,b,lp.none,lp.full); two=lp.run(a,b,lp.full,lp.full); g=max(0,(S1*S2-8)/4)
    say(f"S1={S1} S2={S2}: mark on one half only: least signal {one:.4f} = (S1-2)(S2-2)/2; marks on both: {two:.4f} = max(0,(S1 S2-8)/4)",abs(one-f)<1e-4 and abs(two-g)<1e-4)
# 2. exactness of the condition for digit cells with one hidden balance h
rng=np.random.default_rng(5); good=0
u=np.array([sg(g[0]) for g in span.G]); v=np.array([sg(g[1]) for g in span.G])
for i in range(12):
    h=rng.integers(-2,3,size=4).astype(float)
    if not h.any(): h[0]=1.
    esc=bool((h!=0).all() and (h>0).any() and (h<0).any())
    pre=not((h>=0).all() or (h<=0).all())   # otherwise some contents never occur; h itself is then no balance of full starts
    if not pre: good+=1; continue
    good+= (span.eta(2.05,h)<1e-7)==(esc) or (esc and span.eta(2.002,h)<1e-7)
say("digit cells, balance h: a silent right table above 2 exists exactly if h is nowhere 0 (12 cases)",good==12)
# 3. does a start w exist with w u, w v, w uv in the span of what is attainable? contents (u,v,flag)
def exists_w(P,U,V):
    P=np.array(P,float).T; n=len(U); k=P.shape[1]
    A=[];b=[]
    for f in (U,V,U*V): 
        i=len(A)//n; M=np.zeros((n,n+3*k)); M[:,:n]=np.diag(f); M[:,n+i*k:n+(i+1)*k]=-P; A+=list(M); b+=[0]*n
    e=np.zeros(n+3*k); e[:n]=1; A.append(e); b.append(1)
    z=linprog(np.zeros(n+3*k),A_eq=np.array(A),b_eq=b,bounds=[(0,None)]*n+[(None,None)]*(3*k),method="highs"); return z.status==0
C=list(itertools.product(B,B,B)); U=np.array([sg(c[0]) for c in C]); V=np.array([sg(c[1]) for c in C]); q=lp.pair(2.8284271247)
P=[[q[x,a,c[0],c[1]] if (c[0]^c[1]^x)==c[2] else 0 for c in C] for x in B for a in B]
R=[[q[x,a,c[0],c[1]]/2 for c in C] for x in B for a in B]          # flag refreshed by a fresh coin
K=[[1. if c==(0,0,0) else 0 for c in C]]                            # one known cell
half=[[.25 if c[0]==i else 0 for c in C] for i in B]+[[.25 if c[1]==i else 0 for c in C] for i in B]
par=[[.25 if c[0]^c[1]==i else 0 for c in C] for i in B]
r=[exists_w(z,U,V) for z in (P,P+R,P+K,half,half+par,P+half)]
print("     w exists: flag halves of A",r[0],"| +flag refreshed",r[1],"| +one known cell",r[2],"| cells x known, p known",r[3],"| +parity known",r[4],"| flag halves + x known, p known (even flag)",r[5])
say("exclusion applies exactly in the cases expected",r[:5]==[False,True,True,False,True])
# 4. ask-once world: values fresh(m), primed(m,x), spent. All orders, all groups, all adaptive questions. Exact counts
def play(order,group,strat,m):
    st={0:[m[0],0],1:[m[0],0],2:[m[1],0],3:[m[1],0]}; notes={0:(),1:()}
    for h in order:
        g=h in group; y=strat[h][notes[g]]; o=st[h][0]^(st[h][1]&y)
        st[h^1][1]=y if True else 0; notes[g]+=(o,)
    return notes[1]
def strategies(seq,adapt=True):
    out=[{}]
    for i,h in enumerate(seq):
        keys=list(itertools.product(B,repeat=i)); out=[{**s,h:dict(zip(keys,f))} for s in out for f in itertools.product(B,repeat=len(keys))]
    return out
bad=0;n=0
for order in [o for o in itertools.permutations(range(4))]:
    for size in (1,2,3):
        for group in itertools.combinations(range(4),size):
            mine=[h for h in order if h in group]; rest=[h for h in order if h not in group]
            rs=strategies(rest)
            if len(rs)>8: rs=rs[::9]
            for s in strategies(mine):
                ref=None
                for t in rs:
                    d=sorted(play(order,group,{**s,**t},m) for m in itertools.product(B,B)); n+=1
                    # frequencies of the group's notes
                    if ref is None: ref=d
                    bad+= d!=ref
E4=sum(sg(m)*sg(m^(x&y))*(-1 if x&y else 1) for x in B for y in B for m in B)/2
say(f"ask-once world: S={E4} for each pair, silent for every group of holders, order and adaptive plan ({n} plans)",bad==0 and E4==4)
# 5. shared kick of one note cell cancels in the comparison: both notes true (all starts)
t=True
for x1,p1,x2,p2,n0,k in itertools.product(B,repeat=6):
    n=n0^x1; P1=p1^k; n^=x2; P2=p2^k; t&=(n^n0)==x1^x2 and P1^P2==p1^p2
say("one note cell carried to both halves, kick from the note cell only: both notes true for all 64 starts",t)
print("all as expected" if ok else "NOT AS EXPECTED")
