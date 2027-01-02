# World "names and calls".  Every body: name k, hidden digit r, hidden digit h, state open/locked/spent.  One law for all, no dice, contents all in the bodies.
# Contact of i and j: both take the same new name and r=r_i+r_j, h=h_i+h_j (mod 2), open.
# Asking i by a (0/1): i shows r+a*h and is spent.  Every other body in the world hears (k,a) in the same moment:
#   own name, open -> r:=r+a*h, h:=a, locked.   other name, open -> r:=r+a*h, h:=a (stays open).   locked/spent -> nothing.
# It is a made-up law: the table r+a*h is supplied.
from itertools import product, permutations
from fractions import Fraction as F
from collections import Counter
import sys
NAMES=True
def ask(w,i,a):
    w=list(w); k,r,h,s=w[i]
    if s==2: return tuple(w), r
    o=r^(a&h); w[i]=(k,o,h,2)
    for j in range(len(w)):
        if j==i: continue
        kj,rj,hj,sj=w[j]
        if sj==0: w[j]=(kj,rj^(a&hj),a,1 if (NAMES and kj==k) else 0)
    return tuple(w),o
def run(w,seq):
    out=[]
    for i,a in seq: w,o=ask(w,i,a); out.append(o)
    return out
def starts(n,pad=True,k=None):        # n couples (2c,2c+1); r fair unless pad=False (then r=0); h free to be 0
    for rs in product((0,1),repeat=n) if pad else [(0,)*n]:
        yield tuple((c if k is None else k[c],rs[c],0,0) for c in range(n) for _ in (0,1))
def S(order,n,names=True):            # couple 0 = bodies 0,1; order: a list of bodies, other bodies' choices fair
    global NAMES; NAMES=names; tot=F(0)
    oth=[b for b in order if b>1]
    for a,b in product((0,1),repeat=2):
        t=0;N=0
        for w in starts(n):
            for c in product((0,1),repeat=len(oth)):
                d=dict(zip(oth,c)); d[0]=a; d[1]=b
                o=run(w,[(x,d[x]) for x in order]); q=o[order.index(0)]^o[order.index(1)]; t+=(-1)**q; N+=1
        tot+=F(t,N)*(-1 if a&b else 1)
    NAMES=True; return tot
vals={S(list(p),3) for p in permutations(range(6)) if p.index(0)<p.index(1)}|{S([1,0],3),S([1,2,3,0],3)}
print("1. S of couple 0 among three couples, all 360 orders of asking in which 0 comes before 1, and 2 with 1 first:",sorted(vals))
print("   the same law without names (a stranger's call acts like the partner's): S with 0,1,2,3 strangers' calls between the two askings:",[str(S([0]+[2,4,3][:s]+[1],3,False)) for s in range(4)])
# silence: 2 couples; any group G; any order of askings by all; G's answers must not depend on what the others do (choice or omission)
def dist(seq,G,pad=True):
    c=Counter(); N=0
    for w in starts(2,pad):
        o=run(w,seq); c[tuple(x for (i,a),x in zip(seq,o) if i in G)]+=1; N+=1
    return {k:F(v,N) for k,v in c.items()}
def silence(pad):
    bad=0; tested=0
    for g in range(1,15):
        G={i for i in range(4) if g>>i&1}
        for r in range(1,5):
            for p in permutations(range(4),r):
                mine=[i for i in p if i in G]
                if not mine or len(mine)==len(p): continue
                for st in product((0,1),repeat=len(mine)):
                    d=dict(zip(mine,st)); ref=dist([(i,d[i]) for i in mine],G,pad)
                    rest=[i for i in p if i not in G]
                    for c in product((0,1),repeat=len(rest)):
                        e=dict(d); e.update(zip(rest,c)); tested+=1
                        if dist([(i,e[i]) for i in p],G,pad)!=ref: bad+=1
    return tested,bad
print("2. silence, two couples, all groups, orders, choices and omissions: (comparisons, differences) =",silence(True))
print("   control, r known beforehand (two bodies that met twice have r=0,h=0):",silence(False))
# 3. balance restored by other people's calls: couple met twice (r=0,h=0 sure), then n strangers ask with fair choices nobody tells; then 0 is asked a, then 1 is asked b
def leak(n,b):
    res=[]
    for a in (0,1):
        t=0
        for c in product((0,1),repeat=n):
            r=h=0
            for x in c: r,h=r^(x&h),x
            r,h=r^(a&h),a            # partner's call
            t+=(-1)**(r^(b&h))
        res.append(F(t,2**n))
    return abs(res[0]-res[1])/2
print("3. how well body 1 tells the far choice a (1 = always) after n strangers' calls:",[str(max(leak(n,0),leak(n,1))) for n in range(0,11)])
# 4. locality as a condition on configurations (one couple, askings 0 then 1): does the chance of body 1's answer depend on the far setting a?
def chance(a,b,rs,h):            # body 1 asked b after body 0 was asked a; r fair over the list rs; h given
    return F(sum(run(((0,r,h,0),(0,r,h,0)),[(0,a),(1,b)])[1] for r in rs),len(rs))
full=sum(chance(0,b,[r],h)!=chance(1,b,[r],h) for b in (0,1) for r in (0,1) for h in (0,1))
vis=sum(chance(0,b,(0,1),h)!=chance(1,b,(0,1),h) for b in (0,1) for h in (0,1))
print("4. cases where it does: given the complete configuration (b,r,h)",full,"of 8; given everything but r",vis,"of 4")
# 5. the opponent's two attacks (DX), rebuilt: no pair ever meets twice; body 4 has met nobody and is asked a far away; does body 1 (or 0) then show a?
def meet(w,i,j,new):
    w=list(w); r=w[i][1]^w[j][1]; h=w[i][2]^w[j][2]; w[i]=w[j]=(new,r,h,0); return tuple(w)
allw=[tuple((i,(v>>i)&1,(v>>(5+i))&1,0) for i in range(5)) for v in range(1024)]
def notes(w,a):
    w=meet(w,0,1,10); w=meet(w,2,3,11); w,p=ask(w,0,0); w,q=ask(w,2,0); w=meet(w,1,3,12)
    w,_=ask(w,4,a); w,o=ask(w,1,1); return o^p^q
def loop(w,a):
    for k,(i,j) in enumerate([(0,1),(2,3),(0,2),(1,3),(0,3)]): w=meet(w,i,j,10+k)
    w,_=ask(w,4,a); w,o=ask(w,0,1); return o
for f in (notes,loop): print("5.",f.__name__,": runs in which the far choice is read correctly:",sum(f(w,a)==a for w in allw for a in (0,1)),"of",2*len(allw))
