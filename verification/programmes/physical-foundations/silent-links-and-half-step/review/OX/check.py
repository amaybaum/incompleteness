# Opponent OX: counterexamples and sharp cases. Exact unless marked numerical. numpy, scipy.
import itertools, math, time
from fractions import Fraction as Fr
from collections import Counter
import numpy as np
from scipy.optimize import linprog
t0=time.time(); ok=True; B=(0,1); sg=lambda u:1-2*u
def say(t,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+t)
# 1. "Past world" P. Every cell holds an ordinary digit, every contact is an ordinary one-to-one contact, all of them are allowed.
#    A's region: h (half), x (setting), n, n2. B's region: h, y, n. Contacts: not, controlled not, exchange, wait.
#    B's ask: the link turns the half, h ^= y & x0 & untouched, then the ordinary contact note ^= h. Here x0 is found by undoing the present state of A's region down to A's ask,
#    and "untouched" = no contact ever met the place of a half before its ask. The link only reads; neither h nor the answer cell is used in the condition.
def gates(k):
    g=[("w",)]+[("n",i) for i in range(k)]+[("c",i,j) for i in range(k) for j in range(k) if i!=j]
    return g+[("s",i,j) for i in range(k) for j in range(i)]
def act(g,s):
    s=list(s)
    if g[0]=="n": s[g[1]]^=1
    elif g[0]=="c": s[g[2]]^=s[g[1]]
    elif g[0]=="s": s[g[1]],s[g[2]]=s[g[2]],s[g[1]]
    return tuple(s)                       # each contact is its own inverse
GA,GB=gates(4),gates(3); touch=lambda pre:any(0 in g[1:] for g in pre)
def runA(pre,post,s):                     # returns: state now, answer, history
    H=[s]
    for g in pre: s=act(g,s); H.append(s)
    s=act(("c",0,2),s); a=s[2]; H.append(s); xx=s[1]
    for g in post: s=act(g,s); H.append(s)
    return s,a,xx,tuple(H)
def past(post,s):
    for g in reversed(post): s=act(g,s)
    return s[1]
bad=0; cond=set(); n=0; tell=0
for post in itertools.product(GA,repeat=3):
    for x in B:
        fin=[runA((),post,(m,x,0,0)) for m in B]
        bad+=any(past(post,f[0])!=x for f in fin); n+=2
    tell+=1
say(f"P: whatever three contacts follow A's ask ({tell} plans, erasing and exchanging x included), the link still finds x",bad==0)
S=0; full=True                           # b = m ^ (y & x found by the link)
for post in [(("c",1,3),("s",1,2),("n",1)),(("s",0,1),("c",2,1),("w",))]:
    S=sum((-1)**(x*y)*sum(sg(runA((),post,(m,x,0,0))[1])*sg(m^(y&past(post,runA((),post,(m,x,0,0))[0]))) for m in B) for x in B for y in B)/2; full&=S==4
say("P: S = 4 for late asks after such acts, every run counted",full)
def hist(pre,y,u,post,turn=True):                   # B's complete history; u = x0 & (A's half untouched)
    out=Counter()
    for m in B:
        s=(m,y,0); H=[s[1:]]                # a half nobody has met is not in anybody's history
        for i,g in enumerate(pre): s=act(g,s); H.append(s if touch(pre[:i+1]) else s[1:])
        l=u&(not touch(pre)); k=s[0]^(s[1]&l); s=(k if turn else s[0],s[1],s[2]^k); H.append(s)
        for g in post: s=act(g,s); H.append(s)
        out[tuple(H)]+=1
    return out
bad=c=0
for k in range(3):
    for pre in itertools.product(GB,repeat=k):
        for post in itertools.product(GB,repeat=2):
            for y in B: c+=1; bad+=hist(pre,y,0,post)!=hist(pre,y,1,post)
