import random,itertools,collections,sys
import ledger as G
from ledger import *
def say(n,ok,x=""): print(("ok   " if ok else "FAIL ")+n,x); R.append(ok)
R=[]; rng=random.Random(7)
# sense of the act against the matrix convention: fixed once on ONE carrier, then used everywhere
for q in (1,-1):
    G.QS=q
    if compare(1,40,8,random.Random(1))[2]==0: break
say("sense of turn fixed on one carrier",compare(1,200,10,rng)[2]==0,f"QS={G.QS}")
say("2 carriers, 300 programs",(r:=compare(2,300,14,rng))[2]==0,r)
say("3 carriers, 200 programs",(r:=compare(3,200,14,rng))[2]==0,r)
r=compare(4,250,20,rng); say("P6 withheld: 4 carriers, 250 programs of 20 steps (questions, sure answers, mismatches)",r[2]==0,r)
r=compare(3,200,14,rng,unit=0,turns=False); say("control: the EVEN law does NOT agree with the quantum rule",r[2]>0,r)
# even law has no half-step about X-Z-Y letters
L=Ledger(1,0); L.ask((1,),0)
try: L.turn((3,)); e=False
except ValueError: e=True
say("even law: the half-step stops the dial between two answers",e)
# square and P4
def lsum(n,unit):
    L=Ledger(n,unit); s=0
    for l in (1,2,3): a,o=L.ask((l,)*n,rng.randrange(2)); s^=a
    return s,o
