import sys;sys.path.insert(0,'../D12')
import numpy as np,copy
r=np.random.default_rng(1);eta=np.diag([1.,1,-1])
def cr(a,b):c=np.cross(a,b);return np.array([c[0],c[1],-c[2]])
def ell(p,t): # rotation by t about unit timelike p
    K=np.array([cr(p,e) for e in np.eye(3)]).T;return np.eye(3)+np.sin(t)*K+(1-np.cos(t))*K @ K
def pt():
    x=r.normal(size=2)*.8;return np.array([x[0],x[1],np.sqrt(1+x @ x)])
def mon(p,D):return np.array([p[0]**i*p[1]**j*p[2]**k for k in(0,1) for i in range(D+1) for j in range(D+1-i-k) if i+j+k<=D])
print("group check",abs(ell(pt(),.9).T @ eta @ ell(np.array([0,0,1.]),0)-eta).max()>0,max(abs(ell(p,.9).T @ eta @ ell(p,.9)-eta).max() for p in [pt() for _ in range(5)]))
def null(flat,D):
    A=[]
    while len(A)<400:
        p,q=pt(),pt();G=ell(p,1.) @ ell(q,.7)
        if flat:P=1.*p+.7*q
        else:
            if not -1<np.trace(G)<3:continue
            S=G @ eta;S=(S-S.T)/2;c=np.array([S[1,2],S[2,0],S[0,1]]);best=min(([a*c[0],b*c[1],g*c[2]] for a in(1,-1) for b in(1,-1) for g in(1,-1)),key=lambda v:np.linalg.norm(G @ np.array(v)-np.array(v)));P=np.array(best)
            if np.linalg.norm(G @ P-P)>1e-9*np.linalg.norm(P):continue
        n=-(P @ eta @ P)
        if n<=0:continue
        T=ell(P/np.sqrt(n),r.uniform(.3,2.5));p2,q2=T @ p,T @ q
        if not flat:assert abs(ell(p2,1.) @ ell(q2,.7)-G).max()<1e-6*abs(G).max()
        row=np.concatenate([mon(p2,D)-mon(p,D),mon(q2,D)-mon(q,D)]);A.append(row/np.linalg.norm(row))
    s=np.linalg.svd(np.array(A),compute_uv=False);return len(s),int((s<1e-8*s[0]).sum()),s[-7:]
print("T1 curved deg3",null(False,3));print("T1 curved deg1",null(False,1));print("control flat deg1",null(True,1))
from g import *
w=build();V=['A','B','o','r0','b1','b2','ra','u1','u2']
def sig(w):return sorted(tuple(sorted((min(F['v'][i],F['v'][(i+1)%3]),max(F['v'][i],F['v'][(i+1)%3]),str(dot(F['E'][i],F['E'][i]))) for i in range(3))) for F in w.F.values())
for t in range(5):tick(w,Q(1,4),V,[])
n=0;m=0;a=copy.deepcopy(w);tick(a,Q(1,4),V,[])
for f in list(w.F):
    for i in range(3):
        if w.F[f]['n'][i] and w.F[f]['n'][i][0]!=f:
            z=copy.deepcopy(w);flip(z,f,i)
            if not check(z)[0] or not check(z)[1] or sig(z)==sig(w):continue
            n+=1;tick(z,Q(1,4),V,[]);m+=sig(z)==sig(a)
print("T2 altered states",n,"merged after one tick",m)
