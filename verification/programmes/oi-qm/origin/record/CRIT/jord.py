import random, itertools, collections, math
from sympy.combinatorics import Permutation as P, PermutationGroup as PG
random.seed(5)
def name(gens,n):
    o=PG([P(list(g)) for g in gens]).order();return f'A{n}/S{n}' if o>=math.factorial(n)//2 else o
def table(q,n,f):
    pts=list(itertools.product(range(q),repeat=2*n));ix={p:i for i,p in enumerate(pts)}
    r=[ix[tuple(c%q for c in f(list(p)))] for p in pts];assert len(set(r))==len(r);return r
def gens(q,n):
    G=[]
    for c in range(n):
        def sh(v,c=c): v[2*c]+=1;return v
        def tu(v,c=c): v[2*c],v[2*c+1]=v[2*c+1],-v[2*c];return v
        def sq(v,c=c): v[2*c+1]+=v[2*c];return v
        G+=[table(q,n,f) for f in(sh,tu,sq)]
    for a in range(n-1):
        def ga(v,a=a): v[2*a+2]+=v[2*a];v[2*a+1]-=v[2*a+3];return v
        G.append(table(q,n,ga))
    return G
def prod(v): x1,p1,x2,p2,x3,p3=v;return [x1,p1+x2*p3,x2,p2+x1*p3,x3+x1*x2,p3]
def sqg(v): x1,p1,x2,p2=v;return [x1,p1-2*x1*p2,x2+x1*x1,p2]
def lq(v): x1,p1,x2,p2=v;return [x1,p1+x1*x1,x2,p2]

import numpy as np
def cyc(g,n):
    seen=[0]*n;r=[]
    for i in range(n):
        k=0
        while not seen[i]: seen[i]=1;i=g[i];k+=1
        if k:r.append(k)
    return r
def jordan(G,n,tries):
    G=[np.array(g) for g in G];w=np.arange(n);pr=[p for p in range(n//2+1,n-2) if all(p%i for i in range(2,p))]
    for t in range(tries):
        w=G[random.randrange(len(G))][w]
        if t>40:
            c=cyc(w.tolist(),n)
            if any(x in pr for x in c): return f'prime cycle {[x for x in c if x in pr][0]} after {t} steps -> A{n} or S{n}'
    return f'no prime cycle in {tries} words'
for q,n,ex in((3,2,[('kicked square gate',sqg),('local p+=x^2',lq)]),(2,3,[('kicked product gate',prod)])):
    N=q**(2*n);g=gens(q,n);print('q',q,'cells',n,'control:',jordan(g,N,6000))
    for nm,f in ex: print('   with',nm,':',jordan(g+[table(q,n,f)],N,6000))