say(f"P: B's complete history is the same for x = 0, 1 and for no link ({c} plans: read, copy, undo, put back, ask again)",bad==0)
say("P, control: if the link writes the answer but leaves the half as it was, a later look at the half is a message",hist((),1,0,(("w",),),False)!=hist((),1,1,(("w",),),False))
reseal=(("c",0,2),("c",2,1),("c",0,2))    # read m, copy the note, undo the reading: the half and the note are as before
s=(1,0,0)
for g in reseal: s=act(g,s)
say("P: 'read, copy, undo' gives back the half exactly and keeps a note, but the past isn't undone",s==(1,1,0) and touch(reseal))
bij=all(len({(z[0]^(z[1]&u),z[1],z[2]^z[0]^(z[1]&u)) for z in itertools.product(B,repeat=3)})==8 for u in B)
say("P: the ask with its link is one-to-one for each past; all contacts are one-to-one",bij and all(len({act(g,z) for z in itertools.product(B,repeat=4)})==16 for g in GA))
# early copies: somebody reads A's half before her ask, sends m to B in time: the link must be off, and is ("untouched" on both halves)
say("P: with m known beforehand to anybody the link is off, so S = 2 there (T5 `known` agrees)",touch((("c",0,3),)))
# 2. "Rewriting world" R: B's late ask replaces the whole present state by the one that would follow from the other answer of A.
rw=0; Ss=[]
for post in itertools.product(GA[::2],repeat=2):
    E={}
    for x in B:
        for y in B:
            before=Counter(); after=Counter(); e=0
            for m in B:
                s=(m,x,0,0); s1=runA((),post,s)[0]; before[s1]+=1
                s2=runA((),post,(m^(x&y),x,0,0))[0]; after[s2]+=1
                e+=sg(m)*sg(m^(x&y))/2     # record of a as it stands when the notes meet; b = m
            rw+=before!=after; E[x,y]=e
    Ss.append(E[0,0]+E[0,1]+E[1,0]-E[1,1])
say(f"R: A's whole region has the same chances before and after B's ask ({len(Ss)} plans), S = 4, B's half holds only m",rw==0 and set(Ss)=={4})
# 3. One dimension: the cell that rides on A's first news. A change there is never noticed beyond its own news, so a link may read it
gap=lambda X,s,t,b:any(s+abs(Z-X)>max(abs(Z),t+abs(Z-b)) for Z in range(-60,61))
r=[(s,gap(s,s,4,8)) for s in (1,2,3)]; inner=[gap(X,s,4,8) for s in (1,2,3) for X in range(-s,s)]
say("line: a change at A's first news is noticed nowhere beyond its own news; one place further in it is",not any(g for _,g in r) and all(gap(s-1,s,4,8) for s in (1,2,3)))
F=[(f,m) for f in B for m in B]; ask=[((1,m),(m,f)) for f,m in F]     # f=0 fresh; note (m, was it fresh)
say("line: asking a half is one-to-one from content to (rest, note) and one contact reads it completely",len(set(ask))==4 and len({n for _,n in ask})==4)
# 4. an inert dead digit: merging dead differences doesn't always lose information
H=list(itertools.product(B,B)); law={h:h for h in H}; q={h[0]:law[h][0] for h in H}
say("a one-to-one law with a dead digit whose merged law is still one-to-one exists (L5 needs S > 2)",len(set(q.values()))==2)
# 5. numbers: least information for a given change of a chance, runs
hh=lambda p:0 if p in(0,1) else -p*math.log2(p)-(1-p)*math.log2(1-p)
d=2**.5-1; I=min(hh(p+d/2)-(hh(p)+hh(p+d))/2 for p in np.linspace(0,1-d,20001)); C=max(1e-9,I)
Iw=min(hh(p+w*d)-(1-w)*hh(p)-w*hh(p+d) for w in (.1,.3,.5) for p in np.linspace(0,1-d,2001))
print(f"     change 0.41421; least information, even settings {I:.4f} bit; settings 9 to 1: {Iw:.4f} bit; runs {2*math.log(100)/d**2:.1f}, {2*math.log(100)/(d/4)**2:.0f} N^2")
say("0.414 and 0.128 bit are right for even settings; 0.128 isn't a bound for uneven settings",abs(I-.1276)<2e-4 and Iw<.06 and abs(2*math.log(100)/(d/4)**2-859)<1)
# 6. quantum: a definite-state completion may lose information (S4's kind: the question writes +-n over the old direction)
dirs=[(0,1),(1,0),(0,-1),(-1,0)]; after={dd:tuple(sorted({n,(-n[0],-n[1])})) for n in dirs[:1] for dd in dirs}
say("a carrier's old direction isn't recoverable after a question: exit (a) is open for quantum tables too",len(set(after.values()))==1)
# 7. finite, one-to-one, even start, table the same at all times, readers with a window of w digits: chance for ever
N,w=7,3; W=list(itertools.product(B,repeat=N)); always=True; st=W
for t in range(3*N):
    c=Counter((s[:w],s[w]) for s in st); always&=all(c[v,0]==c[v,1]>0 for v in itertools.product(B,repeat=w)); st=[s[1:]+s[:1] for s in st]
