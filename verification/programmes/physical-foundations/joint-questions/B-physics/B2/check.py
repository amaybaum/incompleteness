"""Line B2: every number of the report. usage: check.py LAST_ROUND_FOLDER (used-up-by-measurement)"""
import sys,os,itertools,collections
from fractions import Fraction as F
from math import comb,log,ceil
R=sys.argv[1]; sys.path[:0]=[os.path.join(R,'Q'),os.path.join(R,'S','stage3')]
import ledger as Q, between as M
P=itertools.product; ok=True
def say(t,got,want=None):
    global ok
    g=want is None or got==want; ok&=g; print(('   ' if g else 'XX ')+t,got)
# 1. LEDGER: one fact (Z of carrier 1, which stood open) copied onto N-1 carriers by the comparison ZZ. One carrier is out of reach.
def start(N,hs):
    L=Q.Ledger(N)
    for j in range(N): L.ask(tuple(1 if i==j else 0 for i in range(N)),0)        # letters: 1 = X, 2 = Z, 3 = Y; all stand at X
    for j in range(1,N): L.ask(tuple(2 if i in (0,j) else 0 for i in range(N)),hs[j-1])
    return L
def record(L,plan,hs): return tuple(L.ask(p,h)[0] for p,h in zip(plan,hs))
def laws(N,words,length,lost):
    n=bad=0
    for plan in P(words,repeat=length):
        a=collections.Counter(); b=collections.Counter()
        for hs in P((0,1),repeat=length):
            a[record(start(N,(0,)*(N-1)),plan,hs)]+=2
            for v in (0,1):
                L=start(N,(0,)*(N-1)); L.ask(tuple(2 if i==lost else 0 for i in range(N)),v); b[record(L,plan,hs)]+=1
        n+=1; bad+=a!=b
    return n,bad
for N,l in ((3,2),(4,1)):
    for lost in (0,N-1):
        W=[w for w in P(range(4),repeat=N) if any(w) and w[lost]==0]
        say(f'ledger, {N} copies, carrier {lost+1} out of reach: plans of {l} questions, and plans that tell it from a settled Z',laws(N,W,l,lost),(len(W)**l,0))
W=[w for w in P(range(4),repeat=3) if any(w)]; say('ledger, 3 copies, all in hand: single questions, and those that tell it from a settled Z',laws(3,W,1,0),(63,4))
# which questions of carrier 1 have a sure copy on carrier 2 and, separately, on carrier 3?
def sure(a,b,j): # answer to a on carrier 1 and to b on carrier j always agree or always differ
    s=set()
    for h in P((0,1),repeat=2):
        L=start(3,(0,0)); s.add(L.ask((a,0,0),h[0])[0]^L.ask(tuple(b if i==j else 0 for i in range(3)),h[1])[0])
    return len(s)==1
say('ledger, 3 copies: questions of carrier 1 with a sure copy on 2 and on 3 (2 = Z)',[a for a in (1,2,3) if any(sure(a,b,1) for b in (1,2,3)) and any(sure(a,b,2) for b in (1,2,3))],[2])
L2=Q.Ledger(2); 
def sure2(a,b):
    s=set()
    for h in P((0,1),repeat=2):
        L=Q.Ledger(2); L.ask((2,2),0); L.ask((1,1),0); s.add(L.ask((a,0),h[0])[0]^L.ask((0,b),h[1])[0])
    return len(s)==1
