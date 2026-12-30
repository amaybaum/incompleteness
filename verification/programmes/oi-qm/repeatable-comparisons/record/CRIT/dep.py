"""Own exact check. (1) Two DEPENDENT pairs, both notes true, nothing kicked: S of each pair, silence, single questions. (2) coin world of coin.py with separate questions added."""
from fractions import Fraction as F
import itertools
from collections import Counter
B=(0,1); sg=lambda b:1-2*b
def flags(): # exclusive wrong digits: d1=1 with 1/4, d2=1 with 1/4, never both
    return [(F(1,2),0,0),(F(1,4),1,0),(F(1,4),0,1)]
def halves(a,s,d):
    if d==0: return [(F(1),a,a^s)]
    return [(F(1,2),a^1,a^s),(F(1,2),a,a^s^1)]
T={}
for s,t in itertools.product(B,repeat=2):
    C=Counter()
    for (c,d,e),a,b in itertools.product(flags(),B,B):
        for (m,x,p),(n,y,q) in itertools.product(halves(a,s,d),halves(b,t,e)): C[(a,b,x,p,y,q)]+=c*m*n/4
    T[s,t]=C
E=lambda C,f:sum(c*f(*z) for z,c in C.items())
S1=sum(E(T[s,0],lambda a,b,x,p,y,q:sg(a)*(sg(x)+sg(s)*sg(p))) for s in B); S2=sum(E(T[0,t],lambda a,b,x,p,y,q:sg(b)*(sg(y)+sg(t)*sg(q))) for t in B)
print('dependent pairs: S =',S1,S2)
for nm,(i,j) in {'XX,PP':((2,4),(3,5)),'XP,PX':((2,5),(3,4))}.items():
    D=[]
    for st in T:
        N=Counter()
        for z,c in T[st].items(): N[z[i[0]]^z[i[1]],z[j[0]]^z[j[1]]]+=c
        D.append(sorted(N.items()))
    print(' both true notes',nm,'same chances for all questions:',all(d==D[0] for d in D),[str(c) for _,c in D[0]])
print(' single x1,p1,x2,p2 even:',all(E(T[st],lambda *z:sg(z[i]))==0 for st in T for i in(2,3,4,5)))
# (2) coin worlds
def run(plan,s,t,l1,l2,h,ks,ver):
    d=[[l1,l1^s],[l2,l2^t]]; mark=0; out=[]
    for n,act in enumerate(plan):
        if len(act)==2 and act.isupper():
            k=0 if act=='XX' else 1; out.append(d[0][k]^d[1][k])
            if ver=='coin.py':
                if not mark: d[1][1-k]^=h; mark=1
            else:
                d[0][1-k]^=ks[n]; d[1][1-k]^=ks[n]
                if not mark: d[1][1-k]^=h; mark=1
        else:
            k='xp'.index(act[0]); i=int(act[1])-1; out.append(d[i][k])
            if ver!='coin.py': d[i][1-k]^=ks[n]; mark=0
    return tuple(out)
def table(plan,s,t,ver):
    n=len(plan); C=Counter(); 
    for z in itertools.product(B,repeat=3+n): C[run(plan,s,t,z[0],z[1],z[2],z[3:],ver)]+=1
    return C
Q=['XX','PP','x1','x2','p1','p2']
for ver in('coin.py','repaired'):
    bad=[];tot=0;rep=[]
    for n in(1,2,3,4):
        for plan in itertools.product(Q,repeat=n):
            tot+=1; L=[table(plan,s,t,ver) for s in B for t in B]
            if any(c!=L[0] for c in L): bad.append(plan)
            if n==3 and plan[0]==plan[2] and plan[0].isupper() and plan[1].isupper() and any(o[0]!=o[2] for c in L for o in c): rep.append(plan)
    print(ver,'plans',tot,'signalling',len(bad),bad[:4],'not repeating',rep)
# attack 1 on coin.py: separate p1,p2 first, then XX: both true?
ok=all(run(('p1','p2','XX'),s,t,l,m,h,(0,0,0),'coin.py')==(l^s,m^t,l^m) for s,t,l,m,h in itertools.product(B,repeat=5)); print('coin.py: p1,p2 asked first, then XX: both truths in every start:',ok)
