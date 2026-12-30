# few hidden causes: tables Q fixed (ideal values), weights and changes by a linear program
import numpy as np
from itertools import product,combinations
from scipy.optimize import linprog
r=2**-.5; o=list(product((1,-1),repeat=3)); ST=list(product((0,1),repeat=2)); d={1:0,-1:1}
W=np.load("sol_free.npy"); W=W[np.argsort(-W[:,0])][:14]
vals=np.array([0,.5-r/2,1-r,.5,r,.5+r/2,1,1.5-r-.5+r/2-0.5+.0, r-.5+r/2-.5+.5-.5+0]); vals=np.array([i*.25+j*r/2*.5 for i in range(-4,9) for j in range(-6,7)]); vals=vals[(vals>=0)&(vals<=1)]
def snap(q):
    z=vals[abs(q[:,None]-vals).argmin(1)]; return z
base=[]
for w in W:
    q0,q1=w[1:9],w[9:17]; base.append((q0/q0.sum(),q1/q1.sum()))
sn=[]
for q0,q1 in base:
    a,b=snap(q0),snap(q1); x=np.array([t[1] for t in o])
    if abs(a.sum()-1)<1e-9 and abs(b.sum()-1)<1e-9 and abs(a@x-b@x)<1e-9: sn.append((a,b))
print("snapped",len(sn),"of",len(base))
def block(Q):
    c=np.zeros(17); A=np.zeros((13,17))
    for i,(a,x,p) in enumerate(o): c[0]+=Q[0][i]*(a*x+a*p)+Q[1][i]*(a*x-a*p)
    f=np.zeros((4,17)); n1=np.zeros((4,17)); n2=np.zeros((4,17)); nn=np.zeros((4,17))
    for k,(s,t) in enumerate(ST):
        for (i,(a,x,p)),(j,(b,y,q)) in product(enumerate(o),repeat=2):
            m=Q[s][i]*Q[t][j]; g=1+8*d[x]+4*d[p]+2*d[y]+d[q]
            f[k,g]+=m*a*b*p*q; f[k,0]-=m*a*b*p*q; n1[k,0]+=m*x*y; n2[k,g]+=m*p*q; nn[k,g]+=m*x*y*p*q
    A[:4]=f; A[4:7]=n1[1:]-n1[0]; A[7:10]=n2[1:]-n2[0]; A[10:13]=nn[1:]-nn[0]
    return c,A
B=[block(q) for q in sn]
def solve(I):
    n=len(I); c=-np.concatenate([B[i][0] for i in I]); A=np.hstack([B[i][1] for i in I]); A=np.vstack([A,[1 if k%17==0 else 0 for k in range(17*n)]])
    U=[]
    for l in range(n):
        for g in range(1,17):
            for s in (1,-1): r_=np.zeros(17*n); r_[17*l+g]=s; r_[17*l]=-1; U.append(r_)
    return linprog(c,A_ub=np.array(U),b_ub=np.zeros(len(U)),A_eq=A,b_eq=np.r_[np.zeros(13),1],bounds=[(0,None) if k%17==0 else (None,None) for k in range(17*n)],method='highs')
z=solve(range(len(sn))); print("all",z.status,-z.fun if z.fun else None)
np.set_printoptions(precision=6,suppress=True,linewidth=170)
for n in (1,2,3,4):
    best=(0,)
    for I in combinations(range(len(sn)),n):
        z=solve(I)
        if z.status==0 and -z.fun>best[0]+1e-9: best=(-z.fun,I,z.x)
    print(n,"causes: S",best[0])
    if best[0]>2.72:
        rows=[]
        for l,i in enumerate(best[1]):
            v=best[2][17*l:17*l+17]; print("w",v[0],"Q0",sn[i][0],"Q1",sn[i][1],"\n   g",v[1:]/v[0]); rows.append(np.r_[v[0],sn[i][0],sn[i][1],v[1:]/v[0]])
        np.save("small.npy",np.array(rows)); break
