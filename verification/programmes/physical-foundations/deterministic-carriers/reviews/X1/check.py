"""Independent checks of the closed-world claims (own programs). numpy only; ends 'all as expected'."""
import numpy as np, math, itertools as it
from fractions import Fraction as F
from brute import run, bestS, lab
bad=[]
def ok(n,c,info=""):
    print("ok  " if c else "BAD ",n,info); 
    if not c: bad.append(n)
rng=np.random.default_rng(5)
print("1. Tiny worlds: random law, independent biased start, best answers over all functions of what a wing may read")
r=run(1500,seed=7); mx={k:max(v) for k,v in r.items()}
ok("T1 disjoint pasts: at most 2",mx["T1"]<=2+1e-9,(len(r["T1"]),round(mx["T1"],9)))
ok("T2 fresh cell, one-to-one: at most 2",mx["T2"]<=2+1e-9,(len(r["T2"]),round(mx["T2"],9)))
ok("laboratory present only for some shared histories, chance not depending on the setting: at most 2",mx["T2h"]<=2+1e-9,len(r["T2h"]))
ok("setting merely USES a fresh source: up to 4",mx["words"]>3.99,f"mean {np.mean(r['words']):.2f}")
ok("fair fresh settings, but aborted runs dropped, abort looks at the setting: up to 4",mx["abort"]>3.99)
print("2. Smallest explicit cases, exact fractions")
def S(runs):
    n={};e={}
    for w,a,b,q,s in runs:
        if a is None or b is None: continue
        n[a,b]=n.get((a,b),0)+w;e[a,b]=e.get((a,b),0)+w*(-1)**(q^s)
    E={k:F(e[k])/n[k] for k in n}; assert len(E)==4
    return max(abs(sum(E.values())-2*E[k]) for k in E)
B=(0,1)
def ans(x,y,c,a,b): return c^(y&(a^x)), c^(x&y)^(x&(b^y))      # each wing corrects for its own change of the setting
v=S([(F(1),a,b,*ans(x,y,c,a,b)) for x,y,c,l,m,u,t in it.product(B,repeat=7) for a,b in [(u if l else x, t if m else y)]])
ok("setting = own fair cell in half of the runs, shared bit in the other half: S = 7/2 > 2",v==F(7,2),v)
v=S([(F(1),u if u==x else None,t if t==y else None,c,c^(x&y)) for x,y,c,u,t in it.product(B,repeat=5)])
ok("fair fresh settings, run dropped unless setting = shared bit: S = 4 on the quarter kept",v==4)
v=S([(F(1),u^x,t^y,c,c^(x&y)) for x,y,c,u,t in it.product(B,repeat=5)])
ok("shared bit plus fair own cell mod 2: at most 2",v<=2,v)
# robust form: chance of the setting varies by a relative eps with the shared cells
def rob(eps):
    e=F(eps); runs=[]
    for x,y,c,a,b in it.product(B,repeat=5):
        w=(1+e if a==x else 1-e)*(1+e if b==y else 1-e); runs.append((w,a,b,*ans(x,y,c,a,b)))
    return S(runs)
t=[(e,rob(e)) for e in (F(0),F(1,100),F(1,20),F(1,10),F(1,2),F(1))]
ok("robust form S <= 2 + 16 eps/(1+eps)^2",all(s<=2+16*e/(1+e)**2 for e,s in t),[(str(e),round(float(s),4)) for e,s in t])
print("3. Budget numbers")
D=lambda w:w*math.log2(w/.75)+((1-w)*math.log2((1-w)/.25) if w<1 else 0)
d=D((2+math.sqrt(2))/4); bits=.5*math.log2(math.pi*1e80/2)
ok("0.0463 bits, 21.6 runs per bit, 133.2 bits, 2,879 runs",abs(d-.046274)<1e-6 and int(1/d)==21 and round(bits,1)==133.2 and round(bits/d)==2879,(round(d,6),1/d,bits,bits/d))
# exact tail against the bound, best X
def tail(n,m): return sum(F(math.comb(n,k)*3**k,4**n) for k in range(m,n+1))
for n in (20,200,1000):
    m=math.ceil(n*(2+math.sqrt(2))/4); print(f"   n={n}: exact chance of >= {m} wins {float(tail(n,m)):.2e}, bound {2**(-n*D(m/n)):.2e}")
    ok("   bound holds",float(tail(n,m))<=2**(-n*D(m/n)))
