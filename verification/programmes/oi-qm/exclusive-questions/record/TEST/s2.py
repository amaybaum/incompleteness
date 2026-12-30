# general: slice "now" known at time 0, record fresh at time T, cells C known in both digits, look t steps later. Infinite lattice, exact.
import random, itertools, time
import numpy as np
from s import nb, A, sub, solve
class W:
    def __init__(s,d,q): s.d=d; s.q=q; s.c={}; s.r=(0,)*d
    def U(s,k):          # column of U_k(A) at the origin
        if k==-1: return {}
        if k==-2: return {s.r:s.q-1}
        if k==0: return {s.r:1}
        if k not in s.c: s.c[k]=sub(A(s.U(k-1),s.q),s.U(k-2),s.q)
        return s.c[k]
    def at(s,k,n,m): return s.U(k).get(tuple(a-b for a,b in zip(n,m)),0)
    def sh(s,k,m,f): return {tuple(a+b for a,b in zip(n,m)):v*f%s.q for n,v in s.U(k).items()}
    def row(s,n,k,T,what,C):   # coefficient of every unknown in f_k(n)
        R={(0,)+m:v for m,v in s.sh(k-1,n,-1).items()}
        for c in C:
            v=-s.at(k,n,c)%s.q
            if v: R[(1,)+c]=v
        if what is not None:
            v=(-s.at(k-T-1,n,s.r) if what=="x" else -s.at(k-T,n,s.r))%s.q
            if v: R[STAR(s.d)]=v
        return R
    def sol(s,B,T,t,what,C):   # writing of x or p that avoids the cells B
        rows=[s.row(s.r,k,T,None,C) for k in (T-1,T)]+[s.row(n,k,T,what,C) for n in B for k in (T+t-1,T+t)]
        return solve([z for z in rows if z],STAR(s.d),s.q)
    def supp(s,w,T,t,what):
        o=set()
        for k in (T+t-1,T+t):
            f={}
            for key,v in w.items():
                if key==STAR(s.d): g=s.sh(k-T-1,s.r,-v) if what=="x" else s.sh(k-T,s.r,-v)
                else: g=s.sh(k-1 if key[0]==0 else k,key[1:],-v)
                for n,z in g.items(): f[n]=(f.get(n,0)+z)%s.q
            o|={n for n,z in f.items() if z}
        return o
def STAR(d): return (2,)+(0,)*d
def cand(w,T,t,what,C,rng,k):   # random short writing: ask it to avoid a random set of cells
    if k==0: return w.sol([],T,t,what,C)
    e=list(nb(w.r)); far=[n for m in e for n in nb(m)]
    D=rng.choice(e); side=[n for n in set(e+far+[w.r]) if sum(a*b for a,b in zip(n,D))<=(0 if k%2 else -1)]
    return w.sol(rng.sample(side,min(len(side),rng.randint(1,len(side)))),T,t,what,C)
def fact(w,T,t,what,C,tries,rng):
    for k in range(tries):
        z=cand(w,T,t,what,C,rng,k)
        if z:
            B=w.supp(z,T,t,what); y=w.sol(B,T,t,what,C)
            if y: assert not (w.supp(y,T,t,what)&B); return z,y
    return None
def pairf(w,T,t,C,tries,rng):
    for k in range(tries):
        x=cand(w,T,t,"x",C,rng,k); p=cand(w,T,t,"p",C,rng,k)
        if x and p:
            B=w.supp(x,T,t,"x")|w.supp(p,T,t,"p")
            if w.sol(B,T,t,"x",C) and w.sol(B,T,t,"p",C): return True
    return False
if __name__=="__main__":
    rng=random.Random(5)
    def st(s): return "".join(s)
    print("A. slice only, d=3: which single facts were found (steps 1..4)")
    for q in (2,3,5):
        w=W(3,q)
        for T in (0,1,2,3):
            print(" q",q,"T",T,[ "".join(c for c in "xp" if fact(w,T,t,c,[],25,rng)) or "-" for t in (1,2,3,4)],flush=True)
    print("B. slice at T=0 plus fully known cells C: pair fact found? steps 1..4   (no C = control, must be no)")
    e=(1,0,0); sets={"none":[],"e1":[e],"e1,e2":[e,(0,1,0)],"e1,-e1":[e,(-1,0,0)],"2e1":[(2,0,0)],"e1+e2":[(1,1,0)],"six neighbours":list(nb((0,0,0)))}
    for q in (2,3,5):
        w=W(3,q)
        for nme,C in sets.items(): print(" q",q,nme,[pairf(w,0,t,C,30,rng) for t in (1,2,3,4)],flush=True)
