"""BY: exact examples and counts behind REPORT.md (B2 review). No arguments."""
import random,itertools
from fractions import Fraction as F
from math import sqrt
ok=True
def say(t,g,w):
    global ok; ok&=g==w; print('   ' if g==w else 'XX ',t,g)
sg=lambda b:1-2*b
B=(0,1)
# 1 three questions: Z always +1 (a perfect copy exists everywhere), X and Y the arithmetic box
def p(x,y,a,b): return F(1,2)*(a^b==(x&(y=='Y'))) if y!='Z' else F(1,2)*(b==0)
E=lambda x,y:sum(sg(a)*sg(b)*p(x,y,a,b) for a in B for b in B)
say('perfect copy of Z (k = +1): S with X, Y; with X, Z',(E(0,'X')+E(1,'X')+E(0,'Y')-E(1,'Y'),max(abs(E(0,'X')+E(1,'X')+s*(E(0,'Z')-E(1,'Z'))) for s in (1,-1))),(4,2))
say('   silent both ways',(all(sum(p(0,y,a,b) for a in B)==sum(p(1,y,a,b) for a in B) for y in 'XYZ' for b in B),len({tuple(sum(p(x,y,a,b) for b in B) for a in B) for x in B for y in 'XYZ'})),(True,1))
# 2 dropped runs with unequal losses: each run local, types A (nothing lost), B (P drops x=0), C (C drops y=0)
def drop(S):
    q=(S-2)/4; types=[((4-S)/2,(1,1),(1,1)),(q,(0,1),(1,-1)),(q,(1,-1),(0,1))]
    k={};e={}
    for x in B:
        for y in B:
            n=sum(w*a[x]*b[y] for w,a,b in types); k[x,y]=sum(w for w,a,b in types if a[x] and b[y]); e[x,y]=n/k[x,y]
    return e[0,0]+e[0,1]+e[1,0]-e[1,1],1-sum(k.values())/4,k
s,l,k=drop(F(14,5)); say('unequal loss: S, lost share (B2 says at least 2/7)',(s,l),(F(14,5),F(1,5)))
s,l,_=drop(sqrt(8)); say('unequal loss at 2 sqrt 2: S^2, lost %',(round(s*s,6),round(100*l,1)),(8.0,20.7))
# 3 tied settings, all local: start digit u, C's setting y = u, P answers u: P reads C's setting
say('tied settings, local: P\'s answer given y',[u for y in B for u in B if y==u],[0,1])
# 4 quantum pair, Z traced with agreement c: S = 2 sqrt(2-c^2); best right share of a copy
g=lambda S:round(100*(1+sqrt(max(0,2-S*S/4)))/2,1)
say('quantum: a copy can be right in at most (%), S = 14/5, 2 sqrt 2 (silence alone: 80, 79.3)',(g(2.8),g(sqrt(8))),(60.0,50.0))
say('quantum: S left by one trace right in 55 %',round(2*sqrt(2-.1**2),3),2.821)
# 5 doubled laboratories, n questions, every life wins every time: lives per laboratory = closure of one life
def lives(n):
    A={(0,)*n}
    while True:                       # B_y = A + xy for every x, so A is closed under every shift x
        C=A|{tuple(a^x for a,x in zip(l,X)) for l in A for X in itertools.product(B,repeat=n)}
        if C==A: return len(A)
        A=C
say('lives per laboratory after 1..5 questions',[lives(n) for n in range(1,6)],[2,4,8,16,32])
# 6 world Z with birth, own version: every content is a sum of digits, so laws are compared exactly through their linear relations
def go(near,far,spare=False,known=False):
    c={};l={};cnt=[0]; out=[]
    def dig(): cnt[0]+=1; return 1<<cnt[0]
    def cut(i):
        if i in l: del l[l.pop(i)[0]]
    def birth(i,j):
        cut(i);cut(j);u=dig();c[i]=[u,u];c[j]=[u,u];l[i]=[j,0];l[j]=[i,0];return u
    def used(i,lane):
        if i in l:
            b,o=l.pop(i);ob=l.pop(b)[1]
            if lane^o: c[b][1^ob]^=1                     # lowest bit = constant 1
    def do(m):
        if m[0]=='H':
            c[m[1]].reverse()
            if m[1] in l: l[m[1]][1]^=1
        elif m[0]=='K':
            i,j=m[1:];used(i,0);used(j,1);a,b=c[i][0],c[j][1]
            if spare: c[j]=[a,b]                          # control: the first carrier keeps its second bit
            else: c[i]=[a,b];c[j]=[a,b]
            return a
        else: birth(*m[1:])
    for i in range(8,12): c[i]=[dig(),dig()]
    for i in range(4):
        u=birth(i,4+i)
        if known: out.append(u)
    for side,m in sorted(near+far):
        r=do(m)
        if side[1] and r is not None: out.append(r)
    base=[];rel=[]                                       # relations among the results, with their constants
    for n,v in enumerate(out):
        t=1<<n
        for bv,bt in base:
            if (v^bv)&~1<v&~1 and (v>>1).bit_length()>=(bv>>1).bit_length() and (v>>(bv.bit_length()-1))&1: v^=bv;t^=bt
        if v>1: base.append((v,t)); base.sort(key=lambda z:-z[0])
        else: rel.append((t,v))
    return rel
def word(cs,n,rng):
    w=[]
    for _ in range(n):
        r=rng.random();i,j=rng.sample(cs,2); w.append(('H',i) if r<.35 else ('K',i,j) if r<.88 else ('B',i,j))
    return w
def test(N,**kw):
    rng=random.Random(5);bad=0
    for _ in range(N):
        near=[((rng.random(),1),m) for m in word([4,5,6,7,10,11],rng.randint(2,14),rng)]
        far=[((rng.random(),0),m) for m in word([0,1,2,3,8,9],rng.randint(1,8),rng)]
        bad+=go(near,far,**kw)!=go(near,[],**kw)
    return bad
say('Z with birth, 4 links, near words to 14, far words to 8, mixed in time, 20000 samples: far act shows in',test(20000),0)
a,b=test(3000,known=True),test(3000,spare=True)
say(f'   controls that must show: known digit {a}, spared bit {b} of 3000',a>0 and b>0,True)
print('all as expected' if ok else 'DEVIATION')
