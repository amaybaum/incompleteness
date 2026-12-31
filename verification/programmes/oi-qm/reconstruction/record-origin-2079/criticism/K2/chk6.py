import numpy as np, itertools, random, importlib.util, io, contextlib
random.seed(3)
M={'1':np.eye(2,dtype=int),'X':np.array([[0,1],[1,0]]),'Z':np.diag([1,-1]),'J':np.array([[0,1],[-1,0]])}
def op(S):
    o=np.eye(1,dtype=int)
    for s in S:o=np.kron(o,M[s])
    return o
n=3; STR=[''.join(s) for s in itertools.product('1XZJ',repeat=n) if s.count('J')%2==0]; OP={S:op(S) for S in STR}
C=np.kron(np.diag([1,1,1,-1]),np.eye(2,dtype=int))
D=lambda S:tuple(i for i in range(n) if S[i]=='J')
def q(p,f): return {(S,tuple(f[i] for i in D(S))):int(p @ OP[S]@p) for S in STR}   # missing slots = 0
img={}
for S in STR:
    A=C @ OP[S]@C
    img[S]=[(T,s) for T in STR for s in(1,-1) if (A==s*OP[T]).all()][0]
def contact(L,s,t):  # linear: reads all slots on cells 0,1 alike, keeps the slot of cell 2
    out={}
    for S in STR:
        T,sg=img[S]
        for (U,sl),val in L.items():
            if U!=T: continue
            k={i:x for i,x in zip(D(T),sl)}; k[0],k[1]=s,t
            key=(S,tuple(k[i] for i in D(S))); out[key]=out.get(key,0)+sg*val
    return out
ok=True
for _ in range(40):
    p=np.array([random.randint(-4,4) for _ in range(8)]); f=[random.choice((1,2)) for _ in range(3)]; s,t=random.choice((1,2)),random.choice((1,2))
    ok&=contact(q(p,f),s,t)==q(C @ p,[s,t,f[2]])
    # reading 'X=+1' on cell 2: conditional pair list = list of the conditional real vector with tags f0,f1
    pc=p.reshape(4,2)@np.array([1,1]); L=q(p,f)
    for S in (''.join(x) for x in itertools.product('1XZJ',repeat=2) if x.count('J')%2==0):
        sl=tuple(f[i] for i in range(2) if S[i]=='J')
        ok&= L[(S+'1',sl)]+L[(S+'X',sl)]==int(pc @ op(S)@pc)
print('R with three cells: contact linear and closed, conditional pair states listed:',ok)
# T: contact, turn of cell 1 about a, contact: returns products, moves linked pairs
src=open('K2/chk3.py').read().split("b=(F(3,5)")[0]; exec(src)
a=(F(2,3),F(1,3),F(2,3)); ht=lambda v:tuple(2*d(a,v)*x-y for x,y in zip(a,v))
def L(c):
    c=g(c,0,1,a,2); c=dict(c); c[1]=ht(c[1]); return g(c,0,1,a,2)
prods=all(L(prod([x,y]))==prod([x,y]) for x,y in((u3(),u3()) for _ in range(10)))
c={v:u3() for v in(1,2,3)}; h=L(c); print('T: returns products:',prods,' linked pair unchanged:',h==c,' only label 3 moved:',h[1]==c[1] and h[2]==c[2])
