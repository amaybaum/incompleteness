import numpy as np, itertools, sys
from fractions import Fraction as Fr
# exact posterior tables over (U, current fields), integer weights; no use of linear algebra theorems for the value.
# a table is a dict-free int array [2^u , 4^f]; field state index bits: x_i = bit 2i, p_i = bit 2i+1
def sgn(a,b,f): return sum(((a>>2*i)&1)*((b>>2*i+1)&1)+((a>>2*i+1)&1)*((b>>2*i)&1) for i in range(f))%2
par=lambda v:bin(v).count('1')&1
def gates(f,nokick=False):
    S=np.arange(4**f); G=[]
    b=lambda j:(S>>j)&1
    for i in range(f):
        G.append((S&~(3<<2*i))|(b(2*i)<<2*i+1)|(b(2*i+1)<<2*i))              # quarter turn
        G.append(S^(b(2*i+1)<<2*i))                                        # x+=p
        for j in range(f):
            if i!=j: G.append(S^(b(2*i)<<2*j)^((b(2*j+1)<<2*i+1) if not nokick else 0))  # x_j+=x_i, p_i-=p_j
    return G
def group_actions(f,nokick=False):
    # all pairs (row read into x_0, row standing in p_0) reachable by offered gates; one gate word each
    S=np.arange(4**f); idk=(lambda P:tuple(int(P[1<<k]) for k in range(2*f))) if nokick else lambda P:(int(sum(((P[1<<k])&1)<<k for k in range(2*f))),int(sum(((P[1<<k]>>1)&1)<<k for k in range(2*f))))
    G=gates(f,nokick); seen={idk(S):S}; fr=[S]
    dep=0
    while fr and not(nokick and dep>=2):
        dep+=1; nx=[]
        for P in fr:
            for g in G:
                Q=g[P]; k=idk(Q)
                if k not in seen: seen[k]=Q; nx.append(Q)
        fr=nx
    return seen
def solve(nU,start,f,L,c=Fr(0),wind='unknown',nokick=False,allpartners=True):
    # value = sum over histories of max_u weight(u,history). caught digit is shown to the insider with chance c.
    A=group_actions(f,nokick)
    acts=list(A.values())
    if not allpartners:
        d={}
        for (a,b),P in A.items(): d.setdefault(a,P)
        acts=list(d.values())
    memo={}; S=np.arange(4**f)
    def norm(T):
        g=np.gcd.reduce(T[T>0]); return T//g,int(g)
    def V(T,l):
        # T weights; return value in units of T
        base=Fr(int(T.sum(1).max()))
        if l==0 or T.sum()==T.sum(1).max(): return base
        T,g=norm(T); k=(l,T.tobytes())
        if k in memo: return memo[k]*g
        best=Fr(int(T.sum(1).max()))
        for P in acts:
            Q=np.zeros_like(T); Q[:,P]=T
            unc=Fr(0); cau=Fr(0)
            for y in (0,1):
                R=np.where((S&1)==y,Q,0)
                if not R.any(): continue
                parts=[np.where(((S>>1)&1)==z,R,0) for z in (0,1)]
                def put(R):   # p_0 replaced by wind
                    N=np.zeros_like(R); m=S&~2; np.add.at(N.T,m,R.T)
                    if wind=='unknown': N2=N.copy(); N2[:,S|2]+=0; N3=np.zeros_like(N); N3[:,m]=N[:,m]; N3[:,m|2]=N[:,m]; return N3,2
                    return N,1
                if c<1:
                    N,w=put(R); unc+=V(N,l-1)/w
                if c>0:
                    for q in parts:
                        if q.any(): N,w=put(q); cau+=V(N,l-1)/w
            best=max(best,(1-c)*unc+c*cau)
        memo[k]=best; return best*g
    return V(start,L)/int(start.sum()),len(acts),len(memo)
def start(n,spares=0,spare_known=False,equal=False):
    f=n+spares+(1 if equal else 0); T=np.zeros((4**n,4**f),np.int64)
    for u in range(4**n):
        for r in range(2**spares):
            if spare_known and r: continue
            s=u
            for j in range(spares): s|=((r>>j)&1)<<(2*(n+j)+1)
            if equal: s|=(u&3)<<2*n
            T[u,s]+=1
    return T,f
def go(nm,n,L,spares=0,spare_known=False,equal=False,**k):
    T,f=start(n,spares,spare_known,equal); v,a,m=solve(n,T,f,L,**k); print(f'{nm}: n={n} spares={spares} contacts<={L} plans/step={a} best chance={v} ({float(v):.4f}) situations={m}',flush=True)
if sys.argv[1]=='a':
    go('law',1,4); go('law',1,3,1); 
    for c in (Fr(1,10),Fr(1,2),Fr(1)): go(f'caught c={c}, expect {(1+c)/2}',1,3,c=c); go(f'caught c={c}',1,3,1,c=c)
    go('CONTROL clean wind, no spare (no second pair)',1,4,wind='clean')
    go('CONTROL clean wind + spare half known',1,3,1,wind='clean')
    go('CONTROL spare fully known',1,3,1,spare_known=True)
    go('CONTROL equal preparations',1,3,equal=True)
    go('CONTROL gate without kick',1,3,1,nokick=True)
if sys.argv[1]=='b':
    go('CONTROL gate without kick (gate words up to length 2)',1,2,1,nokick=True)
    go('law',2,3); go('law',2,2,1,allpartners=False)
    c=Fr(1,2); go('caught c=1/2',2,2,c=c)
    go('CONTROL clean wind',2,3,wind='clean',allpartners=False)
