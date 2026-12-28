import numpy as np, itertools
from functools import reduce
rng=np.random.default_rng(3); kr=lambda m: reduce(np.kron,m); I=np.eye(2)
def proj(n,s): # question n (unit 3-vector), answer s
    X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]); return (I+s*(n[0]*X+n[1]*Y+n[2]*Z))/2
def P(psi,rec): # quantum chance of existing records {cell:(question,answer)}
    M=kr([proj(*rec[c]) if c in rec else I for c in range(3)]); return (psi.conj()@M @ psi).real
def rule(psi,steps):
    d={():1.0}; q={}                       # distribution over values of existing records, exact enumeration
    for op,c,*n in steps:
        new={}
        if op=='make':
            q[c]=n[0]
            for k,p in d.items():
                rk={x:(q[x],s) for x,s in k}; base=P(psi,rk)
                for s in(1,-1):
                    key=tuple(sorted(k+((c,s),))); new[key]=new.get(key,0)+(p*P(psi,{**rk,c:(n[0],s)})/base if base>1e-14 else 0)
        else:
            for k,p in d.items():
                key=tuple(x for x in k if x[0]!=c); new[key]=new.get(key,0)+p
            del q[c]
        d=new
        err=max(abs(p-P(psi,{x:(q[x],s) for x,s in k})) for k,p in d.items()); yield err
u=lambda: (lambda v:v/np.linalg.norm(v))(rng.normal(size=3))
w=0
for _ in range(30):
    psi=rng.normal(size=8)+1j*rng.normal(size=8); psi/=np.linalg.norm(psi)
    st=[('make',0,u()),('make',1,u()),('make',2,u()),('undo',0),('make',0,u()),('undo',1),('undo',2),('make',2,u()),('make',1,u())]
    w=max(w,max(rule(psi,st)))
    st2=[st[i] for i in(1,0,2,3,5,4,6,8,7)]; w=max(w,max(rule(psi,st2)))
print('rule against quantum chances, 3 cells, 9 steps, two orders, largest error',w)
print('10.35..% :',(2*2**.5-2)/8)
# S given c: extreme tables (deterministic a,b) reach at most 2 when premises hold
print('F2 deterministic max',max(c*(b1+b2)+a*b1-a*b2 for c,a,b1,b2 in itertools.product((1,-1),repeat=4)))
