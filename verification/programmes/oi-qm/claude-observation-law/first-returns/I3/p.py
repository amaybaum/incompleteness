import numpy as np
from d import st
rng=np.random.default_rng(10)
def go(d,L,a,b,line,T):
    p=np.zeros_like(a);p[(0,)+line]=b;x=a+p;same=True
    for t in range(T):
        x=st(x,d); same&= x[(0,(line[0]+t+1)%L)+line[1:]]==b
    i=(0,(line[0]+T)%L)+line[1:];y=x.copy();y[i]-=b
    return same,y
L=20;a=np.zeros((6,L,L,L),int);c=(10,10,10)
def back(port,ax,s,v): 
    q=list(c);q[ax]-=s*4;a[(port,)+tuple(q)]=v
back(1,0,-1,1);back(2,1,1,1);back(4,2,1,-1)
r={b:go(3,L,a,b,(6,10,10),8) for b in(1,-1)}
print('U1 unchanged',r[1][0],r[-1][0],'device ends differ',bool(np.any(r[1][1]!=r[-1][1])))
L=20;T=11;res={q:[0,0] for q in((0,1),(1,-1),(1,3),(2,4))}
for n in range(2500):
    a=np.zeros((4,L,L),int)
    for _ in range(5): a[rng.integers(4),rng.integers(6,10),rng.integers(8,12)]=rng.choice((-2,-1,1,2))
    if (a[0,:,10]!=0).any(): a[0,:,10]=0
    o={b:go(2,L,a,b,(5,10),T) for b in(0,1,-1,3,2,4)}
    for (p,q) in res:
        if (o[p][0] or p==0) and o[q][0]:
            res[p,q][0]+=1;res[p,q][1]+=bool(np.any(o[p][1]!=o[q][1]))
print('U2 pair:[both unchanged, device differs]',res)
