# claim 1 for N=1..10: pairs exchanged freely, so tables only count wrong halves (k0 among pairs asked 0, k1 among pairs asked 1); no parity argument used
import numpy as np
from math import comb
from scipy.optimize import linprog
for N in range(1,11):
    off=1; blocks=[]                      # variable 0: mean of n1*n2 (silent -> one number)
    for m in range(N+1):
        st=[(k0,k1) for k0 in range(N-m+1) for k1 in range(m+1)]
        blocks.append((m,st,off,off+len(st))); off+=2*len(st)
    c=np.zeros(off); Aeq=[];beq=[];Aub=[];bub=[]
    for m,st,ox,op in blocks:
        n0,n1=N-m,m; mean=np.array([(n0-2*a)+(n1-2*b) for a,b in st],float); wt=comb(N,m)/2**N
        c[ox:ox+len(st)]-=2*wt*mean/N; c[op:op+len(st)]-=2*wt*mean/N   # 2 * average over A's lists of (<U>+<V>)
        for o_ in (ox,op): r=np.zeros(off); r[o_:o_+len(st)]=1; Aeq.append(r); beq.append(1)
        pairs=[]
        if n0>1: pairs.append((1,[((n0-2*a)**2-n0)/(n0*(n0-1)) for a,b in st]))
        if n1>1: pairs.append((1,[((n1-2*b)**2-n1)/(n1*(n1-1)) for a,b in st]))
        if n0 and n1: pairs.append((-1,[(n0-2*a)*(n1-2*b)/(n0*n1) for a,b in st]))
        for sgn,e in pairs:     # notes times A's product: means cX, sgn*cV, and k: all four chances of (n1 b, n2 b) >= 0
            for s in (1,-1):
                for t in (1,-1):
                    r=np.zeros(off); r[ox:ox+len(st)]-=s*np.array(e); r[op:op+len(st)]-=t*sgn*np.array(e); r[0]-=s*t; Aub.append(r); bub.append(1)
    z=linprog(c,A_ub=np.array(Aub) if Aub else None,b_ub=bub if bub else None,A_eq=np.array(Aeq),b_eq=beq,bounds=[(-1,1)]+[(0,None)]*(off-1),method='highs')
    print(N,"mean S",round(-z.fun,6),"claimed min",min((N*N+N-2+2*m*m)/(N*m) for m in range(1,3*N+3) if (m-N)%2))
t=np.linspace(0,1,2000001); f=2/(1+t*t)+2*t/(1+t); print("max of f",f.max(),"at t",t[f.argmax()],"g",(1+t[f.argmax()]**2)/(1+t[f.argmax()])**2)
