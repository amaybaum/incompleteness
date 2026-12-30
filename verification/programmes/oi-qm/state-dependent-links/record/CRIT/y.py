# CRIT 2. (1) Rounded law: both comparisons of two sites together, by round 9's core used once in each space-time parity.
import itertools
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(old,now,g):
    c={}
    for s in now:
        for e in E:
            t=tuple(a+b for a,b in zip(s,e)); c[t]=c.get(t,0)+1
    return now,{s for s in set(c)|old if (g(c.get(s,0))+(s in old))&1}
g=lambda n:((n+1)//3)&1
A,B,C,D=(-1,-1,0),(1,1,0),(0,0,0),(0,0,-1); ok=[0,0,0]
for x1,x2,p1,p2 in itertools.product((0,1),repeat=4):
    old={C,D}|({A} if x1 else set())|({B} if x2 else set()); now={C,D}|({A} if p1 else set())|({B} if p2 else set())
    o,n=step(old,now,g); shown=(((A in n)==bool(x1)) and ((B in n)==bool(x2)))
    o,n=step(o,n,g); cp=C in n
    o,n=step(o,n,g); cx=C in n
    ok[0]+=shown; ok[1]+=cp==(p1==p2); ok[2]+=cx==(x1==x2)
print('rounded law, 16 starts: site shows x one tick after p:',ok[0],'; C says "p agree" right:',ok[1],'; C one tick later says "x agree" right:',ok[2])
# (2) exact greatest mean of S for N dependent pairs: D_i in {0,2,-2}; t=sum/2, n=number of non-zero; no signals: mean(t*t-n)=0; maximise mean t
from fractions import Fraction as F
for N in range(2,9):
    pts=sorted({(t,t*t-n) for n in range(N+1) for t in range(-n,n+1,2)}); best=F(0)
    for t,c in pts:
        if c==0: best=max(best,F(t))
        for u,d in pts:
            if c<0<d: best=max(best,F(t*d-u*c,d-c))
    print('N',N,'greatest mean S',2+2*best/N,float(2+2*best/N),'Lean bound',round(2+2/N**.5,4))
# (3) rank-1 test met by plain disturbance: two pairs, each S=4; comparing x's kicks ONE p by an unknown digit k (and the reverse)
from collections import Counter
def run(s,t,l1,l2,k,q,plan):
    x=[l1,l2]; p=[l1^s,l2^t]; out=[]; kk=[k,q]
    for w in plan:
        if w=='X': out.append(x[0]^x[1]); p[0]^=kk.pop()
        else: out.append(p[0]^p[1]); x[0]^=kk.pop()
    return tuple(out)
for plan in('X','P','XP','PX'):
    d=[Counter(run(s,t,*h,plan) for h in itertools.product((0,1),repeat=4)) for s in(0,1) for t in(0,1)]
    print('plan',plan,'silent:',all(z==d[0] for z in d),dict(d[0]))
