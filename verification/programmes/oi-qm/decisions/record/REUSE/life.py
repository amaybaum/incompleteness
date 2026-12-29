import itertools,sys
import numpy as np
def ring(L):
    M=np.zeros((L,L),int)
    for i in range(L):M[i,(i+1)%L]+=1;M[i,(i-1)%L]+=1
    return M
def torus(L,d):
    V=list(itertools.product(range(L),repeat=d));I={v:k for k,v in enumerate(V)};M=np.zeros((len(V),)*2,int)
    for v in V:
        for a in range(d):
            for s in(1,-1):w=list(v);w[a]=(w[a]+s)%L;M[I[v],I[tuple(w)]]+=1
    return M,I
def Us(M,q,T):
    n=len(M);U={-2:(-np.eye(n,dtype=int))%q,-1:np.zeros((n,n),int),0:np.eye(n,dtype=int)}
    for k in range(T+1):U[k+1]=(M@U[k]-U[k-1])%q
    return U
def dirs(q):return [(1,b) for b in range(q)]+[(0,1)]
def run(M,q,i,j,r,u,T,need=True):
    """longest run of ticks t=1.. in which digit u of record r is fixed by cell i and by cell j (exact search over the digit used at every tick)"""
    U=Us(M,q,T+1);ud=lambda k,a,b:(U[k][a,b] if k>=-2 else 0)
    def pair(c1,d1,t,c2,d2,s): # digit d1=(al,be): al x(t)+be x(t-1)
        def f(a,t1,b,s1):
            k=t1-s1-1
            return U[k][a,b] if k>=0 else (-U[-k-2][a,b] if k<=-2 else 0)
        return (d1[0]*d2[0]*f(c1,t,c2,s)+d1[0]*d2[1]*f(c1,t,c2,s-1)+d1[1]*d2[0]*f(c1,t-1,c2,s)+d1[1]*d2[1]*f(c1,t-1,c2,s-1))%q
    def rec(c,d,t):
        e=(d[0]*U[t][c,r]+d[1]*U[t-1][c,r])%q;f=(-d[0]*U[t-1][c,r]-d[1]*U[t-2][c,r])%q;return e,f
    opt={}
    for t in range(1,T+1):
        o=[]
        for c in(i,j):
            l=[]
            for d in dirs(q):
                e,f=rec(c,d,t)
                if (e*u[1]-f*u[0])%q==0 and ((e or f) or not need):l.append(d)
            o.append(l)
        opt[t]=[(a,b) for a in o[0] for b in o[1]]
    best=0
    sys.setrecursionlimit(10000)
    nodes=[0]
    def go(t,ch):
        nonlocal best
        best=max(best,t-t0);nodes[0]+=1
        if t>T or nodes[0]>4000:return
        for a,b in opt[t]:
            if all(pair(i,a,t,i,x,s)==0 and pair(i,a,t,j,y,s)==0 and pair(j,b,t,i,x,s)==0 and pair(j,b,t,j,y,s)==0 for s,x,y in ch):
                go(t+1,ch+[(t,a,b)])
                if best==T-t0+1:return
    res=0
    for t0 in range(1,min(T,14)+1):
        best=0;nodes[0]=0;go(t0,[]);res=max(res,best)
    return res
def name(u):return {(1,0):'now',(0,1):'before'}.get(u,'mix%d%d'%u)
def best(M,q,r,cells,T):
    out=[]
    for u in dirs(q):
        out.append((name(u),max(run(M,q,i,j,r,u,T) for i,j in itertools.combinations(cells,2))))
    return ' '.join('%s:%d'%o for o in out)
if __name__=='__main__':
    # E2 all values with i+t even unpaired, even lattices
    for nm,M in(('ring 12',ring(12)),('torus 4^3',torus(4,3)[0]),('ring 11',ring(11))):
        for q in(3,5):
            U=Us(M,q,60);n=len(M)
            if nm=='torus 4^3':par=np.array([sum(v)%2 for v in itertools.product(range(4),repeat=3)])
            else:par=np.arange(n)%2
            bad=[k for k in range(60) if any(U[k][a,b] and (par[a]+par[b]+k)%2 for a in range(n) for b in range(n))]
            print('E2',nm,'q',q,'first time difference at which same-parity values are paired:',bad[0]+1 if bad else None)
    T=40
    for nm,M,q in(('ring 12',ring(12),3),('ring 12',ring(12),5),('ring 12',ring(12),2),('ring 11',ring(11),3),('ring 15',ring(15),3),('ring 11',ring(11),5)):
        print('E3 longest run in 2 fixed cells (window',T,')',nm,'q',q,best(M,q,0,range(5),T),flush=True)
    for s in(1,2):
        for L,q in((12,3),(12,5),(24,5)):
            print('E3 self-term',s,'ring',L,'q',q,best((ring(L)+s*np.eye(L,dtype=int))%q,q,0,range(5),T),flush=True)
