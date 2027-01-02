"""Exact counts for the small worlds of A2's report. Fractions only.  Directions 0,60,120 are numbered 0,1,2; the answer "no" turns a
direction by half a turn, so the six labels are Z6 (label l = direction l mod 3.. see lab()).  An arc c in Z6 stands for the angle 60c."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
dist=lambda a,b:min((a-b)%6,(b-a)%6)
yes=lambda l,c:dist(l,c)<=1            # label l (a direction with a sign) says yes on the arcs within one step of it
W={-1:F(1,4),0:F(1,2),1:F(1,4)}        # how the arcs lie round a prepared label
q_table={0:F(1),1:F(3,4),2:F(1,4),3:F(0)}   # quantum chance of yes for angle 0,60,120,180
tv=lambda p,r:sum(abs(p.get(k,0)-r.get(k,0)) for k in set(p)|set(r))/2
prep=lambda l:{(l+d)%6:w for d,w in W.items()}
def mix(*ps):
    o=defaultdict(F)
    for w,p in ps:
        for k,v in p.items(): o[k]+=w*v
    return dict(o)
fair=lambda l:mix((F(1,2),prep(l)),(F(1,2),prep((l+3)%6)))
print("1. SIX ARCS, one body, fresh devices")
ok=all(sum(w for c,w in prep(a).items() if yes(b,c))==q_table[dist(a,b)] for a in range(6) for b in range(6))
print("   all 36 chances P(b|a) as 1,3/4,1/4,0:",ok)
U={c:F(1,6) for c in range(6)}
print("   spreads after an unused reading along 0,60,120:",[[str(fair(l).get(c,0)) for c in range(6)] for l in range(3)])
print("   distances: nu0-nu60",tv(fair(0),fair(1)),"| nu0-nu120",tv(fair(0),fair(2)),"| nu0-even",tv(fair(0),U))
def read(p,l):                          # unused bookkeeping: {answer: (chance, spread after)}
    y=sum(v for c,v in p.items() if yes(l,c)); return {1:(y,prep(l)),0:(1-y,prep((l+3)%6))}
def table(p,seq):
    out={():(F(1),p)}
    for l in seq:
        n={}
        for r,(w,s) in out.items():
            for a,(v,t) in read(s,l).items(): n[r+(a,)]=(w*v,t)
        out=n
    return {r:w for r,(w,s) in out.items()}
starts=[U]+[fair(l) for l in range(3)]
print("   even start and the three fair mixtures agree in all sequences up to 4 readings:",
      all(table(s,q)==table(U,q) for n in range(1,5) for q in product(range(3),repeat=n) for s in starts))

print("2. THE SAME BODY IN A CLOSED ONE-TO-ONE WORLD: device = 4 start contents of 6")
inv=defaultdict(int); used=set(); cnt=defaultdict(int); good=True
for c in range(6):
    for u in range(4):
        s=yes(0,c); l=0 if s else 3; new=(l+[-1,0,0,1][u])%6; d=cnt[new]; cnt[new]+=1; good&=d<6; used.add((new,d))
print("   24 starts go to",len(used),"different ends; device contents needed:",max(cnt.values()),"; so share of device balance used at start:",F(4,max(cnt.values())))

print("3. SWAP WORLD: bodies are (label b, j in Z4); reader = a prepared body + blank pointer")
B=[(b,j) for b in range(6) for j in range(4)]; arc=lambda x:(x[0]+[-1,0,0,1][x[1]])%6; turn=lambda y,s:y if s else ((y[0]+3)%6,y[1])
def swap(x,y): s=yes(y[0],arc(x)); return turn(y,s),x,s    # body leaves as the turned device, device keeps the old body
ends=[swap(x,y) for x in B for y in B]
print("   576 starts,",len(set(ends)),"different ends with pointer;",len({e[:2] for e in ends}),"without")
def run(starts,seq,reuse=()):
    """starts: {body: weight}; devices fresh, label = direction, j even. reuse: afterwards read the leftover of reader 0 along these."""
    out=defaultdict(F)
    def go(x,k,rec,w,left):
        if k<len(seq):
            for j in range(4):
                nb,ld,s=swap(x,(seq[k],j)); go(nb,k+1,rec+(s,),w/4,left if left is not None else ld)
        elif k<len(seq)+len(reuse):
            j=0                                       # the reader's own j never decides its answer
            nb,ld,s=swap(left,(reuse[k-len(seq)],j)); go(x,k+1,rec+(s,),w,ld)   # the leftover comes back as the new leftover
        else: out[rec]+=w
    for x,w in starts.items(): go(x,0,(),w,None)
    return dict(out)
pr=lambda l:{(l,j):F(1,4) for j in range(4)}
mx=lambda l:mix((F(1,2),pr(l)),(F(1,2),pr(l+3))); allb={x:F(1,24) for x in B}
q3=lambda l,seq:table(prep(l),seq)
bc=lambda d:{k:v for k,v in d.items() if v}
print("   every prepared label, all sequences of up to 3 readings as the arcs:",
   all(bc({tuple(map(int,r)):w for r,w in run(pr(l),q).items()})==bc(q3(l,q)) for l in range(6) for n in (1,2,3) for q in product(range(3),repeat=n)))
S=[mx(0),mx(1),mx(2),allb]
print("   fair mixtures: distance as spreads",tv(mx(0),mx(1)),"; largest difference with fresh readers (up to 3):",
   max(tv(run(a,q),run(b,q)) for n in (1,2,3) for q in product(range(3),repeat=n) for a in S for b in S))
print("   leftover read again, one direction:",max(tv(run(mx(0),(q,),(k,)),run(mx(1),(q,),(k,))) for q in range(3) for k in range(3)),
      "; two directions:",max(tv(run(mx(0),(q,),k),run(mx(1),(q,),k)) for q in range(3) for k in product(range(3),repeat=2)))
print("   P(the two answers agree), reader 0 then leftover along 60, for the mixtures 0,60,120:",
   [str(sum(w for r,w in run(mx(l),(0,),(1,)).items() if r[0]==r[1])) for l in range(3)])

def as_reader(l):                       # a 0+ body is read BY the unknown body, then read along 0 by a fresh reader
    t=F(0)
    for x,w in pr(0).items():
        for y,v in mx(l).items():
            nb=swap(x,y)[0]; t+=w*v*sum(F(1,4) for j in range(4) if swap(nb,(0,j))[2])
    return t
print("   the mixtures used as READERS on a 0+ body; chance that it is still 0+:",[str(as_reader(l)) for l in range(3)])

print("4. SHARED SECRET: body shows c = arc+g, g even in Z6 and known to every device")
def sec(seq):
    st={(c,g):F(1,36) for c in range(6) for g in range(6)}; kept=True; st0=st
    for l in seq:
        n=defaultdict(F)
        for (c,g),w in st.items():
            s=yes(l,(c-g)%6); L=l if s else (l+3)%6
            for a,v in prep(L).items(): n[((a+g)%6,g)]+=w*v
        st=dict(n); m=defaultdict(F)
        for (c,g),w in st.items(): m[c]+=w
        kept&=all(m[c]==F(1,6) for c in range(6))
    return kept,tv(st0,st)
print("   body's own spread kept exactly in all sequences up to 3:",all(sec(q)[0] for n in (1,2,3) for q in product(range(3),repeat=n)),
      "; change of the joint spread of body and secret after one reading:",sec((0,))[1])

print("5. SHARP DEVICE, DEFINITE LAW: three contents a third of a turn apart")
rows=[F(sum(r),3) for r in product((0,1),repeat=3)]
print("   possible yes-shares of the mixture 0,120,240 for one sharp device:",sorted(set(map(str,rows))),"; least distance from 1/2:",min(abs(r-F(1,2)) for r in rows))

print("6. LAW THAT FORGETS: two bits, reading one clears the other")
X=list(product((0,1),repeat=2)); acts=[(lambda x:x[0],lambda x:(x[0],0)),(lambda x:x[1],lambda x:(0,x[1]))]
import copy
def span_dim(vs):
    m=[list(map(F,v)) for v in vs]; r=0
    for c in range(len(m[0]) if m else 0):
        p=next((i for i in range(r,len(m)) if m[i][c]),None)
        if p is None: continue
        m[r],m[p]=m[p],m[r]; m[r]=[a/m[r][c] for a in m[r]]
        for i in range(len(m)):
            if i!=r and m[i][c]: m[i]=[a-m[i][c]*b for a,b in zip(m[i],m[r])]
        r+=1
    return r
def dims(X,acts,rec=(0,1),kmax=12):
    idx={x:i for i,x in enumerate(X)}; fs={tuple([1]*len(X))}; ds=[1]
    for _ in range(kmax):
        new=set(fs)
        for f in fs:
            for e,T in acts:
                for r in rec: new.add(tuple(f[idx[T(x)]] if e(x)==r else 0 for x in X))
        fs=new; ds.append(span_dim(list(fs)))
        if ds[-1]==ds[-2]: break
    return ds
d=dims(X,acts); print("   accessible numbers by length of plan:",d,"of",len(X),"; so 00+11 and 01+10 are alike though every two single contents differ")
acts2=[(lambda x:x[0],lambda x:(x[1],x[0]))]
print("   control, a one-to-one law on two bits (answer = first bit, then exchange):",dims(X,acts2))

def clones(p,a,b):                      # two bodies with the SAME arc, one read along a, the other along b
    return sum(w for c,w in p.items() if yes(a,c)!=yes(b,c))
print("   six arcs, two bodies with the same hidden arc, read along 60 and 120: chance of different answers from even-0, even-60:",clones(fair(0),1,2),clones(fair(1),1,2))

print("7. ONE SPREAD KEPT EXACTLY, REPEATS FAIL IN 1/4: eight answer patterns (answers along 0,60,120)")
P8=list(product((0,1),repeat=3)); odd1=lambda y:y[0]==y[2]!=y[1]     # the class in which the middle differs from both others
def step8(st,q):
    """answer = pattern of the old contents; new class of contents even; turned so that it confirms the answer, except in class odd1"""
    o=defaultdict(F)
    for (rec,x),w in st.items():
        a=x[q]
        for y in P8:
            if (y[q]==a)!=odd1(y): o[(rec+(a,),y)]+=w/4
    return dict(o)
def two(q,m):
    st=step8({((),y):F(1,8) for y in P8},q); k=defaultdict(F)
    for (r,y),w in st.items(): k[y]+=w
    st=step8(st,m); return sum(w for (r,y),w in st.items() if r[0]!=r[1]),all(v==F(1,8) for v in k.values())
print("   chance that two answers differ, rows first reading, columns second:",[[str(two(q,m)[0]) for m in range(3)] for q in range(3)],"; spread kept:",all(two(q,0)[1] for q in range(3)))

print("8. ONLY TIME HIDES IT: ring of n two-valued cells, each look shows cell 1 and turns the ring by one")
for n in (3,5,8):
    a=defaultdict(F); a[tuple([0]*n)]=F(1); b=tuple([0]*(n-1)+[1])
    first=next(L for L in range(1,20) if tuple(b[i%n] for i in range(L))!=tuple([0]*L))
    print(f"   n={n}: contents that differ in the last cell look the same for {first-1} looks and differ with certainty at look {first}")

print("9. ONE LOOK PER RUN: six arcs, turning, then the only look")
print("   accessible numbers:",span_dim([[1]*6]+[[int(yes(0,(c+t)%6)) for c in range(6)] for t in range(6)]),"of 6")
m={0:(F(1),)}
p60=sum(w for c,w in mix((F(3,4),prep(0)),(F(1,4),prep(3))).items() if yes(1,c))
print("10. CLASS CHANGES, ONE COUNT STAYS: start 60 yes, unused reading along 0: chance of yes along 0 before/after:",
      sum(w for c,w in prep(1).items() if yes(0,c)),sum(w for c,w in mix((F(3,4),prep(0)),(F(1,4),prep(3))).items() if yes(0,c)),"; along 60: 1 /",p60)
import math
print("11. SIZES: 0,45,90: excess over the triangle rule",round(.5-2*math.sin(math.pi/8)**2,4),"; least factor",round(2-4*math.sin(math.pi/8)**2,4),
      "; with an ordinary yes/no note",round(2*(2-4*math.sin(math.pi/8)**2),4))
print("    independent copies that suffice for error 1/100 on both sides, 2 ln(100)/eta^2:",{e:math.ceil(2*math.log(100)/e**2) for e in (.25,.2071,.01,.001)})
