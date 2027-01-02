import itertools,sys
import numpy as np
from fractions import Fraction as Fr
from collections import Counter,defaultdict
I2=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]])
k=np.kron
OB=[k(X,I2),k(I2,X),k(X,X),k(I2,Z),k(Z,I2),k(Z,Z),k(X,Z),k(Z,X),k(Y,Y)]
L=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)];P=[1,1,1,1,1,-1]
for l,p in zip(L,P):assert np.allclose(OB[l[0]]@OB[l[1]]@OB[l[2]],p*np.eye(4))
def quantum(seq,res,rho):
    for q,r in zip(seq,res):
        E=(np.eye(4)+r*OB[q])/2;rho=E@rho@E
    return np.trace(rho).real
# complete state: (line, signs of its three)
def states():return [(n,s) for n in range(6) for s in itertools.product((1,-1),repeat=3) if s[0]*s[1]*s[2]==P[n]]
S=states()
def rho(w):
    n,s=w;l=L[n];return (np.eye(4)+s[0]*OB[l[0]]+s[1]*OB[l[1]]+s[2]*OB[l[2]])/4
def step(w,seed,q):
    """seed in 0/1. returns new state, result, waste=(old line place 0..2, old sign)"""
    n,s=w
    if q in L[n]:return w,s[L[n].index(q)],('same',seed)          # nothing used
    i,j=q//3,q%3
    if n<3:a=3*n+j;new=3+j;place=(n-i)%3    # old row n, new column j: keep a
    else:a=3*i+(n-3);new=i;place=(n-3-j)%3
    d=dict(zip(L[n],s));r=1-2*seed
    b=[x for x in L[n] if x!=a][0]          # the sign that is lost
    c=[x for x in L[new] if x not in(a,q)][0]
    v={a:d[a],q:r,c:P[new]*r*d[a]}
    return (new,tuple(v[x] for x in L[new])),r,(place,d[b])
def run(w,seq,seeds,shared=False):
    W=[];R=[]
    for t,q in enumerate(seq):
        w,r,z=step(w,seeds[0] if shared else seeds[t],q);W.append(z);R.append(r)
    return w,tuple(R),tuple(W)
# 1 chances against 4x4 matrices, all question lists of length 3, all 24 starts; plus length 4 for one start
def test(K,starts,shared=False):
    bad=n=0
    for w in starts:
        R0=rho(w)
        for seq in itertools.product(range(9),repeat=K):
            C=Counter(run(w,seq,sd,shared)[1] for sd in itertools.product((0,1),repeat=K));T=sum(C.values());n+=1
            # results never produced: total must be 1
            ok=abs(sum(quantum(seq,r,R0) for r in C)-1)<1e-9 and all(abs(quantum(seq,r,R0)-c/T)<1e-9 for r,c in C.items())
            bad+=not ok
    return n,bad
print('1 right chances K=2 all 24 starts (lists, wrong):',test(2,S),' K=3, 3 starts:',test(3,[S[0],S[9],S[21]]))
print('  control one seed for all questions, K=3, 1 start:',test(3,S[:1],True),flush=True)
# 2 one-to-one: per question, on all 24 x 2; without the place digit; counting room
for q in(0,8):
    full=Counter((step(w,sd,q)) for w in S for sd in(0,1));no=Counter((a,b,(c if c[0]=='same' else c[1])) for w in S for sd in(0,1) for a,b,c in [step(w,sd,q)])
    print('2 question',q,'collisions with waste',sum(v-1 for v in full.values()),'without old line',sum(v-1 for v in no.values()))
# 3 reachable hidden states, start in one state, any questions, seeds uniform; own bookkeeping in place
for K in range(1,6):
    H=Counter()
    A={(S[0],sd,()) for sd in itertools.product((0,1),repeat=K)}
    for t in range(K):
        B=set()
        for w,sd,z in A:
            for q in range(9):
                w2,r,y=step(w,sd[0],q);B.add((w2,sd[1:],z+(y,)))
        A=B
    N=[2**K,0]                          # least numbers per line: one row, one column by symmetry
    row=[2**K,0,0];col=[0,0,0]
    for t in range(K):row,col=[max(0,row[i]+sum(col)-min(col)) for i in range(3)],[col[j]+sum(row)-min(row) for j in range(3)]
    print('3 K',K,'reachable',len(A),'least number (class)',sum(row)+sum(col),'6^K',6**K,flush=True)
# 4 rank: 24 states x all tests of two questions
M=np.array([[quantum(seq,res,rho(w)) for seq in itertools.product(range(9),repeat=2) for res in itertools.product((1,-1),repeat=2)] for w in S])
print('4 rank',np.linalg.matrix_rank(M,tol=1e-9),'control one line only',np.linalg.matrix_rank(M[:4],tol=1e-9))
# 5 reuse of a used digit. start S[0]=XI,IX,XX known. ask 4 (ZI): fresh; then use its result as the seed for the next fresh question
def guess(plan):
    """chance to name the result of the last question from what is known"""
    D=defaultdict(Counter)
    for w in S[:4]:
        for s1 in(0,1):
            for s2 in(0,1):
                kn,res=plan(w,s1,s2);D[kn][res]+=1
    return Fr(sum(max(c.values()) for c in D.values()),sum(sum(c.values()) for c in D.values()))
def A(keep,ask,new):
    def f(w,s1,s2):
        w1,r,z=step(w,s1,4);kn=[]
        if keep:kn.append(r)
        if ask:kn.append(step(w1,0,4)[1])                   # ask 4 again: certain, uses nothing
        w2,r2,_=step(w1,s2 if new else (1-r)//2,0 if False else 0)
        return tuple(kn),r2
    return f
for nm,a in(('note kept',(1,0,0)),('note gone, world asked again',(0,1,0)),('note gone, world not asked',(0,0,0)),('control: new digit, note kept',(1,1,1))):print('5 used digit again,',nm,':',guess(A(*a)))
# the old sign lying in the waste (start sign, unknown to those who never saw it)
def Bp(know):
    def f(w,s1,s2):
        old=w[1][0];w1,r,z=step(w,s1,4);assert z[1] in w[1]
        # waste digit = lost old sign; use it for question 0 (XI) again
        w2,r2,_=step(w1,(1-z[1])//2,0);return ((old,w[1][1],r) if know else (r,)),r2
    return f
print('5 waste digit again, old note kept:',guess(Bp(1)),' old note never made:',guess(Bp(0)))
# 6 undo
w=S[0];c=Counter()
for sd in(0,1):
    w1,r,z=step(w,sd,4)
    c['undone, then XI as before']+=(step(w,0,0)[1]==w[1][0])     # exact reverse gives back w and the digit
    c['quantum with a copy left: chance XI as before']+=0
R=rho(w);E=[(np.eye(4)+r*OB[4])/2 for r in(1,-1)];dep=sum(e@R@e for e in E)
print('6 undo with a copy left: here XI as before',c['undone, then XI as before'],'of 2; quantum chance',np.trace((np.eye(4)+w[1][0]*OB[0])/2@dep).real,'; without copy quantum',np.trace((np.eye(4)+w[1][0]*OB[0])/2@R).real)
