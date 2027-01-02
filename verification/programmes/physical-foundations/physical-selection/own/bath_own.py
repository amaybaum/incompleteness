"""Own check of XD1's world W: three carriers, two binary digits (x,p) each; exact table over 64 states, conditioned on what was read.
Start: every carrier half known. Acts: undoable copy, swap of digits, AND with any reaction on p, reading by a note with open p.
With bath: fresh even digits are added to the p's after AND and never read. Ban: no carrier has a pair (x,p) with chance > 1/2."""
import random
from fractions import Fraction as F
g=random.Random(3); X=lambda s,i:s>>(2*i)&1; P=lambda s,i:s>>(2*i+1)&1; fx=lambda i:1<<(2*i); fp=lambda i:2<<(2*i)
def push(d,f):
    e={}
    for s,w in d.items(): t=f(s); e[t]=e.get(t,0)+w
    return e
def even(d,m): 
    e={}
    for s,w in d.items():
        for t in(s,s^m): e[t]=e.get(t,0)+w/2
    return e
def best(d):
    b=0
    for i in range(3):
        q={}
        for s,w in d.items(): k=(X(s,i),P(s,i)); q[k]=q.get(k,0)+w
        b=max(b,max(q.values()))
    return b
def circuit(bath,n=14):
    d={g.randrange(64):F(1)}
    for i in range(3): d=even(d,g.choice([fx(i),fp(i),fx(i)|fp(i)]))
    m=best(d)
    for _ in range(n):
        a=g.choice("CCSAAR"); i,j,k=g.sample(range(3),3)
        if a=="C": d=push(d,lambda s:s^(fx(j) if X(s,i) else 0)^(fp(i) if P(s,j) else 0))
        if a=="S": d=push(d,lambda s:s^((fx(i)|fp(i)) if X(s,i)!=P(s,i) else 0))
        if a=="A":
            r=[g.randrange(8) for _ in range(8)] if g.random()<.5 else None      # reaction: arbitrary function of the x's, or the natural one
            def f(s):
                x=X(s,0)|X(s,1)<<1|X(s,2)<<2; t=s^(fx(k) if X(s,i)&X(s,j) else 0)
                if r: 
                    for c in range(3): t^=fp(c) if r[x]>>c&1 else 0
                elif P(s,k): t^=(fp(i) if X(s,j) else 0)^(fp(j) if X(s,i) else 0)
                return t
            d=push(d,f)
            if bath:
                for c in range(3): d=even(d,fp(c))
        if a=="R":
            z={}
            for s,w in d.items(): z[X(s,i)]=z.get(X(s,i),0)+w
            o=g.choice(sorted(z)); d=even({s:w/z[o] for s,w in d.items() if X(s,i)==o},fp(i))
        assert sum(d.values())==1; m=max(m,best(d))
    return m
a=max(circuit(True) for _ in range(1500)); v=[circuit(False) for _ in range(1500)]
print("with bath, best knowledge of a pair:",a); print("without bath:",max(v),"share of circuits above 1/2:",sum(x>F(1,2) for x in v)/1500)
print("all as expected" if a==F(1,2) and max(v)>F(1,2) else "UNEXPECTED")
