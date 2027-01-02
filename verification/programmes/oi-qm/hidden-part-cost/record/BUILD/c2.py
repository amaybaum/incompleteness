import itertools
from fractions import Fraction as Fr
from collections import Counter
def ref(m,N,k):
    D={}
    for a,b in itertools.product((0,1),repeat=2):
        c=Counter()
        for h in itertools.product((0,1),repeat=1+2*(m-1)):
            K=[h[1+2*j:3+2*j] for j in range(m-1)]
            for f,wt in((1,k),(0,N-k)):
                if wt: c[h[0],(h[0]+a*b+f+sum(q[a] for q in K))%2,tuple(K)]+=wt
        t=sum(c.values());D[a,b]={x:Fr(v,t) for x,v in c.items()}
    return D
def sim(m,N,k,order,join=True):
    D={}
    for a,b in itertools.product((0,1),repeat=2):
        c=Counter()
        for h in itertools.product((0,1),repeat=3*m):
            w=[h[3*i:3*i+2] for i in range(m)];f=[h[3*i+2] for i in range(m)]
            wt=1
            for x in f: wt*=k if x else N-k
            if not wt: continue
            # cell (i,0)=left end, (i,1)=right end of pair i
            mate={};msg={}
            for i in range(m): mate[i,0]=(i,1);mate[i,1]=(i,0)
            K=[None]*(m-1);y=[None,None]
            for e in order:
                if e=='A':
                    q=(0,0);y[0]=w[0][a]
                    if q in msg:y[0]=(y[0]+a*msg[q]+f[0])%2
                    elif mate[q]:msg[mate[q]]=a
                elif e=='B':
                    q=(m-1,1);x=w[m-1]
                    if q in msg:y[1]=(x[msg[q]]+msg[q]*b+f[m-1])%2
                    else:
                        y[1]=x[0]
                        if mate[q]:msg[mate[q]]=(x[0]+x[1]+b)%2
                else:
                    p,q=(e,1),(e+1,0);W,X=w[e],w[e+1];K0=[(W[0]+X[0])%2,(W[1]+X[1])%2]
                    mp,mq=mate[p],mate[q]
                    if q in msg:
                        z=msg[q];K0=[(K0[0]+f[e])%2,(K0[1]+z+f[e])%2]
                        if mp:mate[mp]=None
                    else:
                        if p in msg: 
                            if mq: msg[mq]=msg[p]; mate[mq]=None
                        elif join:
                            if mp:mate[mp]=mq
                            if mq:mate[mq]=mp
                        else:
                            if mp:mate[mp]=None
                            if mq:mate[mq]=None
                    K[e]=tuple(K0)
            c[y[0],y[1],tuple(K)]+=wt
        t=sum(c.values());D[a,b]={x:Fr(v,t) for x,v in c.items()}
    return D
def S(D):
    E={s:sum(v*(-1)**(x[0]+x[1]+sum(q[s[0]] for q in x[2])) for x,v in d.items()) for s,d in D.items()}
    return max(abs(sum(E.values())-2*E[k]) for k in E)
for m,N,k in((2,198,29),(3,198,29),(4,1,0),(2,1,0)):
    R=ref(m,N,k);os=list(itertools.permutations(['A','B']+list(range(m-1))))
    ok=sum(sim(m,N,k,o)==R for o in os)
    print("m",m,"rule",N,k,"orders equal to the reference",ok,"of",len(os),"S",S(R),flush=True)
print("control, mates not joined:",{''.join(map(str,o)):str(S(sim(2,1,0,o,False))) for o in itertools.permutations(['A','B',0])})
