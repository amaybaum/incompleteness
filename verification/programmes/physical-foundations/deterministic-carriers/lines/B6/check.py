import sys, os, itertools
from fractions import Fraction as F
import numpy as np
here=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[here,os.path.join(here,"..","..","control")]
import census as C, lattice as L, qcompat as Q
# 1. all symmetric rules for one contact
s1,s2,S=C.run(); cnt=lambda m:{v:int((m&(S==v)).sum()) for v in range(5)}
allr=cnt(np.ones(C.N,bool)); print("all C-symmetric rules",C.N,allr)
print("  silent for one pair",int(s1.sum()),cnt(s1)); print("  silent when B knows a relative sign",int(s2.sum()),cnt(s2))
assert cnt(s1)=={0:729,1:168,2:64,3:0,4:32} and cnt(s2)[4]==0 and cnt(s2)[3]==0
good=np.nonzero(s1&(S>2))[0]
rules=[[C.OUT[C.D[k][i]] for k in range(6)] for i in good]
assert all(o[1]==0 and o[0]!=0 for r in rules for o in r)   # the question always takes the whole charge away
# 2. one-entry changes of the 32 good rules
def law(rule):  # full table (h,y,s)->(mark,h')
    T={(0,y,s):(0,0) for y in(0,1) for s in(0,1,2)}
    for y in(0,1):
        for s in(0,1,2):
            n,h=rule[y*3+s]; T[(1,y,s)]=(n,h); T[(-1,y,s)]=(-n,-h)
    return T
def runs(T,h,ys,ss):
    o=[]
    for y,s in zip(ys,ss): n,h=T[(h,y,s)]; o.append(n)
    return tuple(o)
def silent(T,m=3):
    for l in range(1,m+1):
        for ys in itertools.product((0,1),repeat=l):
            ref=sorted(runs(T,h,ys,(0,)*l) for h in(1,-1))
            for ss in itertools.product((0,1,2),repeat=l):
                if sorted(runs(T,h,ys,ss) for h in(1,-1))!=ref: return False
    return True
def value(T):
    E=[F(sum(T[(h,s,0)][0]*T[(h,y,s+1)][0] for h in(1,-1)),2) for s in(0,1) for y in(0,1)]
    return max(abs(sum(a*b for a,b in zip(g,E))) for g in itertools.product((1,-1),repeat=4) if np.prod(g)==-1)
sym=[0,0,0]; brk=[0,0,0]
for r in rules:
    T=law(r); assert silent(T) and value(T)==4
    for (y,s) in itertools.product((0,1),(0,1,2)):
        for o in C.OUT:
            if o!=T[(1,y,s)]:
                U=dict(T); U[(1,y,s)]=o; U[(-1,y,s)]=(-o[0],-o[1]); q=silent(U); sym[0]+=1; sym[1]+=q; sym[2]+=q and value(U)>2
            if o!=T[(-1,y,s)]:
                U=dict(T); U[(-1,y,s)]=o; q=silent(U); brk[0]+=1; brk[1]+=q; brk[2]+=q and value(U)>2
print("one-entry changes that respect C: all/silent/silent and above 2",sym); print("one-entry changes that break C:",brk)
# 3. the grid law
e={st:L.bell(st) for st in(1,3,4,6)}
print("grid law: S by B's tick",{st:float(Q.chsh(e[st])) for st in e})
assert [Q.chsh(e[st]) for st in(1,3,4,6)]==[2,2,4,4]
r=L.search(L.ALL,L=5); print("all protections, plans up to 5 acts on two pairs (all/signalling)",r[:2]); assert r[1]==0
r=L.search(L.ALL,L=4,start=5); assert r[1]==0
for k in L.ALL:
    r=L.search({**L.ALL,k:False},L=3); print("  without",k,"signalling",r[1],"of",r[0],"shortest",r[2][1],"advantage",r[2][2]); assert r[3]==1
r=L.search(L.ALL,L.biased(F(1,10)),L=2); print("  source with bias 1/10: advantage",r[3]); assert r[3]==F(1,10)
r=L.search(L.ALL,L.TIED,L=2); print("  two sources with tied signs:",r[2]); assert r[3]==1
# 4. every hidden digit readable, but replaced by a fresh one: supply of M digits
def look_world(M,plan,s,u):
    h=u[0]; k=0; o=[]
    for a in plan:
        if a=="look":
            o.append(h)
            if k<M: k+=1; h*=u[k]
        elif h!=0: o.append(h*(-1)**(s*a)); h=0
        else: o.append(0)
    return tuple(o)
for M in range(4):
    short=None
    for l in range(1,M+4):
        for plan in itertools.product(("look",0,1),repeat=l):
            d=[sorted(look_world(M,plan,s,u) for u in itertools.product((1,-1),repeat=M+1)) for s in(0,1)]
            if d[0]!=d[1]: short=(l,plan); break
        if short: break
    print("supply",M,"shortest signalling plan",short); assert short[0]==M+2
# 5. quantum test
E=e[6]; assert Q.exact_reject(E) and not Q.correlators(E)[0]
v,_=Q.npa(Q.table(E)); print("grid law, linked pair: largest passing share",round(v,4)); assert v<.71
for w in (F(1,100),F(1,4)):
    mix=[[1,1],[1,1-2*w]]; assert Q.exact_reject(mix) and Q.chsh(mix)==2+2*w
print("mixture of 1/4 linked and 3/4 unlinked pairs = the negative control; rejected:",Q.exact_reject([[1,1],[1,F(1,2)]]))
print("all as expected")