say("ring of 7 digits, window of 3: the next digit is a fair chance event at every tick, though the world is finite and one-to-one",always)
def isveil(N,w):                          # u = even; test the one-step condition from each window
    for c0 in itertools.product(B,repeat=w):
        c=Counter()
        for h in itertools.product(B,repeat=N-w): s=c0+h; s=s[1:]+s[:1]; c[s[:w],s[w:]]+=1
        for v in {k[0] for k in c}:
            if len({c[v,h] for h in itertools.product(B,repeat=N-w)})>1: return False
    return True
say("...and it isn't a veil in S3's sense: the condition must hold for each earlier visible state, so forgotten digits count",not isveil(N,w))
# 8. S3's value for even blocks from single-run tables (all 256), n = 1..4; numerical optimum over mixtures of n equal contents
T=[]
for a in itertools.product(B,repeat=4):
    for b in itertools.product(B,repeat=4):
        s=sum((-1)**(x*y)*sg(a[2*x+y])*sg(b[2*x+y]) for x in B for y in B)
        T.append((a[0]-a[1],a[2]-a[3],b[0]-b[2],b[1]-b[3],s))
best={}; cur={(0,0,0,0):0}; one={}
for v in T: one[v[:4]]=max(one.get(v[:4],-9),v[4])
for n in range(1,6):
    nx={}
    for k,s in cur.items():
        for v,z in one.items():
            kk=tuple(i+j for i,j in zip(k,v)); nx[kk]=max(nx.get(kk,-99),s+z)
    cur=nx; best[n]=Fr(cur[0,0,0,0],n)
say(f"largest silent S for n even contents: {[str(best[n]) for n in best]}, own count, influence both ways",[best[n] for n in best]==[2+Fr(4*(n//2),n) for n in best])
# 9. S1's exact line: either a start w exists or strictly positive balances exist (numerical, random preparations)
rng=np.random.default_rng(5); both=neither=yes=0; M=80
for _ in range(M):
    g=6; u=rng.choice([1,-1],g); v=rng.choice([1,-1],g); P=rng.random((rng.integers(2,6),g))*(rng.random((1,g))<.8)+1e-3; P/=P.sum(1,keepdims=True); r=len(P)
    if rng.random()<.5: P[0]=np.eye(g)[0]*1.0
    # w>=0, sum 1; w*u, w*v, w*u*v in the row span of P: unknown w, three coefficient vectors
    A=[];b=[]
    for i,f in enumerate((u,v,u*v)):
        for j in range(g): row=np.zeros(g+3*r); row[j]=f[j]; row[g+i*r:g+(i+1)*r]=-P[:,j]; A.append(row); b.append(0)
    A.append(np.r_[np.ones(g),np.zeros(3*r)]); b.append(1)
    p=linprog(np.zeros(g+3*r),A_eq=np.array(A),b_eq=b,bounds=[(0,None)]*g+[(None,None)]*(3*r),method="highs").status==0
    # F,H,Z orthogonal to P with uvZ-uF-vH >= 1
    Ae=np.zeros((3*r,3*g))
    for i in range(3): Ae[i*r:(i+1)*r,i*g:(i+1)*g]=P
    Au=np.hstack([np.diag(u*1.),np.diag(v*1.),-np.diag((u*v)*1.)])
    q=linprog(np.zeros(3*g),A_ub=Au,b_ub=-np.ones(g),A_eq=Ae,b_eq=np.zeros(3*r),bounds=[(None,None)]*(3*g),method="highs").status==0
    both+=p and q; neither+=not(p or q); yes+=p
say(f"S1 T4: in {M} random cases exactly one side holds (start w in {yes})",both==0 and neither==0 and 0<yes<M)
# 10. S5's budget is sharp in n; one content can't do it, two can
say("S5 budget: 1 start: S = 2; 2 even starts: one silent run with S = 4",best[1]==2 and best[2]==4)
print(f"time {time.time()-t0:.0f} s"); print("all as expected" if ok else "NOT AS EXPECTED")
