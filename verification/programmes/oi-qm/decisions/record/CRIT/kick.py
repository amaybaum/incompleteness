import itertools, random, collections, numpy as np
from fractions import Fraction as Fr
random.seed(4)
# E5: exact histories. record r, helpers with p known (0), x unknown; one kick; show all helpers' p; then x-part of record's knowledge
def attack(q,n,rec,F):
    H=collections.defaultdict(collections.Counter)
    for x in itertools.product(range(q),repeat=n):
        for pr in range(q):
            p=[0]*n;p[rec]=pr;k=F(x);p=[(a+b)%q for a,b in zip(p,k)]
            facts=tuple(p[i] for i in range(n) if i!=rec)
            # record afterwards (x_r, p_r'); show either p_r' or x_r next
            for ask in('x','p'): H[(ask,facts,x[rec] if ask=='x' else p[rec])][(x[rec],pr)]+=1
    tot=q**(n+1);r={}
    for ask in('x','p'): r[ask]=Fr(sum(sum(c.values()) for k,c in H.items() if k[0]==ask and len(c)==1),tot)
    return {a:str(b) for a,b in r.items()}
for q in(3,5,7): print('S=x1 x2^2, q',q,'chance both digits certain, last question x / p:',attack(q,2,1,lambda x:(x[1]**2,2*x[0]*x[1])),'control S=x1x2:',attack(q,2,1,lambda x:(x[1],x[0])))
print('S=x1x2x3, q 2:',attack(2,3,0,lambda x:(x[1]*x[2],x[0]*x[2],x[0]*x[1])),'q 3:',attack(3,3,0,lambda x:(x[1]*x[2],x[0]*x[2],x[0]*x[1])),'control x1x2+x1x3, q2:',attack(2,3,0,lambda x:(x[1]+x[2],x[0],x[0])))
# E4 Jordan
def cyc(g):
    n=len(g);s=[0]*n;r=[]
    for i in range(n):
        k=0
        while not s[i]:s[i]=1;i=g[i];k+=1
        if k:r.append(k)
    return r
def tab(q,n,f):
    P=list(itertools.product(range(q),repeat=2*n));ix={p:i for i,p in enumerate(P)}
    t=[ix[tuple(c%q for c in f(list(p)))] for p in P];assert len(set(t))==len(t);return np.array(t)
def gens(q,n):
    G=[]
    for c in range(n):
        def a(v,c=c):v[2*c]+=1;return v
        def b(v,c=c):v[2*c],v[2*c+1]=v[2*c+1],-v[2*c];return v
        def d(v,c=c):v[2*c+1]+=v[2*c];return v
        G+=[tab(q,n,f) for f in(a,b,d)]
    for c in range(n-1):
        def e(v,c=c):v[2*c+2]+=v[2*c];v[2*c+1]-=v[2*c+3];return v
        G.append(tab(q,n,e))
    return G
def jordan(G,tries):
    N=len(G[0]);pr={p for p in range(N//2+1,N-2) if all(p%i for i in range(2,int(p**.5)+1))};w=np.arange(N)
    for t in range(tries):
        w=G[random.randrange(len(G))][w]
        if t>60:
            h=[c for c in cyc(w.tolist()) if c in pr]
            if h:return f'cycle {h[0]} -> A{N}/S{N}'
    return 'none'
for q,n,T in((2,2,3000),(3,2,3000),(5,2,1500),(2,3,3000)):
    g=gens(q,n);N=q**(2*n);print('q',q,'n',n,'control ASp:',jordan(g,T))
    r=np.arange(N);r[[0,1]]=[1,0];ex=[('exchange of two states',r)]
    if q>2: ex+=[('S=x1x2^2',tab(q,2,lambda v:[v[0],v[1]+v[2]**2,v[2],v[3]+2*v[0]*v[2]])),('local p+=x^2 on one cell',tab(q,2,lambda v:[v[0],v[1]+v[0]**2,v[2],v[3]]))]
    if n==3: ex+=[('S=x1x2x3',tab(2,3,lambda v:[v[0],v[1]+v[2]*v[4],v[2],v[3]+v[0]*v[4],v[4],v[5]+v[0]*v[2]]))]
    s=np.arange(N);np.random.default_rng(q).shuffle(s);ex.append(('random',s))
    for nm,h in ex: print('    +',nm,':',jordan(g+[h],T))
