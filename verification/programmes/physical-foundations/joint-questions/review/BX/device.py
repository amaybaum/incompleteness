"""Reciprocal bits: does a contact in which a RECORD r decides end the protection? All 16 possible kicks g on the record."""
from itertools import permutations,product
import sys
def run(n,cond,cap):
    N=4**n; bits=lambda s:[(s>>i)&1 for i in range(2*n)]; enc=lambda b:sum(v<<i for i,v in enumerate(b))
    G=[]
    def add(f): G.append([enc(f(bits(s))) for s in range(N)]); assert len(set(G[-1]))==N
    for i in range(n):
        def f(b,i=i): b[2*i],b[2*i+1]=b[2*i+1],b[2*i]; return b
        add(f)
    for i,j in permutations(range(n),2):
        def f(b,i=i,j=j): b[2*j]^=b[2*i]; b[2*i+1]^=b[2*j+1]; return b
        add(f)
    for f in cond: add(f)
    st=frozenset(s for s in range(N) if all(not(s>>(2*i))&1 for i in range(n))); seen={st}; lay=[st]; best=0
    while lay and len(seen)<cap:
        new=[]
        for S in lay:
            for t in G:
                R=frozenset(t[s] for s in S)
                if R in seen: continue
                seen.add(R); new.append(R)
                for i in range(n):
                    c=[0]*4
                    for s in R: c[(s>>(2*i))&3]+=1
                    best=max(best,max(c)/len(R))
                if best==1: return best,len(seen),'found'
        lay=new
    return best,len(seen),'complete' if not lay else 'stopped'
gs=list(product((0,1),repeat=4))
out={}
for g in gs:   # r decides whether the other body is turned; r's p is kicked by g(q,p)+g(p,q)-free choice g
    def mk(r,i,g=g):
        def f(b):
            q,p=b[2*i],b[2*i+1]
            if b[2*r]: b[2*i],b[2*i+1]=p,q
            b[2*r+1]^=g[2*q+p]; return b
        return f
    out[g]=run(2,[mk(0,1),mk(1,0)],10**5)
print('record decides the TURN, 2 bodies, 16 kicks: reach 1 in',sum(v[0]==1 for v in out.values()),'; others (complete):',{''.join(map(str,g)):v for g,v in out.items() if v[0]<1})
out={}
for g in gs:   # r decides whether body k reads body i; r's p is kicked by g(q_i,p_k)
    def mk(r,i,k,g=g):
        def f(b):
            x=g[2*b[2*i]+b[2*k+1]]
            if b[2*r]: b[2*k]^=b[2*i]; b[2*i+1]^=b[2*k+1]
            b[2*r+1]^=x; return b
        return f
    out[g]=run(3,[mk(*w) for w in permutations(range(3))],int(sys.argv[1]))
print('record decides the READING, 3 bodies, 16 kicks:',{''.join(map(str,g)):v for g,v in out.items()})
