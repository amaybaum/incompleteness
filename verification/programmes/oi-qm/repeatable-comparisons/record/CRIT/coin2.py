"""Repaired coin world: each question about digits adds ONE fresh digit k to the digits it did not ask for (both halves); the first comparison of an unmarked couple adds a further fresh h to one of them.
Separate questions clear the mark. S=4 pairs. All plans up to 4 of XX,PP,x1,x2,p1,p2."""
import itertools,numpy as np
Q=['XX','PP','x1','x2','p1','p2']
def table(plan,s,t):
    n=len(plan); m=2+2*n; z=np.arange(2**m); b=lambda i:(z>>i)&1
    d=[[b(0),b(0)^s],[b(1),b(1)^t]]; mark=False; o=np.zeros_like(z); bad=0; first={}; T={'XX':b(0)^b(1),'PP':b(0)^s^b(1)^t}
    both=np.ones_like(z); kinds=set()
    for i,a in enumerate(plan):
        k,h=b(2+2*i),b(3+2*i)
        if a in T:
            w=0 if a=='XX' else 1; v=d[0][w]^d[1][w]; d[0][1-w]=d[0][1-w]^k; d[1][1-w]=d[1][1-w]^k
            if not mark: d[1][1-w]=d[1][1-w]^h; mark=True
            both&=(v==T[a]); kinds.add(a)
        else:
            w='xp'.index(a[0]); j=int(a[1])-1; v=d[j][w]; d[j][1-w]=d[j][1-w]^k; mark=False
        o=o*2+v
    rep=True
    if set(plan)<=set(T): 
        for i,j in itertools.combinations(range(n),2):
            if plan[i]==plan[j]: rep&=bool((((o>>(n-1-i))^(o>>(n-1-j)))&1==0).all())
    return np.bincount(o,minlength=2**n),rep,bool(both.all()) and len(kinds)==2
sig=[];nr=[];true=[];tot=0
for n in(1,2,3,4):
    for plan in itertools.product(Q,repeat=n):
        tot+=1; L=[table(plan,s,t) for s in(0,1) for t in(0,1)]
        if any((l[0]!=L[0][0]).any() for l in L): sig.append(plan)
        if not all(l[1] for l in L): nr.append(plan)
        if any(l[2] for l in L): true.append(plan)
print('repaired coin world, S=4: plans',tot,'signalling',len(sig),sig[:6],'| comparisons not repeating',len(nr),'| both notes always true',len(true))
