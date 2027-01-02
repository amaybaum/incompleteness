# explicit family tests: u=(a,0); condition: coefficients of a*abar*U_{s-1}(A) at N Z^d vanish, s=1..N
import sys, itertools, random
q,d,N,b,secs=map(int,sys.argv[1:6]); from st import forms, step, shifts
import numpy as np, time
F=forms(q,d,N,b,N); m=b**d; T=[x for _,x in F]
# conditions seen on the older slice only
A=[]; seen=set()
for x in T:
    y=x[:m,:m]%q
    if y.any():
        k=((y+y.T)%q if q>2 else (np.triu(y,1)+np.tril(y,-1).T+np.diag(np.diag(y)))%q).tobytes()
        if k not in seen: seen.add(k); A.append(y)
print("q",q,"d",d,"N",N,"box",b,"one-slice variables",m,"conditions",len(A)); hits=[]
t0=time.process_time()
if q**m<=2**21:
    v=np.arange(1,q**m); U=np.stack([(v//q**i)%q for i in range(m)],1)
    for x in A: U=U[((U@x)*U).sum(1)%q==0]
    hits=[tuple(u) for u in U]; print("complete, solutions",len(hits))
else:
    r=np.random.default_rng(2)
    while time.process_time()-t0<secs and not hits:
        U=r.choice(q,(1<<16,m),p=[.6]+[.4/(q-1)]*(q-1))
        for x in A:
            U=U[((U@x)*U).sum(1)%q==0]
            if not len(U): break
        hits=[tuple(u) for u in U if any(u)]
    print("random, hits",len(hits))
if hits:
    hits.sort(key=lambda u:sum(1 for a in u if a)); a=np.array(hits[0]).reshape((b,)*d); print("a =",a.tolist())
    sm=3*N; L=2*(b+sm)+3; P=np.zeros((L,)*d,int); P[(slice(0,b),)*d]=a; Q=0*P; P2,Q2=P,Q; bad=cnt=0
    if L**d<3e5:
        for s in range(sm+1):
            o=shifts(P,Q,P2,Q2,q,N,b+s); bad+=sum(1 for z in o.values() if z); cnt+=len(o); P2,Q2=step(P2,Q2,q)
        print("control s=0..",sm,"pairs",cnt,"not commuting",bad)
