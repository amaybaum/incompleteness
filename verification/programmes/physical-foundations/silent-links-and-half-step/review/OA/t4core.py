import random,time
import numpy as np
from explore import *
t=time.time()
I2=np.eye(2); SG=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.array([[1,0],[0,-1]],complex)]
RD={d:(5*I2+sum(d[i]*SG[i] for i in range(3)))/10 for d in L}
RT={m:(np.eye(4)+sum(m[i][j]*np.kron(SG[i],SG[j]) for i in range(3) for j in range(3)))/4 for m in REL}
def big(op,sites,n):
    k=len(sites); rest=[i for i in range(n) if i not in sites]; o=list(sites)+rest; inv=list(np.argsort(o)); dim=2**n
    return np.kron(op,np.eye(2**(n-k))).reshape([2]*(2*n)).transpose(inv+[n+i for i in inv]).reshape(dim,dim)
def matrixtest(names):
    ix={a:i for i,a in enumerate(names)}; n=len(names)
    def f(r,op):
        br=[(1,big(RD[op[2]],[ix[op[1]]],n)),(-1,big(RD[neg(op[2])],[ix[op[1]]],n))] if op[0]=='s' else [(v,big(RT[m],[ix[op[1]],ix[op[2]]],n)) for v,m in enumerate(BASES[op[3]])]
        T=np.trace(r).real
        for o,P in br:
            q=P@r@P; p=np.trace(q).real/T
            if p>1e-12: yield o,p,q
    return f
def rho(w):
    names=[]; m=np.eye(1)
    for a,k in w.items():
        if a in names: continue
        if k[0]=='d': names.append(a); m=np.kron(m,RD[k[1]])
        else: names+=[a,k[2]]; m=np.kron(m,RT[k[1]])
    return names,m
# exchange, every pattern of two tests on different carriers, incl. those not in S4's list
def canon(w): return tuple(sorted(w.items()))
def ex(w,p,q):
    def seq(p,q,sw):
        a={}
        for o,x,y in lawtest(dict(w),p):
            for o2,x2,y2 in lawtest(y,q): k=((o2,o) if sw else (o,o2),canon(y2)); a[k]=a.get(k,0)+x*x2
        return a
    return seq(p,q,0)==seq(q,p,1)
