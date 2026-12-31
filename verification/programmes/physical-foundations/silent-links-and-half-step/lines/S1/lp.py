# min signal of B's two notes, over ALL note tables, for given marks. half atoms: (x,a,d1,d2): A's question, answer, B's digits
import numpy as np, itertools, sys
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
B=(0,1); sg=lambda b:1-2*b
def pair(S):  # weights rho[x,a,X,P]; both digits right with 1-r, exactly one wrong with r: S=4-4r
    r=(4-S)/4; rho=np.zeros((2,2,2,2))
    for x,a,X,P in itertools.product(B,B,B,B):
        # target X=a, P=a^x
        w=(X^a)+(P^a^x)
        rho[x,a,X,P]=.5*{0:1-r,1:r/2,2:0}[w]
    return rho
def bell(rho): return sum(rho[x,a,X,P]*sg(a)*(sg(X)+sg(x)*sg(P)) for x,a,X,P in itertools.product(B,repeat=4))
def run(r1,r2,mark1,mark2):
    """mark: function of the atom (x,a,X,P) seen by the comparison (digits are always seen)"""
    at=list(itertools.product(B,repeat=4))
    k1=[(t[2],t[3],mark1(*t)) for t in at]; k2=[(t[2],t[3],mark2(*t)) for t in at]
    K1=sorted(set(k1)); K2=sorted(set(k2)); nv=len(K1)*len(K2)*4+1  # chances of notes (n1,n2), eta last
    ix=lambda i,j,n1,n2:(K1.index(k1[i])*len(K2)+K2.index(k2[j]))*4+2*n1+n2
    rows=[];rhs=[]
    A=lil_matrix((len(K1)*len(K2)+2*16,nv)); b=[]
    for c in range(len(K1)*len(K2)):
        A[c,4*c:4*c+4]=1; b.append(1)
    R=len(b)
    C=lil_matrix((4,nv))
    for (x1,a1,x2,a2) in at:
        for n in (0,1):
            t=0
            for i,u in enumerate(at):
                if u[:2]!=(x1,a1): continue
                for j,v in enumerate(at):
                    if v[:2]!=(x2,a2): continue
                    w=r1[u]*r2[v]
                    if w==0: continue
                    t+=w*sg(u[2+n])*sg(v[2+n])
                    for n1 in B:
                        for n2 in B:
                            A[R,ix(i,j,n1,n2)]+=w*sg((n1,n2)[n])
                            if n==0: C[2*x1+x2,ix(i,j,n1,n2)]+=w*sg(n1)*sg(n2)
            b.append(t); R+=1
    U=lil_matrix((12,nv)); q=0
    for s in range(4):
        for t in range(4):
            if s!=t: U[q]=C[s]-C[t]; U[q,nv-1]=-1; q+=1
    c=np.zeros(nv); c[-1]=1
    z=linprog(c,A_ub=U.tocsr(),b_ub=np.zeros(12),A_eq=A.tocsr(),b_eq=b,bounds=[(0,1)]*(nv-1)+[(0,None)],method="highs")
    return z.fun if z.status==0 else None
none=lambda x,a,X,P:0
full=lambda x,a,X,P:(x,a)
flag=lambda x,a,X,P:X^P^x
if __name__=="__main__":
    print("S1 S2 | digits/digits  digits/full  flag/flag  full/full | (S1-2)(S2-2)/2")
    for S1,S2 in [(2,3),(2.1,2.1),(2.4,2.4),(2.8284,2.8284),(2.1,3.5),(2.4,3.3),(3,3),(4,4),(4,2.2)]:
        r1,r2=pair(S1),pair(S2)
        v=[run(r1,r2,*m) for m in ((none,none),(none,full),(flag,flag),(full,full))]
        print(S1,S2,"|",*["infeas" if t is None else "%.4f"%t for t in v],"| %.4f"%((S1-2)*(S2-2)/2),"check S %.3f"%bell(r1))
