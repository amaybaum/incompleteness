import itertools
from fractions import Fraction as Fr
from collections import Counter,defaultdict
def chain(m,N,k):
    ev=['A','B']+list(range(m-1)) # joint measurements j=0..m-2
    ref=None;cnt=0
    for order in itertools.permutations(ev):
        D={}
        for a,b in itertools.product((0,1),repeat=2):
            c=Counter()
            for h in itertools.product((0,1),repeat=2+2*(m-1)):
                for f,wt in((1,k),(0,N-k)):
                    if not wt: continue
                    y=[h[0],h[1]];K=[[h[2+2*j],h[3+2*j]] for j in range(m-1)]
                    last=order[-1];rest=(a*b+f)%2
                    if last=='A': y[0]=(rest+y[1]+sum(q[a] for q in K))%2
                    elif last=='B': y[1]=(rest+y[0]+sum(q[a] for q in K))%2
                    else: K[last][a]=(rest+y[0]+y[1]+sum(q[a] for i,q in enumerate(K) if i!=last))%2
                    c[(y[0],y[1],tuple(map(tuple,K)))]+=wt
            t=sum(c.values());D[a,b]={x:Fr(v,t) for x,v in c.items()}
        cnt+=1
        if ref is None: ref=D
        assert D==ref,"order visible"
    D=ref;S=set()
    for K in {x[2] for x in D[0,0]}:
        E={}
        for a,b in D:
            n=sum(v for x,v in D[a,b].items() if x[2]==K);E[a,b]=sum(v*(-1)**(x[0]+x[1]+sum(q[a] for q in K)) for x,v in D[a,b].items() if x[2]==K)/n
        S.add(E[0,0]+E[0,1]+E[1,0]-E[1,1])
    un=max(abs(sum(v*(-1)**(x[0]+x[1]) for x,v in D[s].items())) for s in D)
    def mar(f,keys): return len({tuple(sorted(Counter_(D[s],f).items())) for s in keys})
    def Counter_(d,f):
        c=defaultdict(Fr)
        for x,v in d.items():c[f(x)]+=v
        return c
    sg=max(mar(lambda x:(x[0],x[2]),[(a,0),(a,1)]) for a in(0,1)),max(mar(lambda x:(x[1],x[2]),[(0,b),(1,b)]) for b in(0,1)),mar(lambda x:x[2],list(D))
    print("chain of",m,"pairs,",cnt,"orders, all the same chances; S for each joint result",S,"; without looking at the joint results: correlation",un,"; views (1=no signal): A+joint, B+joint, joint",sg)
chain(2,198,29);chain(3,198,29);chain(2,1,0)
