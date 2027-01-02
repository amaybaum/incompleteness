"""writes BoxTable.lean, BoxA.lean, BoxB.lean, BoxC.lean, BoxD.lean: the world of 420 preparations that holds one pair with Bell value 4"""
import sys; sys.stdout=open('/dev/null','w')
from boxes import *
sys.stdout=sys.__stdout__
st=[fz(close({(1,1):0,(1,2):0,(2,1):0}))]; hs=(0,1); S,ix=world(st,hs); n=len(S); assert n==420
T=0;H=0
for i,s in enumerate(S):
    for a in range(4):
        for b in range(4):
            for v in (0,1):
                q=(a,b)
                e=(i if v==0 else 511) if q==(0,0) else (ix[nxt(s,q,v)] if v in poss(s,q) else 511)
                T|=e<<(288*i+9*(2*(4*a+b)+v))
    H|=ix[half(s,*hs)]<<(9*i)
K=0
for p in Q:
    for q in Q:
        if p!=q and not ex(p,q): K|=sg(p,q)<<(16*(4*p[0]+p[1])+4*q[0]+q[1])
R=sum(1<<i for i,s in enumerate(S) if all(len(poss(s,q))==2 or nxt(s,q,poss(s,q)[0])==s for q in Q))
open('BoxTable.lean','w').write(f'''import Converse
/-! A world with all the conditions of #2150 (repeatable, open, order-free, capacity 4, exact half-step) in which ONE preparation has all four
comparisons of a Bell test certain, with Bell value 4.  420 preparations; table made by genbox.py, everything used is decided by the kernel. -/
namespace Q.Box
open HD Q
def T : Nat := {hex(T)}
def Ht : Nat := {hex(H)}
def Kt : Nat := {hex(K)}
def Rt : Nat := {hex(R)}
'''+open('box_tail.lean').read())

for k,nm in enumerate("ABCD"):
    open(f'Box{nm}.lean','w').write(f"import BoxTable\n/-! open and order-free, lines {105*k} to {105*k+104} -/\ntheorem Q.Box.ok2{nm} : Q.Box.al 105 (fun i => Q.Box.c2 ({105*k} + i)) = true := by decide +kernel\n")
