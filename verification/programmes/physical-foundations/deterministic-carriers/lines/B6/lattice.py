"""One explicit law on a grid of cells (reach 2 cells per tick, every cell the same rule, one course of events, not reversible).
Cell content: charges x,p,r in {0,+,-}, a shell digit, an equipment mark with a countdown. Symmetry C turns every charge.
Row i carries pair i. Column 1: A's half, column 5: B's half, columns 0 and 6,7: laboratory cells, 2..4: space between.
Rule: ask-A(s): x moves one cell left as A's mark, a runner r = x*(-1)^s starts to the right, one cell per tick.
      runner meeting a full half: p := r (before that p = x). Runner meeting an empty shell: swallowed.
      ask-B(0): x moves to the laboratory; ask-B(1): p moves there; the other charge is destroyed, a shell stays.
      compare: neutral digit := product of two charges.
Switches (True = protection present): shell, clear (other charge destroyed), nocatch (B has no cell of his own in the runner's way),
notesonly (compare acts on laboratory cells only)."""
import numpy as np, itertools
from fractions import Fraction as F
H=[(h1,h2,s1,s2) for h1 in(1,-1) for h2 in(1,-1) for s1 in(None,0,1) for s2 in(None,0,1)]
K=len(H); hv=np.array([[a,b] for a,b,_,_ in H]); 
W=8
def acts(sw):
    L=[("wait",)]+[("ask",i,y) for i in(0,1) for y in(0,1)]
    if not sw["compare_own"]: L+=[("own",i) for i in(0,1)]
    if not sw["compare_two"]: L+=[("two",)]
    if not sw["nocatch"]: L+=[("catch",i) for i in(0,1)]
    return L
def simulate(plan,sw,start=3):
    """A asks at tick 0; the runner reaches column 5 at tick 4; B's acts begin at tick `start`, one per tick."""
    x=np.zeros((K,2,W),int); p=x.copy(); r=x.copy(); sh=np.zeros((K,2,W),bool); z=[]
    for i in(0,1): x[:,i,1]=hv[:,i]; x[:,i,5]=hv[:,i]; p[:,i,5]=hv[:,i]
    ca=np.zeros((K,2),int)
    for t in range(0,start+len(plan)+7):
        if t==0:
            for i in(0,1):
                s=[q[2+i] for q in H]
                asked=np.array([v is not None for v in s]); sg=np.array([-1 if v==1 else 1 for v in s])
                r[:,i,1]=np.where(asked,x[:,i,1]*sg,0); x[:,i,0]=np.where(asked,x[:,i,1],0); x[:,i,1]=np.where(asked,0,x[:,i,1])
        else:
            r2=np.zeros_like(r)
            for c in range(1,W-1):
                v=r[:,:,c]; full=(x[:,:,c+1]!=0)|(p[:,:,c+1]!=0); hit=(v!=0)&full
                p[:,:,c+1]=np.where(hit,v,p[:,:,c+1])
                sw_=(v!=0)&~full&sh[:,:,c+1]
                r2[:,:,c+1]=np.where(hit|sw_,0,v)
            r=r2
        k=t-start
        if 0<=k<len(plan):
            a=plan[k]
            if a[0]=="ask":
                _,i,y=a; q=(x if y==0 else p)[:,i,5].copy()
                x[:,i,6+y]=np.where(q!=0,q,x[:,i,6+y])
                (x if y==0 else p)[:,i,5]=0
                if sw["clear"]: x[:,i,5]=0; p[:,i,5]=0
                if sw["shell"]: sh[:,i,5]=True
            elif a[0]=="own": z.append(x[:,a[1],5]*p[:,a[1],5])
            elif a[0]=="two": z.append(x[:,0,5]*x[:,1,5])
            elif a[0]=="catch": # B's own cell at column 4 keeps whatever runner is there now
                z.append(r[:,a[1],4].copy()); r[:,a[1],4]=0
    rec=np.concatenate([x[:,:,6:].reshape(K,-1),p[:,:,6:].reshape(K,-1)]+[q.reshape(K,1) for q in z],axis=1)
    return rec,x[:,:,0]
def dist(rec,w):
    """records' chances for each choice of A's questions; w = weight of (h1,h2)"""
    D={}
    for k,(h1,h2,s1,s2) in enumerate(H):
        d=D.setdefault((s1,s2),{}); key=tuple(rec[k]); d[key]=d.get(key,0)+w[(h1,h2)]
    return D
def advantage(rec,w):
    D=list(dist(rec,w).values()); best=0
    for d,e in itertools.combinations(D,2):
        best=max(best,sum(abs(d.get(k,0)-e.get(k,0)) for k in set(d)|set(e))/2)
    return best
FAIR={(a,b):F(1,4) for a in(1,-1) for b in(1,-1)}
def biased(e): return {(a,b):(1+a*e)*(1+b*e)/4 for a in(1,-1) for b in(1,-1)}
TIED={(a,b):F(1,2) if a==b else F(0) for a in(1,-1) for b in(1,-1)}
ALL=dict(shell=True,clear=True,nocatch=True,compare_own=True,compare_two=True)
def search(sw,w=FAIR,L=4,start=3):
    A=acts(sw); tot=sig=0; short=None; worst=0
    for l in range(1,L+1):
        for plan in itertools.product(A,repeat=l):
            rec,_=simulate(plan,sw,start); v=advantage(rec,w); tot+=1; sig+=v>0
            if v>0 and short is None: short=(l,plan,v)
            worst=max(worst,v)
    return tot,sig,short,worst
def bell(start):
    E=[[0,0],[0,0]]
    for y in(0,1):
        rec,a=simulate([("ask",0,y)],ALL,start)
        for s in(0,1):
            q=[k for k,g in enumerate(H) if g[2]==s and g[3] is None]
            E[s][y]=F(int(sum(a[k,0]*rec[k][y] for k in q)),len(q))
    return E
if __name__=="__main__":
    for st in(1,3,4,6): print("B asks at tick",st,bell(st))
    print("all protections",search(ALL,L=4))
    print("all, later start",search(ALL,L=3,start=5))
    for k in ALL: print("without",k,search({**ALL,k:False},L=3))
    print("biased source 1/10",search(ALL,biased(F(1,10)),L=2)); print("tied sources",search(ALL,TIED,L=3))
