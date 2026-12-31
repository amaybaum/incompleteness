# can ANY choice of the free tables f_L(q), sh(L,p) (context remembered = L only) reproduce the coherent circuit with unread, reused pointers?
import itertools,random,sys
from world import make
from reuse import quantum
class Lin:
    def __init__(s): s.p={}
    def add(s,v,c):
        while v:
            h=v.bit_length()-1
            if h in s.p: w,d=s.p[h]; v^=w;c^=d
            else: s.p[h]=(v,c); return True
        return c==0
def rows(w,seq,K,L0):
    N=w.N; n2=2*w.n; nc=len(w.ctx)
    F=lambda i,p:1<<(i*N+p); G=lambda i,p,k:1<<(nc*N+(i*N+p)*n2+k)
    i=L0;c=[0]*K;A=[0]*K;B=[[0]*K for _ in range(K)];kick=[0]*K;shift=[0]*n2
    for k,p in seq:
        c[k]^=F(i,p)
        for t in range(n2):
            if w.om[1<<t][p]: c[k]^=shift[t]
        A[k]^=p
        for j in range(K): B[k][j]^=w.om[kick[j]][p]
        for t in range(n2): shift[t]^=G(i,p,t)
        i=w.to[i][p]; kick[k]^=p
    return c
def go(n,K,T,limit=40000,sysm=None):
    w=make(n); S=sysm or Lin(); alls=list(itertools.product(range(K),range(1,w.N)))
    ex=len(alls)**T*len(w.ctx)<=limit
    it=itertools.product(alls,repeat=T) if ex else (tuple(random.choice(alls) for _ in range(T)) for _ in range(limit//len(w.ctx)))
    for s in it:
        q=quantum(s,n,K)
        if not q: continue
        for L0 in range(len(w.ctx)):
            c=rows(w,s,K,L0)
            for sub,val in q.items():
                x=0
                for k in range(K):
                    if sub>>k&1:x^=c[k]
                if not S.add(x,val): return False,s,L0,ex,S
    return True,None,None,ex,S
random.seed(3)
for n,plan in ((1,[(1,2),(1,3),(1,4),(2,4),(3,3),(3,4),(1,5),(1,6),(2,5),(2,6),(3,6)]),(2,[(1,2),(1,3),(2,2),(3,3),(1,4),(2,3),(2,4),(3,4),(3,5)])):
    S=None
    for K,T in plan:
        r=go(n,K,T,60000 if n==1 else 90000,S); S=r[4]
        print('carriers',n,'pointers',K,'contacts',T,'solvable' if r[0] else 'IMPOSSIBLE',r[1],r[2],'complete' if r[3] else 'sampled',flush=True)
        if not r[0]: break
