"""The gentle reading of ZZ as one linear rule on tables (average of each product of letters), for odd and for even pairs.  Exact whole numbers.
After reading ZZ of a pair with answer s:  letters that fit with ZZ (1, Z on both, or X/Y on both) keep their average and gain s times their partner; others vanish.
Partner: 1,1 <-> Z,Z;  1,Z <-> Z,1;  X,X <-> g Y,Y;  X,Y <-> -g Y,X  with g = -1 (odd) or g = +1 (even, the same with Y of one body renamed)."""
import itertools as I
from fractions import Fraction as F
PM=(1,-1); AX=(1,2,3)
part=lambda a,b,g:((3-a if a in(0,3) else a),(3-b if b in(0,3) else b),1) if a in(0,3) and b in(0,3) else ((3-a,3-b,g if a==b else -g) if a in(1,2) and b in(1,2) else None)
def read(T,i,j,s,g):
    R={}
    for h in T:
        q=part(h[i],h[j],g)
        if q: k=list(h); k[i],k[j]=q[0],q[1]; R[h]=F(T[h]+s*q[2]*T[tuple(k)],2)
        else: R[h]=F(0)
    return R
def turn(T,b):
    R={}
    for h in T:
        k=list(h); c=1
        if h[b]==1: k[b]=2
        elif h[b]==2: k[b]=1; c=-1
        R[h]=c*T[tuple(k)]
    return R
def prep(v):
    """independent bodies; v: (letter, sign) for each"""
    R={}
    for h in I.product(range(4),repeat=len(v)):
        x=F(1)
        for a,(l,s) in zip(h,v): x*=1 if a==0 else s if a==l else 0
        R[h]=x
    return R
def least(T,n,pairs,g):
    """smallest chance of any set of single answers, and of any full comparison beside a single answer"""
    m=F(1)
    for q in I.product(AX,repeat=n):
        for o in I.product(PM,repeat=n):
            x=F(0)
            for u in I.product((0,1),repeat=n):
                t=1
                for a,b in zip(u,o): t*=b if a else 1
                x+=t*T[tuple(a*b for a,b in zip(u,q))]
            m=min(m,x/2**n)
    for (i,j) in pairs:
        rest=[k for k in range(n) if k not in (i,j)]
        for x,y in I.product(PM,repeat=2):
            for q in I.product(AX,repeat=len(rest)):
                for o in I.product(PM,repeat=len(rest)):
                    t=F(0)
                    for u in I.product((0,1),repeat=len(rest)):
                        for c,w in ((0,1),(1,x),(2,y),(3,g*x*y)):
                            h=[0]*n; h[i]=h[j]=c; z=w
                            for k,a,b,d in zip(rest,u,q,o):
                                if a: h[k]=b; z*=d
                            t+=z*T[tuple(h)]
                    m=min(m,t/(4*2**len(rest)))
    return m
def reach(starts,acts,depth):
    seen=list(starts); new=seen
    for _ in range(depth):
        new=[v for w in new for v in (a(w) for a in acts) if any(v.values()) and v not in seen]; u=[]
        for v in new:
            if v not in u: u.append(v)
        seen+=u; new=u
    return seen
S6=[(a,s) for a in AX for s in PM]
for g,nm in ((-1,'odd'),(1,'even')):
    two=reach([prep(v) for v in I.product(S6,repeat=2)],[lambda T,b=b:turn(T,b) for b in (0,1)]+[lambda T,s=s:read(T,0,1,s,g) for s in PM],3)
    print(f'{nm} rule, two bodies alone: {len(two)} preparations from all 36 settled starts, smallest chance',min(least(T,2,[(0,1)],g) for T in two))
    X=prep([(1,1)]*3); a=read(X,0,1,1,g); b=read(a,1,2,1,g)
    for t,T in (('X sure on three',X),('after ZZ12',a),('after ZZ23 too',b)):
        m=T[0,0,0]; print('   three bodies,',t+': smallest chance',least({h:x/m for h,x in T.items()},3,[(0,1),(0,2),(1,2)],g))
# control: the odd rule satisfies the hypotheses of `odd_from_alike` on unlinked bodies
g=-1; ok=dict.fromkeys(['gentle, Z answers beside others','gentle, same pair beside others','repeatable','quarter turn is the same rule for all'],True)
for v in I.product(S6,repeat=3):
    T=prep(v)
    for i,j in ((0,1),(1,2)):
        k=3-i-j; P={s:read(T,i,j,s,g) for s in PM}; zz=lambda c:tuple(3 if x in(i,j) else c for x in range(3))
        for c in range(4):
            for a,b in [(0,0),(0,3),(3,0),(3,3),(1,1),(2,2)]:
                h=[0]*3; h[i],h[j],h[k]=a,b,c; h=tuple(h); ok['gentle, same pair beside others' if a in(1,2) else 'gentle, Z answers beside others']&=P[1][h]+P[-1][h]==T[h]
            h0=tuple(c if x==k else 0 for x in range(3))
            for s in PM: ok['repeatable']&=P[s][zz(c)]==s*P[s][h0]
    ok['quarter turn is the same rule for all']&=turn(T,0)==prep([{1:(2,-v[0][1]),2:(1,v[0][1]),3:v[0]}[v[0][0]]]+list(v[1:]))
for x,y in ok.items(): print(f'odd rule on all 216 settled unlinked starts, {x}: {y}')
# which full comparison goes below 0 after both even readings? every pair, read with either sign
T=read(read(prep([(1,1)]*3),0,1,1,1),1,2,1,1); m=T[0,0,0]; T={h:x/m for h,x in T.items()}
def full(T,i,j,g):
    k=3-i-j; r=[]
    for x,y,a in I.product(PM,repeat=3):
        for q in AX:
            s=F(0)
            for c,w in ((0,1),(1,x),(2,y),(3,g*x*y)):
                h=[0]*3; h[i]=h[j]=c; s+=w*T[tuple(h)]; h[k]=q; s+=w*a*T[tuple(h)]
            r.append(s/8)
    return min(r)
print('after both even readings, smallest chance in a full comparison beside the third answer:',*(f'pair {i+1}{j+1} read as {"even" if g==1 else "odd"}: {full(T,i,j,g)};' for i,j in ((0,1),(1,2),(0,2)) for g in PM))
