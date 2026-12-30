"""Coordinator's repeat of three counterexamples of the critic, on the closed cubic lattice (additive law), written from the text."""
import itertools, random
from fractions import Fraction as F
L=6; m=lambda s:tuple(a%L for a in s); E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
S=list(itertools.product(range(L),repeat=3)); N={s:[m(tuple(a+b for a,b in zip(s,e))) for e in E] for s in S}
def run(now,old,q,T):
    for _ in range(T): now,old={s:(sum(now[n] for n in N[s])-old[s])%q for s in S},now
    return now,old
# exact linear form of a digit after 2 steps (coefficients of all start digits)
def form(site,which,T=2):
    f={}
    for kind in(0,1):
        for s in S:
            z=[{t:0 for t in S},{t:0 for t in S}]; z[kind][s]=1
            r=run(z[0],z[1],10**6,T)[which][site]
            if r: f[(kind,s)]=r-(10**6 if r>5*10**5 else 0)
    return f
o,a,b=(0,0,0),(1,0,0),m((-1,0,0))
fx=form(a,1); fp=form(b,0); fpa=form(a,0)
print('neighbour a "before":',len(fx),'digits, x with',fx[(0,o)],'; neighbour b "now": digits',len(fp),', p with',fp[(1,o)],', contains x:',(0,o) in fp)
print('digits (other than x,p) in a-before and a-now in common:',set(fx)&set(fpa))
# 1. bias on every outside digit, q=2: score = product of (1-2e) over odd coefficients
for e in(F(0),F(1,100),F(1,50)):
    sc=lambda f,r:(1-2*e)**sum(1 for k,v in f.items() if v%2 and k!=r)
    print('bias: each outside digit is 1 with chance',e,'-> scores in two separate cells',float(sc(fx,(0,o))),float(sc(fp,(1,o))),'sum',round(float(sc(fx,(0,o))+sc(fp,(1,o))),3))
# 2. one site shows both, one known digit per cell?
need={k for k in fx if k!=(0,o)}|{k for k in fpa if k!=(1,o) and fpa[k]}
print('a alone shows x and p; outside digits needed:',len(need),'cells needed in both digits:',sorted(s for s in S if {(0,s),(1,s)}<=need))