res={(n,u):{lsum(n,u) for _ in range(20)} for n in (2,4,6,8) for u in (0,1)}
say("P4 withheld: XX..X + ZZ..Z + YY..Y for 2,4,6,8 carriers = m mod 2 (odd), 0 (even); third answer never open",
    all(res[n,1]=={((n//2)%2,False)} and res[n,0]=={(0,False)} for n in (2,4,6,8)),{k:v for k,v in res.items()})
import numpy as np
for n in (4,6):
    P=op((1,)*n)@op((2,)*n)@op((3,)*n); print("     matrices:",n,"carriers: product of the three =",P[0,0].real)
# three laboratories
def ghz(unit):
    out=set()
    for s in itertools.product((0,1),repeat=3):
        L=Ledger(3,unit)
        L.ask((1,2,2),0);L.ask((2,1,2),0);L.ask((2,2,1),0)
        t=0
        for j in (0,1,2): t^=L.ask(tuple(1 if i==j else 0 for i in range(3)),s[j])[0]
        out.add(t)
    return out
say("three laboratories, asked one after another in ONE place: XZZ=ZXZ=ZZX=0 then X+X+X = 1 (odd), 0 (even)",ghz(1)=={1} and ghz(0)=={0},(ghz(1),ghz(0)))
best=max(sum((a[x]^a[y+2]^a[z+4])==(1 if (x,y,z)==(0,0,0) else 0) for x,y,z in ((0,1,1),(1,0,1),(1,1,0),(0,0,0))) for a in itertools.product((0,1),repeat=6))
say("   own answers reach 3 of 4 settings",best==3)
# ledger states of n carriers
def states(n,unit):
    st=[()] ; seen=set(); W=[w for w in itertools.product(range(4),repeat=n) if any(w)]
    def full(L):
        D={(0,)*n:0}
        for e in L.E:
            for w,v in list(D.items()):
                x=L.join((w,v),e); D[x[0]]=x[1]
        return D
    L=Ledger(n,unit); out={}
    for j in range(n): L.ask(tuple(2 if i==j else 0 for i in range(n)),0)
    todo=[L]; out[frozenset(full(L).items())]=L
    while todo:
        L=todo.pop()
        for w in W:
            for h in (0,1):
                M_=L.copy(); M_.ask(w,h); k=frozenset(full(M_).items())
                if k not in out: out[k]=M_; todo.append(M_)
    return [dict(k) for k in out]
S2=states(2,1); say("2 carriers: 60 complete ledgers",len(S2)==60,len(S2))
S3=states(3,1); say("3 carriers: 1080 complete ledgers",len(S3)==1080,len(S3))
# P7 two-use test, letters only. word = (first signal, second signal, marker)
def twouse(S):
    B=0
    let=[(l,s) for l in (1,2,3) for s in (1,-1)]
    for D in S:
        v=lambda w:(1-2*D[w]) if w in D else 0
        for r in (1,2,3):
            T0={(a,b):v((0,a,b)) for a in (1,2,3) for b in (1,2,3)}; T1={(a,b):v((r,a,b)) for a in (1,2,3) for b in (1,2,3)}
            for (a,s) in let:
                for (c,t) in let:
                    x=max(s*T0[a,b]+t*T0[c,b] for b in (1,2,3))+max(-s*T1[a,b]+t*T1[c,b] for b in (1,2,3))
                    B=max(B,x)
    return B
b=twouse(S3); say("P7 withheld: two-use test, quarter turns only: best S = 2, mean win rate 3/4",b==2,(b,0.5+b/8))
from fractions import Fraction as F
say("   target of #2171: c=4/5, s=3/5, D=3/5: S and win rate",2*(F(4,5)+F(3,5)*F(3,5))==F(58,25) and F(1,2)+F(58,25)/8==F(79,100),(F(58,25),F(79,100)))
# P5 mixed pair
import itertools as it
def mixed(kind1,kind2):
    c1=[(x,z,y) for x in (0,1) for z in (0,1) for y in ((0,1) if kind1=="E" else (x^z,))]; c2=[(x,z,y) for x in (0,1) for z in (0,1) for y in ((0,1) if kind2=="E" else (x^z,))]
    def contact(s,i,h): return s[0][i]^s[1][i],tuple(tuple(v^(h if j!=i else 0) for j,v in enumerate(c)) for c in s)
    recs=collections.defaultdict(set)
    for s in it.product(c1,c2):
        for hs in it.product((0,1),repeat=3):
            t=s;r=[]
            for i,h in zip((0,1,2),hs): a,t=contact(t,i,h); r.append(a)
            recs[s].add(tuple(r))
    sets={frozenset(v) for v in recs.values()}
    dis=all(a==b or not a&b for a in sets for b in sets)
    return len(sets) if dis else None, {sum(r)%2 for v in recs.values() for r in v}
m=[mixed(a,b) for a,b in (("T","T"),("E","T"),("E","E"))]
say("P5 withheld: E joined to T: XX,ZZ,YY tells 8 apart and has no constant; T with T: 4, constant 0",m[0]==(4,{0}) and m[1]==(8,{0,1}) and m[2]==(8,{0,1}),m)
# settled lines sharing one hidden state (two carriers): largest families without an odd square's three rows
W=[w for w in itertools.product(range(4),repeat=2) if any(w)]
com=lambda p,q:walk(p,q)[2]%2==0
lines=sorted({frozenset((p,q,walk(p,q)[0])) for p in W for q in W if p<q and com(p,q)},key=sorted); ix={l:i for i,l in enumerate(lines)}
tri=set()
for a,b,c in itertools.combinations(lines,3):
    if a&b or a&c or b&c: continue
    # the nine questions form a square if three further lines cross them
    U=a|b|c; cross=[l for l in lines if l<=U and l not in (a,b,c)]
    if len(cross)==3 and not(cross[0]&cross[1] or cross[0]&cross[2] or cross[1]&cross[2]): tri.add(frozenset((ix[a],ix[b],ix[c])))
mx=0
for m_ in range(1<<15):
    c=bin(m_).count('1')
    if c>mx and not any(all(m_>>i&1 for i in t) for t in tri): mx=c
say("15 ways to settle two carriers, 20 forbidden triples; by these alone one hidden state lies in at most this many ways",len(lines)==15 and len(tri)==20,mx)
# stronger: whatever the hidden state answers to ONE further question must fit every line with two certain questions on it
wi={w:i for i,w in enumerate(W)}
eq=[]
for l in lines:
    p,q,r=sorted(l); d=walk(p,q)[1]; eq.append((sum(1<<wi[w] for w in l),d//2))
def fits(m_):
    D=0
    for i in range(15):
        if m_>>i&1: D|=eq[i][0]
    piv={}
    for m,c in eq:
        if bin(m&D).count('1')<2: continue
        while m:
            h=m.bit_length()-1
            if h in piv: m^=piv[h][0]; c^=piv[h][1]
            else: piv[h]=(m,c); break
        if not m and c: return False
    return True
best=0; number=collections.Counter()
for m_ in range(1,1<<15):
    c=bin(m_).count('1')
    if c>=best and fits(m_): best=max(best,c); number[c]+=1
say("   with one further question asked: at most this many of the 15 ways",best==5,(best,number[best]))
# classical benchmark of the two-use test
win=lambda r,a,b:sum(((a[x]*b[y])*(1 if y==0 else r)*(-1 if (x,y)==(0,1) else 1))==1 for x in (0,1) for y in (0,1))
best=max(win(r,a,b) for r in (1,-1) for a in it.product((1,-1),repeat=2) for b in it.product((1,-1),repeat=2))
late=max(sum(((a[x]*b[y])*(1 if y==0 else r[x])*(-1 if (x,y)==(0,1) else 1))==1 for x in (0,1) for y in (0,1)) for r in it.product((1,-1),repeat=2) for a in it.product((1,-1),repeat=2) for b in it.product((1,-1),repeat=2))
tell=max(sum(((a[x]*b[2*x+y])*(1 if y==0 else r)*(-1 if (x,y)==(0,1) else 1))==1 for x in (0,1) for y in (0,1)) for r in (1,-1) for a in it.product((1,-1),repeat=2) for b in it.product((1,-1),repeat=4))
say("two-use test, all ordinary courses: best 3 of 4; 4 of 4 if the first sign may still change, or if the marker reader hears the signal setting",(best,late,tell)==(3,4,4),(best,late,tell))
print("all as expected" if all(R) else "NOT as expected")
