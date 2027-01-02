import itertools
from e2 import step
def run(L,law,A):
    K={('n',L-1):0,('n',1):0,('n',3):1,('b',2):0};K.update(A)
    free=[(w,i) for w in 'nb' for i in range(1,L) if (w,i) not in K]
    rows={1:[],2:[]}
    for vals in itertools.product(range(2),repeat=len(free)+2):
        d=dict(K);d.update(zip(free,vals[2:]));x,p=vals[:2]
        now=[x]+[d['n',i] for i in range(1,L)];bef=[p]+[d['b',i] for i in range(1,L)]
        for T in(1,2):
            now,bef=step(now,bef,2,law);rows[T].append((x,p,tuple(zip(now,bef))))
    def fixes(T,R,w):
        t={}
        for r in rows[T]:
            if t.setdefault(tuple(r[2][i] for i in R),r[w])!=r[w]:return False
        return True
    res={}
    for T in(1,2):
        for w in(0,1):
            f=[R for m in range(1,2**(L-1)) for R in[[i for i in range(L) if m>>i&1]] if fixes(T,R,w) and fixes(T,[i for i in range(L) if i not in R],w)]
            res['T%d %s'%(T,'xp'[w])]=len(f)
    return res
for law in(1,0):
    print('law',law,'before the act',run(8,law,{("n",2):0}),'after',run(8,law,{("n",2):1,("b",1):0,("b",7):0,("n",6):0}))
