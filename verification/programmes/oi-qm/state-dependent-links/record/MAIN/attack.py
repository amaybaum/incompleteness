"""Attacks on the world of well.py. Every number: success of B's side in telling A's setting a (0.5 = nothing)."""
import sys; sys.path.insert(0,'MAIN'); sys.dont_write_bytecode=True
from well import *
import well
def tell(plan,n=60,e=0.9,**k):
    ok=0
    for i in range(n):
        a=int(rng.integers(2)); ok+=plan(a,e,**k)==a
    return round(ok/n,3)
def one(a,e): A,B,l,s,f=run(a,1,e,rng); return B                       # B alone, setting 1
def one_known(a,e): return one(a,1.0)                                    # well laid down with known digits (all zero)
def later(a,e):                                                          # B's second question two ticks later through the same link
    A,B,l,s,f=run(a,1,e,rng); o,x=f; o,x=fwd(o,x); return B^int(x[W])
def second_link(a,e):                                                    # extra apparatus: a second link of B to the same well digit
    A,B,l,s,f=run(a,1,e,rng); return B^l
def neighbours(a,e):                                                     # reader inside the ball holds the site W itself one tick later
    A,B,l,s,f=run(a,1,e,rng); return B^int(f[0][W])
def near(a,e):                                                           # holds all six neighbours of W one tick later
    A,B,l,s,f=run(a,1,e,rng); v=0
    for ax in range(3):
        for q in(1,-1):
            d=[0,0,0]; d[ax]=q; v+=int(f[1][add(W,d)])
    return B^(v>3)
def meet(a,e): A,B,l,s,f=run(a,1,e,rng); return B^A                     # both answers brought together later: no signal, only the link
for nm,f in(('B alone',one),('well laid down with completely known digits',one_known),('B asks again two ticks later',later),('B has a second link to the same digit',second_link),('B has a reader at the well site itself',neighbours),('B reads the six neighbours of the site',near),('A and B compare notes later (allowed)',meet)):
    print(f'{nm:48}',tell(f))
