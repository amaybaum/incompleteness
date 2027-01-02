import sys, itertools, random
import numpy as np
def step(P,Q,q):            # P,Q: older, newer slice (dict arrays on a big square)
    S=sum(np.roll(Q,s,a) for a in range(Q.ndim) for s in(1,-1)); return Q,(S-P)%q
def shifts(P,Q,P2,Q2,q,N,c):  # w(u, shift u') for all shifts multiple of N, by FFT-free sums on the support of u
    out={}; s1=[tuple(z) for z in np.argwhere(P|Q)]; L=P.shape[0]
    R=[n for n in range(-(c//N),c//N+1)]
    for n in itertools.product(R,repeat=P.ndim):
        t=0
        for z in s1:
            y=tuple((z[i]+N*n[i])%L for i in range(P.ndim)); t+=int(P[z])*int(Q2[y])-int(Q[z])*int(P2[y])
        out[n]=t%q
    return out
def forms(q,d,N,b,smax):    # list of bilinear matrices over 2 b^d variables
    L=2*(b+smax)+3; cells=list(itertools.product(range(b),repeat=d)); m=len(cells); idx={(k,c):k*m+i for k in(0,1) for i,c in enumerate(cells)}
    M={}
    for (k,c),j in idx.items():
        P=np.zeros((L,)*d,int); Q=P.copy(); (Q if k else P)[c]=1
        for s in range(smax+1):
            for kk,arr,sg in((0,Q,1),(1,P,-1)):   # w(u,F^s e_j shifted)= sum u0*Q2 - u1*P2
                for z in np.argwhere(arr):
                    z0=[(int(v)+L//2)%L-L//2 for v in z]
                    # y = cell + N n  -> cell = z0 - N n in box
                    rng=[[(v-N*n,n) for n in range((v-b+1-((v-b+1)%-N))//N if False else -((-(v-b+1))//N), v//N+1) if 0<=v-N*n<b] for v in z0]
                    for comb in itertools.product(*rng):
                        cell=tuple(a for a,_ in comb); n=tuple(a for _,a in comb)
                        M.setdefault((s,n),np.zeros((2*m,2*m),int))[idx[(kk,cell)],j]+=sg*int(arr[tuple(z)])
            P,Q=step(P,Q,q)
    return [ (k,x%q) for k,x in M.items() if (x%q).any()]
def quad(x,q): return (x+x.T)%q if False else x%q
if __name__=="__main__":
    q,d,N,b=map(int,sys.argv[1:5]); F=forms(q,d,N,b,N); n=2*b**d; print("q",q,"d",d,"N",N,"box",b,"variables",n,"conditions",len(F)); sys.stdout.flush()
    T=np.stack([x for _,x in F]).astype(np.int64); hits=[]
    if q**n<=2**22:
        tot=q**n; B=1<<16
        for lo in range(1,tot,B):
            v=np.arange(lo,min(tot,lo+B)); U=np.empty((len(v),n),np.int64)
            for i in range(n): U[:,i]=v%q; v=v//q
            for x in T:
                if not len(U): break
                U=U[((U@x)*U).sum(1)%q==0]
            hits+= [tuple(u) for u in U]
        print("complete; solutions",len(hits))
    else:
        rng=random.Random(1); # random partial linear solving: fix u gradually: keep a list of commuting vectors
        best=None; npr=np.random.default_rng(1)
        for tries in range(40):
            U=npr.integers(0,q,(1<<17,n))
            for x in T:
                U=U[((U@x)*U).sum(1)%q==0]
                if not len(U): break
            hits+=[tuple(u) for u in U]
            if hits: break
        print("random; hits",len(hits))
    if hits:
        hits.sort(key=lambda u:sum(1 for a in u if a)); u=np.array(hits[0]); m=b**d; print("older",u[:m].reshape((b,)*d).tolist(),"newer",u[m:].reshape((b,)*d).tolist())
        sm=3*N; L=2*(b+sm)+3; P=np.zeros((L,)*d,int); Q=P.copy(); sl=(slice(0,b),)*d; P[sl]=u[:m].reshape((b,)*d); Q[sl]=u[m:].reshape((b,)*d); P2,Q2=P,Q; bad=0; cnt=0
        for s in range(sm+1):
            o=shifts(P,Q,P2,Q2,q,N,b+s); bad+=sum(1 for a in o.values() if a); cnt+=len(o); P2,Q2=step(P2,Q2,q)
        print("control s=0..",sm,"pairs",cnt,"not commuting",bad)
