# signals, exact over all coins. cells: 0 F (far), 1 D, 2 E, 3 S (digit 1), 4,5 notes. F-D linked.
import itertools, sys
from fractions import Fraction as Fr
from w import *
def play(plan,co,reuse):
    w=W(6); it=iter(co); T1=None
    w.turn(1,[next(it),0]); w.pair(1,0); w.x[3]=1; w.ph[3]=1
    one=[next(it),0]; nn=4
    for o in plan:
        if o=='tF': w.turn(0,[next(it),0])
        elif o=='tD': w.turn(1,one if reuse else [next(it),0])
        elif o=='tE': w.turn(2,[next(it),0])
        elif o=='tN': w.turn(4,[next(it),0])
        elif o=='dec':
            if w.x[1]: w.pair(3,2)
        elif o=='deccopy':                      # copy first, then decide by the copy
            if nn>5: return None
            w.pair(1,nn)
            if w.x[nn]: w.pair(3,2)
            nn+=1
        elif o=='copy':
            if nn>5: return None
            w.pair(1,nn); nn+=1
        elif o=='DE': w.pair(1,2)
        elif o=='ED': w.pair(2,1)
    return tuple(w.x[1:])
def dist(plan,reuse=False):
    t=2+sum(o[0]=='t' for o in plan); D={}
    for co in itertools.product((0,1),repeat=t):
        r=play(plan,co,reuse)
        if r is None: return None
        D[r]=D.get(r,0)+Fr(1,2**t)
    return D
def scan(name,ops,L,reuse=False,need=None):
    plans=bad=0; first=None; mx=0
    for l in range(1,L+1):
        for p in itertools.product(ops,repeat=l):
            if need and not need(p): continue
            q=dist(p,reuse)
            if q is None: continue
            plans+=1; b=0
            for i in range(l+1):
                e=dist(p[:i]+('tF',)+p[i:],reuse)
                d=sum(abs(q.get(k,0)-e.get(k,0)) for k in set(q)|set(e))/2
                if d: b=1; mx=max(mx,d); first=first or (p,i,d)
            bad+=b
    print(name,': plans',plans,'with signal',bad,'largest',mx,'first',first)
dec=lambda p:'dec' in p or 'deccopy' in p
scan('decide by D itself',('dec','tD','tE','DE','ED'),4,need=dec)
scan('decide by D itself, D never turned or changed',('dec','tE','DE'),4,need=dec)
scan('copy first, copy never touched',('deccopy','tD','tE','DE','ED'),4,need=dec)
scan('copy first, first copy turned later',('deccopy','tN','tD','tE'),4,need=lambda p:'tN' in p and dec(p))
scan('no decision, fresh turners',('tD','copy','tE','DE','ED'),4)
for m in(1,2,3): scan('one turner for D, used %d times'%m,('tD','copy','DE'),5,reuse=True,need=lambda p,m=m:p.count('tD')==m)
