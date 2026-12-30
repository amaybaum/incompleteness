import itertools,math,sys
from fractions import Fraction as F
def step(now,bef,q,law):
    L=len(now)
    return [(now[i-1]+(now[(i+2)%L] if law and now[(i+1)%L]==0 else now[(i+1)%L])-bef[i])%q for i in range(L)],now
def order(L,q,law):
    seen=set();m=1
    for s in itertools.product(range(q),repeat=2*L):
        if s in seen: continue
        n=0;t=s
        while t not in seen:
            seen.add(t);n+=1;a,b=step(list(t[:L]),list(t[L:]),q,law);t=tuple(a)+tuple(b)
        m=math.lcm(m,n)
    return m
def act(L,q,law):   # four known digits, everything else runs through all values
    K={('n',L-1):0,('n',1):1,('n',L-3):0,('b',L-2):0}
    free=[(w,i) for w in 'nb' for i in range(1,L) if (w,i) not in K]
    R=[[0,L-2],[L-1,1,2,3]];tab=[{},{}];ok=[{'x':True,'p':True},{'x':True,'p':True}]
    for vals in itertools.product(range(q),repeat=len(free)+2):
        d=dict(K);d.update(zip(free,vals[2:]));x,p=vals[:2]
        now=[x]+[d['n',i] for i in range(1,L)];bef=[p]+[d['b',i] for i in range(1,L)]
        for _ in range(2): now,bef=step(now,bef,q,law)
        for t,r,o in zip(tab,R,ok):
            k=tuple((now[i],bef[i]) for i in r)
            u=t.setdefault(k,(x,p))
            if u[0]!=x:o['x']=False
            if u[1]!=p:o['p']=False
    return ok
def disturb(L,law):  # q=2; act: the A digits now(2), before(1)
    out={}
    for name,c in(('before the act: now2=0, bef1 uniform',(0,None)),('act for x: now2=1, bef1=0',(1,0))):
        K={('n',L-1):0,('n',1):0,('n',3):1,('b',2):0,('n',2):c[0],('n',L-2):0,('b',L-1):0}
        if c[1] is not None:K['b',1]=c[1]
        free=[(w,i) for w in 'nb' for i in range(1,L) if (w,i) not in K]
        P={};X={}
        for vals in itertools.product(range(2),repeat=len(free)+2):
            d=dict(K);d.update(zip(free,vals[2:]));x,p=vals[:2]
            now=[x]+[d['n',i] for i in range(1,L)];bef=[p]+[d['b',i] for i in range(1,L)]
            for _ in range(2): now,bef=step(now,bef,2,law)
            P.setdefault(p,set()).add((bef[0],now[1])); X.setdefault(x,set()).add((bef[1],bef[L-1]))
        out[name]={'p -> (cell 0, cell 1)':P,'x -> (cell 1, cell -1)':X}
    return out
for L,q in((4,2),(5,2),(4,3)): print('period of the whole ring L',L,'q',q,':',order(L,q,1))
for L,q in((6,2),(7,2),(8,2),(6,3),(7,3),(6,5)):
    print('act L',L,'q',q,'extension',act(L,q,1),'additive',act(L,q,0) if q<5 else '-')
for law in(1,0):
    for k,v in disturb(8,law).items(): print('law',law,k,v)
def mutual(q):  # sites i,i+1 with u[i+2]=w: does a change of one always/ever change the other's next value
    return {w:sum(((v if v else w)!=(z if z else w)) for v in range(q) for z in range(q) if v!=z) for w in range(q)}
for q in(2,3,5): print('q',q,'changes of i+1 felt by i, out of',q*(q-1),'by value at i+2:',mutual(q))
