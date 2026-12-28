"""K2 on D18. Predictions first.
A six numbers per cell (one per direction), O=(1/3)J-1, then shift: v=(1/3)sum a obeys v''=S/3-v_b exactly (OI's unrounded law); sum a^2 kept.
B a true one-to-one map on shells (greedy plus swaps) exists with mean error a bit above the nearest-vector one; absolute error about 1, slowly growing.
C on pattern (a,a,b,b,b,b), 2a^2+4b^2=N often has only sign changes: a fully symmetric table can't follow O there."""
import numpy as np, time
from fractions import Fraction as F
def match(C):
    # greedy (cheapest pairs first by row regret-free order), then random 2-swaps
    k=len(C);free=np.ones(k,bool);p=np.zeros(k,int)
    for i in np.argsort(C.min(1)):
        j=np.argmin(np.where(free,C[i],1e9));p[i]=j;free[j]=False
    I=np.arange(k)
    for _ in range(3000):
        q=rng.permutation(k);a,b=q[:k//2],q[k//2:2*(k//2)];g=C[a,p[b]]+C[b,p[a]]<C[a,p[a]]+C[b,p[b]]-1e-6;a,b=a[g],b[g];p[a],p[b]=p[b].copy(),p[a].copy()
    return I,p
rng=np.random.default_rng(1);L=4;a=rng.integers(-9,10,(6,L,L,L)).astype(float);ax=[0,0,1,1,2,2];sg=[1,-1,1,-1,1,-1];op=[1,0,3,2,5,4]
vs=[];en=[]
for t in range(6):
    v=a.sum(0)/3;vs.append(v);en.append((a**2).sum());b=v-a;a=np.array([np.roll(b[op[i]],-sg[i],ax[i]) for i in range(6)])
S=lambda y:sum(np.roll(y,s,c) for c in range(3) for s in(1,-1))
print("A max error of v''=S/3-v_b",max(abs(vs[t+1]-(S(vs[t])/3-vs[t-1])).max() for t in range(1,5)),"energy drift",max(en)-min(en))
def shell(N,n=6):
    R=int(N**.5);P=np.zeros((1,0),int);r=np.array([N])
    for i in range(n):
        out=[];rr=[]
        for z in range(-R,R+1):
            m=r-z*z>=0
            if i==n-1:m=r-z*z==0
            out.append(np.concatenate([P[m],np.full((m.sum(),1),z)],1));rr.append(r[m]-z*z)
        P=np.concatenate(out);r=np.concatenate(rr)
    return P
for N in(1,2,3,5,7,9,20,40):
    P=shell(N).astype(np.float32);k=len(P)
    Q=P[rng.choice(k,min(k,150),replace=False)];W=Q.sum(1,keepdims=True)/3-Q;d=np.sqrt(np.maximum(2*N-2*(W@P.T).max(1),0))
    s="N %d points %d nearest: absolute %.2f relative %.2f"%(N,k,d.mean(),d.mean()/N**.5)
    if k<=2200:
        O=P.sum(1,keepdims=True)/3-P;C=2*N-2*(O@P.T);t0=time.process_time();i,j=match(C);e=np.sqrt(np.maximum(C[i,j],0));s+=" | one-to-one: rms %.2f relative %.2f max %.2f"%((e**2).mean()**.5,(e**2).mean()**.5/N**.5,e.max())
    print(s,flush=True)