say('ledger, one fresh pair: questions of carrier 1 with a sure copy on the partner',[a for a in (1,2,3) if any(sure2(a,b) for b in (1,2,3))],[1,2,3])
# 2. how good must a copy be?  S <= 2 + 4e.  N weak traces, each right with chance c, majority of an odd number
def wrong(N,c): return sum(comb(N,k)*c**k*(1-c)**(N-k) for k in range((N-1)//2+1))
say('S=14/5: every copy anywhere misses in at least',(F(14,5)-2)/4,F(1,5)); say('S=2*sqrt2: at least (rounded)',round((8**.5-2)/4,4),0.2071)
for c in (F(3,4),F(3,5),F(11,20)):
    a=next(N for N in range(1,999,2) if 4*wrong(N,c)<=F(8284271247,10**10)-0); b=next(N for N in range(1,2001,2) if 4*wrong(N,c)<=F(1,100))
    print(f'    weak traces right in {float(c):.0%}: fewest (odd) that exclude 2*sqrt2: {a}; that bring S below 2.01: {b}')
# 3. LAW M: link made by the comparing contact from two settled carriers; every run counted; answers renamed by the public result
def mean(w,plan,f):
    t=F(0); todo=[(F(1),w,tuple(plan),())]
    while todo:
        p,v,pl,res=todo.pop()
        if not pl: t+=p*f(res); continue
        todo+=[(p*F(c,100),m,pl[1:],res+(r,)) for c,r,m in M.act(v,pl[0])]
    return t
Z,X,b0,b1=M.AX; w={1:('d',(5,0)),2:('d',(5,0))}
c={(a,b):mean(w,[('joint',1,2),('ask',1,a),('ask',2,b)],lambda r:r[0][0 if a==Z else 1]*r[1]*r[2]) for a in (Z,X) for b in (b0,b1)}
say('law M, pair made from two settled carriers by the joint contact: S',c[Z,b0]+c[Z,b1]+c[X,b0]-c[X,b1],F(14,5))
# 4. WORLD Z with one more contact: "birth" gives two carriers the same fresh unknown digit in all four bits and a live link
class Z_:
    def __init__(s,c): s.c=[list(x) for x in c]; s.l={}
    def H(s,i):
        s.c[i].reverse()
        if i in s.l: s.l[i][1]^=1
    def used(s,i,lane):
        if i in s.l:
            b,o=s.l.pop(i); _,ob=s.l.pop(b)
            if lane^o: s.c[b][1^ob]^=1
    def K(s,i,j):
        s.used(i,0); s.used(j,1); a,b=s.c[i][0],s.c[j][1]; s.c[i]=[a,b]; s.c[j]=[a,b]; return a
    def cut(s,i):
        if i in s.l: s.l.pop(s.l.pop(i)[0])
    def birth(s,i,j,u): s.cut(i); s.cut(j); s.c[i]=[u,u]; s.c[j]=[u,u]; s.l[i]=[j,0]; s.l[j]=[i,0]
def S_Z(maker=None):
    t=0; guess=0
    for x in (0,1):
        for y in (0,1):
            for order in (0,1):
                e=0
                for u in (0,1):
                    w=Z_([(0,0)]*6); w.birth(0,1,u)
                    if maker: maker(w)
                    A=lambda:(w.H(0) if x else None, w.K(0,2))[1]; B=lambda:(w.H(1) if y else None, w.K(1,3))[1]
                    if order: b=B(); a=A()
                    else: a=A(); b=B()
                    e+=(-1)**(a^b)
                t+=(-1 if x&y else 1)*F(e,4)
    return t
say('world Z with birth: S of a pair made by the contact',S_Z(),F(4)); say('   after somebody read one half by a contact with a blank',S_Z(lambda w:w.K(0,4)),F(2))
# near side: halves 2,3 of two born pairs (0,2),(1,3), and carrier 4; moves turn, contact, birth; far plans before, between
mv=[('H',i) for i in (2,3,4)]+[('K',i,j) for i in (2,3,4) for j in (2,3,4) if i!=j]+[('B',i,j) for i,j in ((2,3),(2,4),(3,4))]
plans=[[('H',0),('K',0,5),('K',1,6)],[('K',0,5),('H',1),('K',1,6)],[('H',0),('K',0,1)],[('H',0),('B',0,1)]]
def do(w,m,d):
    if m[0]=='H': w.H(m[1])
    elif m[0]=='K': return w.K(m[1],m[2])
    else: w.birth(m[1],m[2],next(d))
def lawZ(word,pos,plan,known=False):
    c=collections.Counter(); nb=sum(m[0]=='B' for m in word)
    for d in P((0,1),repeat=3+nb):
        w=Z_([(0,0)]*7); w.birth(0,2,d[0]); w.birth(1,3,d[1]); w.c[4]=[0,d[2]]; it=iter(d[3:]); out=[d[0]] if known else []
        for k in range(len(word)+1):
            if k==pos:
                for a in plan: do(w,a,iter((0,)))
            if k<len(word):
                r=do(w,word[k],it)
                if r is not None: out.append(r)
        c[tuple(out)]+=1
    return c
n=bad=badk=0
for L in (1,2,3):
    for word in P(mv,repeat=L):
        ref=lawZ(word,0,[])
        for p in plans if L<3 else plans[:2]:
            for pos in range(L): n+=1; bad+=lawZ(word,pos,p)!=ref
for word in P(mv,repeat=2):
    badk+=lawZ(word,0,plans[0],True)!=lawZ(word,0,[],True)
say('world Z with birth: near plans x far plans x times, and how many show the far act',(n,bad),(n,0))
say('   the same if the maker keeps the fresh digit: words of two that show it',badk>0,True)
# 5. least amounts for a given S
q=8**.5
for s,name in ((2.8,'14/5'),(q,'2*sqrt2'),(4,'4')): print(f'    S = {name}: runs reached at least {(s-2)/2:.1%}; or setting pairs dropped at least {1-2/s:.1%} if all setting pairs lose equally, on average (S-2)/4 = {(s-2)/4:.1%}; or the unlucky setting pair met in {(4-s)/8:.1%} instead of 25%; best guess anywhere {(6-s)/4:.1%}')
print('all as expected' if ok else 'DEVIATION')
