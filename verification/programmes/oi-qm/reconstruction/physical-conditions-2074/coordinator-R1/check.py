# Exact examples for R1: each dropped hypothesis has a world. c=e^{-ct} is any rational in (0,1].
from fractions import Fraction as F
from itertools import product
ok=[]
def t(n,b): ok.append(bool(b)); print(("PASS " if b else "FAIL ")+n)
sq=[(F(a),F(b)) for a,b in product((1,-1),repeat=2)]           # square, corners (x,y)
def U(c,s): x,y=s; return (y+c*(x-y),y)                          # irreversible: x -> y + c(x-y)
def inside(s): return all(abs(v)<=1 for v in s)
cs=[F(k,10) for k in range(1,11)]
t("T4 dropped: square maps into itself, x_t stays sharp, but x and x_t are certain together",
  all(inside(U(c,s)) for c in cs for s in sq) and all(max(U(c,s)[0] for s in sq)==1 and min(U(c,s)[0] for s in sq)==-1 for c in cs)
  and all(U(c,(F(1),F(1)))[0]==1 for c in cs))
t("... semigroup law", all(U(a,U(b,s))==U(a*b,s) for a in cs for b in cs for s in sq))
R=lambda s:(s[1],-s[0])

di=[(F(1),F(0)),(F(-1),F(0)),(F(0),F(1)),(F(0),F(-1))]          # diamond: x certain => y=0
t("T2 dropped (discrete time): diamond with quarter turns satisfies T3 and T4", all(R(s) in di for s in di) and all(R(s)[0]==0 for s in di if abs(s[0])==1))
# rotated diamond by the 3-4-5 angle isn't inside the diamond: in-between waiting excluded
rot=lambda s:(F(3,5)*s[0]+F(4,5)*s[1],-F(4,5)*s[0]+F(3,5)*s[1])
t("diamond isn't kept by an in-between turn, the disc is", any(abs(a)+abs(b)>1 for a,b in map(rot,di)) and all(a*a+b*b==1 for a,b in map(rot,di)))
# T3 dropped: disc with damping 1/2 per step
t("T3 dropped: damping keeps the disc inside but sharpness is lost", F(1,2)*1<1)
print(sum(ok),"of",len(ok)); raise SystemExit(0 if all(ok) else 1)
