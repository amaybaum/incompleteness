"""Who can get what: toy carrier T, three-digit carrier E and the ledger law (odd), two carriers.
Outside analyst: number of complete descriptions.  Inhabitant: the largest number of starts that one test tells apart with certainty."""
import itertools as it, collections
from ledger import *
import check_states as cs
R=[]
def say(n,ok,x=""): R.append(ok); print(("ok   " if ok else "FAIL ")+n,x)
W=[w for w in it.product(range(4),repeat=2) if any(w)]
# digits worlds
def dig(kind):
    c=[(x,z,y) for x in (0,1) for z in (0,1) for y in ((0,1) if kind=="E" else (x^z,))]
    return list(it.product(c,c))
IX={1:0,2:1,3:2}
def contact(s,p,h):
    a=0;out=[]
    for c,l in zip(s,p):
        if l: a^=c[IX[l]]
    for c,l in zip(s,p): out.append(c if not l else tuple(v^(h if j!=IX[l] else 0) for j,v in enumerate(c)))
    return a,tuple(out)
def records(step,s,test,push):
    """all records over the unknown pushes; push = list of names, equal names = the same push digit; '0' = known to be 0"""
    names=sorted(set(push)-{'0'}); out=set()
    for vals in it.product((0,1),repeat=len(names)):
        v=dict(zip(names,vals)); v['0']=0; t=s;r=[]
        for p,n in zip(test,push): a,t=step(t,p,v[n]); r.append(a)
        out.add(tuple(r))
    return frozenset(out)
def disjoint(sets):
    """largest number of pairwise disjoint sets (greedy is exact here when the distinct sets are pairwise disjoint; otherwise an upper bound by hitting records)"""
    S=set(sets)
    if all(a==b or not a&b for a in S for b in S): return len(S),True
    return min(len({min(x) for x in S}),len({max(x) for x in S})),False
def led_step(k,p,h):
    L=Ledger(2,1); L.E=list(k); a,_=L.ask(p,h); return a,tuple(sorted(L.E))
import functools
led_step=functools.lru_cache(None)(led_step)
LED=[tuple(sorted(L.E)) for L in cs.ledgers(2)]
def cap(step,starts,pushes,k):
    best=0
    for test in it.product(W,repeat=k):
        for push in pushes:
            best=max(best,disjoint([records(step,s,test,push) for s in starts])[0])
    return best
T,E_=dig("T"),dig("E")
print("complete descriptions: T",len(T),"E",len(E_),"ledger",len(LED))
say("complete descriptions 16, 64, 60",(len(T),len(E_),len(LED))==(16,64,60))
fresh=[tuple("abc"[:k]) for k in (2,)]
r={}
for nm,step,st in (("T",contact,T),("E",contact,E_),("ledger",led_step,LED)):
    r[nm]=(cap(step,st,[("a","b")],2),cap(step,st,[("a","a")],2),cap(step,st,[("0","0")],2))
print("tests of two questions: told apart with (fresh unknown pushes, one unknown push used twice, known pushes):",r)
three=[((1,1),(2,2),(3,3)),((1,0),(2,0),(1,0)),((1,0),(0,1),(1,1)),((1,1),(2,2),(1,2)),((1,0),(2,0),(0,1)),((1,0),(0,1),(2,0)),((1,0),(1,0),(2,0))]
four=[((1,0),(2,0),(0,1),(0,2))]
def capl(step,starts,tests,push): return max(disjoint([records(step,s,t,push) for s in starts])[0] for t in tests)
r3={nm:(capl(step,st,three,"abc"),capl(step,st,three,"aba"),capl(step,st,three,"000"),capl(step,st,four,"0000")) for nm,step,st in (("T",contact,T),("E",contact,E_),("ledger",led_step,LED))}
print("chosen tests of three (fresh, returned, known) and X1,Z1,X2,Z2 with known pushes:",r3)
# ledger: all tests of three questions, all known push strings (known pushes include every other case: fix the unknown ones)
mx=0
for test in it.product(W,repeat=3):
    for hs in it.product((0,1),repeat=3):
        out=set()
        for s in LED:
            t=s;rec=[]
            for p,h in zip(test,hs): a,t=led_step(t,p,h); rec.append(a)
            out.add(tuple(rec))
        mx=max(mx,len(out))
say("ledger law: known, returned or fresh pushes, all tests of three questions: at most 4 told apart",mx==4,mx)
say("toy T: known pushes read all 16",r3["T"][3]==16); say("E with fresh pushes: 8",r3["E"][0]==8); tt=[((1,0),(2,0),(1,0),(0,1))]
v=(capl(contact,T,tt,"abcd"),capl(contact,T,tt,"aaab"),capl(led_step,LED,tt,"aaab"))
say("X1,Z1,X1 with ONE unknown push, then X2: toy T 8 (4 with fresh pushes), ledger 4",v==(4,8,4),v)
# known pushes in the ledger law let one side choose the other side's answer
s=Ledger(2,1); s.ask((1,1),0); s.ask((2,2),0)
far=set()
for h in (0,1):
    t=s.copy(); t.ask((1,0),h); far.add(t.ask((0,1),0)[0])
say("ledger law, linked pair: whoever knows the push digit chooses the partner's answer, so a message gets through",far=={0,1})
# a contact that reads the LETTERS kept in the carriers' columns
lines={tuple(sorted(w for w,_ in k)) for k in LED}
full={frozenset(cs.full(L)) for L in cs.ledgers(2)}
say("letters alone (which questions were settled last): kinds of ledger an outside analyst sees",len(full)==15,len(full))
# the mark: after settling a pair in any of the 15 ways and losing the answers, does any listed test see which way it was?
ways=collections.defaultdict(list)
for k,L in zip(LED,cs.ledgers(2)): ways[frozenset(w for w in cs.full(L) if any(w))].append(k)
same=True
for test in it.product(W,repeat=3):
    tables=set()
    for ks in ways.values():
        c=collections.Counter()
        for s in ks:
            for hs in it.product((0,1),repeat=3):
                u=s;r=[]
                for p,h in zip(test,hs): a,u=led_step(u,p,h); r.append(a)
                c[tuple(r)]+=1
        tables.add(tuple(sorted(c.items())))
    same&=len(tables)==1
say("ledger law: the 15 ways of settling, answers lost, give equal record frequencies in all 3375 tests of three questions, though their hidden states never agree",same and len(ways)==15)
# two boxes side by side, four carriers
def box2(unit):
    J=Ledger(4,unit); lg=lambda a,b: J.join((a,0),(b,0))
    xx,zx,xz,zz=(1,1,0,0),(2,1,0,0),(1,2,0,0),(2,2,0,0); x_,z_=(0,0,1,1),(0,0,2,1)
    P1,P2,P3,P4=lg(xx,x_),lg(zx,z_),lg(xz,x_),lg(zz,z_); g,g2=lg((P1[0]),(P2[0])),lg((P3[0]),(P4[0]))
    assert g[0]==g2[0]==(3,0,3,0); return P1[1]^P2[1]^P3[1]^P4[1]^g[1]^g2[1]
say("two boxes: sum of the six constants is 0 in the odd AND the even rule, so a certain pair beside a copy has a+b+c+d=0 (Bell value 2)",box2(1)==0 and box2(0)==0)
print("all as expected" if all(R) else "NOT as expected")
