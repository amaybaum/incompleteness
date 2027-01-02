# halves start as A leaves them: (X+P)/sqrt2 = +1 (other questions/answers of A differ only by signs of the notes).
# k comparisons/questions first (all notes), then half h asked X or P against r acts, decisions allowed, on the other halves.
# local digits at h and any state elsewhere allow at most 2 (Clauser, Horne, Shimony, Holt; Fine).
import numpy as np,itertools as I,sys
n,K,R=map(int,sys.argv[1:4]); N=2**n
X=np.array([[1.,0],[0,-1]]);P=np.array([[0,1.],[1,0]])
def op(d):
    m=np.ones((1,1))
    for i in range(n): m=np.kron(m,d.get(i,np.eye(2)))
    return m
acts={}
for i in range(n):
    for q,Q in(('X',X),('P',P)): acts[q+str(i+1)]=({i},op({i:Q}))
for i,j in I.combinations(range(n),2):
    for a,A in(('X',X),('P',P)):
        for b,B in(('X',X),('P',P)): acts[a+b+str(i+1)+str(j+1)]=({i,j},op({i:A,j:B}))
w,u=np.linalg.eigh((X+P)/2**.5); v=u[:,1]; psi=np.ones(1)
for _ in range(n): psi=np.kron(psi,v)
D={(h,s):op({h:X+s*P}) for h in range(n) for s in(1,-1)}
def V(S,h,s,r):   # S: array (m,N) -> best value for each, plan
    base=abs(np.einsum('mi,ij,mj->m',S,D[h,s],S)); 
    if r==0: return base
    best=base
    for k,(t,A) in acts.items():
        if h in t or len(t)>1: continue
        Y=S @ A; val=V((S+Y)/2,h,s,r-1)+V((S-Y)/2,h,s,r-1); best=np.maximum(best,val)
    return best
lay=[((),(),psi)]
for k in range(1,K+1):
    new={}
    for pl,no,x in lay:
        for a,(t,A) in acts.items():
            for z in(1,-1):
                y=(x+z*(A @ x))/2; q=y @ y
                if q<1e-9: continue
                y=y/q**.5; c=y*np.sign(y[np.argmax(abs(y)>1e-7)]); key=tuple(np.round(c,6)+0.)
                if key not in new: new[key]=(pl+(a,),no+(z,),y)
    lay=list(new.values()); S=np.array([l[2] for l in lay])
    for r in range(1,R[k-1]+1 if isinstance(R,list) else R+1):
        res=[]
        for h in range(n):
            t=V(S,h,1,r)+V(S,h,-1,r); m=int(np.argmax(t)); res.append((round(float(t[m]),4),h+1,lay[m][0],lay[m][1]))
        print('halves',n,'first acts',k,'states',len(lay),'then 1 +',r,'acts, total',k+1+r,': largest value',max(res),flush=True)