ok("Lean instance 0.56",(5/3)**20/(17/9)**17<=.56,round((5/3)**20/(17/9)**17,4))
# any value of a conserved sum, by a reference start with the matching density
N=200; K=[1/(math.comb(N,s)*(s/N)**s*(1-s/N)**(N-s)) for s in range(N+1)]
naive=[N-math.log2(math.comb(N,s)) for s in range(N+1)]
ok("any value s of the sum: matching reference start gives K largest at half filling",max(K)==K[N//2] and abs(K[N//2]-math.sqrt(math.pi*N/2))<.1,f"K(half)={K[N//2]:.2f}, K(s=20)={K[20]:.2f}")
print(f"   with the uniform reference instead, s=20 of 200 costs {naive[20]:.0f} bits (grows with the volume)")
# memory: exhaustive best strategy for two runs where run 2 may use everything of run 1
# win chance of run 2 given each history of run 1 is <= 3/4, so P(2 wins)<=9/16
best=0
TT=list(it.product(B,repeat=4)); w1=[[int((T[a]^T[2+b])==(a&b)) for a in B for b in B] for T in TT]
top=max(sum(x) for x in w1)
for T in w1:       # after each of the 4 setting pairs any strategy may follow
    best=max(best,sum(x*top for x in T))
ok("two runs with full memory: best chance of two wins 9/16",F(best,16)==F(9,16))
print("4. Equilibrium: three-valued cells, 2 x 5 strip, unequal pairs cost 1; screen = middle column; answers any function")
st=np.array(list(it.product(range(3),repeat=10)),dtype=np.int8)   # columns c: cells 2c,2c+1
def en(st):
    e=np.zeros(len(st))
    for c in range(5):
        e+=st[:,2*c]!=st[:,2*c+1]
        if c<4: e+=(st[:,2*c]!=st[:,2*c+2]).astype(int)+(st[:,2*c+1]!=st[:,2*c+3])
    return e
E=en(st); g=lambda cols:sum(st[:,c].astype(int)*3**i for i,c in enumerate(cols)); vA=g(range(6)); vB=g(range(4,10))
for T in (1.2,2.,4.,8.):
    w=np.exp(-E/T);w/=w.sum(); a=np.minimum(st[:,0],1).astype(int); b=np.minimum(st[:,8],1).astype(int)
    p=min(w[(a==x)&(b==y)].sum() for x in B for y in B)
    s=bestS(w,a,b,vA,vB,rng,3); kap=3*math.tanh(1/(2*T)); bd=2+4*2*kap**2/p
    if kap<1: ok(f"   T={T}: best S {s:.5f} <= bound {bd:.2f} (kappa {kap:.2f})",s<=bd)
    else: print(f"   T={T}: kappa {kap:.2f} >= 1, no claim; best S {s:.5f}")
# influence of one neighbour, exact maximum for the three-valued energy with six neighbours
def infl(T):
    m=0
    for n in it.product(range(6),repeat=3):
        if sum(n)!=5: continue
        P=[]
        for k in range(3):
            c=list(n);c[k]+=1; z=[math.exp(x/T) for x in c]; P.append([x/sum(z) for x in z])
        for i in range(3):
            for j in range(i): m=max(m,.5*sum(abs(x-y) for x,y in zip(P[i],P[j])))
    return m
lo,hi=1.,4.
for _ in range(50):
    mid=(lo+hi)/2; lo,hi=(mid,hi) if 6*infl(mid)>1 else (lo,mid)
Tb=1/(2*math.atanh(1/6))
ok("threshold 2.97 correct; exact influence gives a slightly lower one",abs(Tb-2.972)<1e-3 and hi<=Tb+1e-9,(round(Tb,3),round(hi,3)))
print("5. One shared value per world: ensemble value and value in one world differ")
# two worlds (phases) h=0,1; in phase h the settings are fair-biased towards h, answers may read h
runs=[]
for h,a,b in it.product(B,repeat=3):
    w=(F(3,4) if a==h else F(1,4))*(F(3,4) if b==h else F(1,4))
    runs.append((h,w,a,b))
bestens=0;bestin=0
for T0,T1 in it.product(TT,repeat=2):
    rr=[(w,a,b,(T0,T1)[h][a],(T0,T1)[h][2+b]) for h,w,a,b in runs]
    bestens=max(bestens,S(rr)); bestin=max(bestin,S(rr[:4]),S(rr[4:]))
ok("mean over worlds above 2, inside each world at most 2",bestens>2 and bestin<=2,(str(bestens),str(bestin)))
print("all as expected" if not bad else "FAILED "+str(bad))
