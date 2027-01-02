import sys; sys.path.insert(0,'my')
from poly import *
import numpy as np
def neg(p,q): return {k:(-v)%q for k,v in p.items()}
def Om(u,v,q): return add(mul(bar(u[0]),v[1],q),mul(bar(u[1]),v[0],q),q,-1)
def F(u,q,a): return (neg(u[1],q),add(u[0],mul(a,u[1],q),q))
def standing(u,q,d,N,S):
    a=lap(d);v=u;bad=0
    for s in range(S+1):
        o=Om(u,v,q); bad+=sum(1 for k in o if all(i%N==0 for i in k)); v=F(v,q,a)
    return bad
ex=[[0,0,2,0],[0,2,0,2],[2,0,2,0],[0,2,0,0]]
u=({(i,j):ex[i][j] for i in range(4) for j in range(4) if ex[i][j]},{})
print('q3 N9 example violations s<=9:',standing(u,3,2,9,9),' s<=20:',standing(u,3,2,9,20),' with N=3:',standing(u,3,2,3,6))
print('T4 s<=30',standing(({(1,0):1,(0,1):1},{}),2,2,2,30))
for q,N in((2,2),(2,4),(5,5),(13,13)):
    r=[(x,y) for x in range(q) for y in range(q) if (x or y) and standing(({(0,0):x} if x else {},{(0,0):y} if y else {}),q,2,N,min(N,13))==0]
    print('single-cell standing quantities q',q,'N',N,r)
# complete count q=2,d=2,N=2,box3 : Gram forms from my polynomials
def count(q,N,b):
    cells=list(itertools.product(range(b),repeat=2));e=[({c:1},{}) for c in cells]+[({},{c:1}) for c in cells];n=len(e);G={}
    a=lap(2)
    for j,v in enumerate(e):
        for s in range(N+1):
            for i,x in enumerate(e):
                for k,c in Om(x,v,q).items():
                    if all(z%N==0 for z in k): G.setdefault((s,k),np.zeros((n,n),np.int64))[i,j]=c
            v=F(v,q,a)
    X=np.arange(1,q**n);V=np.stack([(X//q**i)%q for i in range(n)],1).astype(np.int64)
    for g in G.values(): V=V[((V@g)*V).sum(1)%q==0]
    return len(V),n,len(G)
for a in((2,1,3),(2,2,3),(2,4,3),(3,3,2)): print('q,N,box',a,'solutions, variables, conditions',count(*a))
# front theorem: v in box Wk, F^t v in a translated box W : exists?  claim: none if 2t>Wk+W
def front(q,Wk,W,t):
    a=lap(2);cells=list(itertools.product(range(Wk),repeat=2));im=[]
    for sl in(0,1):
        for c in cells:
            v=({c:1},{}) if sl==0 else ({},{c:1})
            for _ in range(t): v=F(v,q,a)
            im.append({**{(0,)+k:x for k,x in v[0].items()},**{(1,)+k:x for k,x in v[1].items()}})
    best=0
    for ox in range(-t-1,Wk+t+1):
        for oy in range(ox,Wk+t+1):
            rows=[{k:x for k,x in r.items() if not(ox<=k[1]<ox+W and oy<=k[2]<oy+W)} for r in im]
            if nullity(rows,q): return True
    return False
for q in(2,3): print('front q',q,[(Wk,W,max([t for t in range(0,(Wk+W)//2+3) if front(q,Wk,W,t)])) for Wk,W in((1,1),(2,2),(2,3),(3,3))],'(Wk,W,largest t found); claim t<=(Wk+W)/2')
# defect in T4 world: share of times at which u at distance r from one randomised cell is disturbed
a=lap(2);u=({(1,0):1,(0,1):1},{});v=u;hist=[]
for t in range(65):
    hist.append((set(v[0])|set(v[1]),));v=F(v,2,a)
for X in((0,0),(2,0),(4,4),(8,0)):
    print('one unknown cell at',X,'relative to u: disturbed at',sum(X in h[0] for h in hist[:33]),'of 33, ',sum(X in h[0] for h in hist),'of 65 times')
