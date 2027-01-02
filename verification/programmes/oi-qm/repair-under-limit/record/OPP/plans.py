# all plans of the gate law: cells = pairs, any pairing-keeping gate among all present cells, then read one cell (x a fact, p gone for good), refill with the next partner digit.
# Vectors over start digits; known digits are zero vectors. State up to gates: facts F, present space with its pairing.
from itertools import product
import sys,time
def rref(rows,q):
    rows=[list(r) for r in rows];out=[];n=len(rows[0]) if rows else 0;piv=0
    for c in range(n):
        k=next((i for i in range(piv,len(rows)) if rows[i][c]%q),None)
        if k is None: continue
        rows[piv],rows[k]=rows[k],rows[piv];iv=pow(rows[piv][c],-1,q);rows[piv]=[v*iv%q for v in rows[piv]]
        for i in range(len(rows)):
            if i!=piv and rows[i][c]%q: f=rows[i][c];rows[i]=[(a-f*b)%q for a,b in zip(rows[i],rows[piv])]
        piv+=1
    return tuple(tuple(r) for r in rows[:piv])
def red(v,F,q):
    v=list(v)
    for r in F:
        c=next(i for i,a in enumerate(r) if a)
        if v[c]: f=v[c];v=[(a-f*b)%q for a,b in zip(v,r)]
    return tuple(v)
def run(q,nrec,helpers,tokens,depth,dim,nU,limit=40):
    """helpers: vectors of the helpers' p (x known); tokens: vectors of refill digits; first nU coordinates = record"""
    m=nrec+len(helpers);unit=lambda i:tuple(int(j==i) for j in range(dim));zero=(0,)*dim
    cells=[]
    for i in range(nrec): cells+=[unit(2*i),unit(2*i+1)]
    for h in helpers: cells+=[zero,h]
    w=lambda a,b:sum(a[2*i]*b[2*i+1]-a[2*i+1]*b[2*i] for i in range(m))%q
    allc=[c for c in product(range(q),repeat=2*m) if any(c) and next(a for a in c if a)==1]
    comp={}
    def sympl(c): # rows x1=c,p1,x2,p2.. with standard pairing
        B=[];pool=[c]+[tuple(int(j==i) for j in range(2*m)) for i in range(2*m)]
        while len(B)<2*m:
            def pr(v):
                for k in range(0,len(B),2):
                    a,b=B[k],B[k+1];s,t=w(v,b),w(a,v);v=tuple((x-s*y-t*z)%q for x,y,z in zip(v,a,b))
                return v
            P=[pr(v) for v in pool];a=next(v for v in P if any(v));b=next(v for v in P if w(a,v));iv=pow(w(a,b),-1,q);B+=[a,tuple(x*iv%q for x in b)]
        return B
    for c in allc: comp[c]=sympl(c)
    lin=lambda c,X:tuple(sum(a*v[j] for a,v in zip(c,X))%q for j in range(dim))
    def key(F,X):
        X=[red(v,F,q) for v in X]
        # gates leave alone: the space of present combinations and the bivector sum x_i ^ p_i
        biv=tuple(sum(X[2*i][a]*X[2*i+1][b]-X[2*i+1][a]*X[2*i][b] for i in range(m))%q for a in range(dim) for b in range(a+1,dim))
        return (F,rref([v for v in X],q),biv)  # complete by Witt's theorem: relations and pairings of the list fix it up to gates
    lvl={key((),cells):((),cells)};best=0;res=[]
    def J(F): 
        if not F:return 0
        return len(F)-len(rref([r[nU:] for r in F],q)) if dim>nU else len(F)
    t0=time.process_time()
    for t in range(depth):
        nx={}
        for F,X in lvl.values():
            for c in allc:
                Y=[lin(r,X) for r in comp[c]];F2=rref(list(F)+[Y[0]],q)
                tok=tokens[t] if t<len(tokens) else zero
                Z=[zero,tok]+Y[2:];k=key(F2,Z)
                if k not in nx: nx[k]=(F2,[red(v,F2,q) for v in Z])
            if time.process_time()-t0>limit: return res+["time limit in reading %d"%(t+1)]
        lvl=nx;best=max([best]+[J(F) for F,_ in lvl.values()]);res.append(best)
    return res,"situations",len(lvl)
def U(dim,*i): return tuple(int(j in i) for j in range(dim))
P=lambda *a:print(*a,flush=True)
which=sys.argv[1]
if which=='a':
  for q in(2,3):
    # dims: record 2, helper p =2, tokens 3..6
    d=7
    P("q",q,"1 record+1 helper; all partner digits unknown:",run(q,1,[U(d,2)],[U(d,3+i) for i in range(4)],4,d,2))
    P("q",q,"   first refill known:",run(q,1,[U(d,2)],[U(d)]+[U(d,3+i) for i in range(3)],4,d,2))
    P("q",q,"   two refills equal, unknown:",run(q,1,[U(d,2)],[U(d,3),U(d,3),U(d,4),U(d,5)],4,d,2))
    P("q",q,"   helper known in both at the start:",run(q,1,[U(d)],[U(d,3+i) for i in range(4)],3,d,2))
if which=='b':
  for q in(2,3):
    d=8
    P("q",q,"2 records, no helper, unknown refills:",run(q,2,[],[U(d,4+i) for i in range(4)],4,d,4))
    P("q",q,"   one refill known:",run(q,2,[],[U(d)]+[U(d,4+i) for i in range(3)],4,d,4))
    P("q",q,"   two refills known:",run(q,2,[],[U(d),U(d),U(d,4),U(d,5)],5 if q==2 else 4,d,4))
if which=='c':
    q=2;d=9
    P("q 2, 1 record+2 helpers, unknown:",run(q,1,[U(d,2),U(d,3)],[U(d,4+i) for i in range(4)],4,d,2,20))
    P("q 2, 2 records+1 helper, unknown:",run(q,2,[U(d,4)],[U(d,5+i) for i in range(4)],4,d,4,20))
    q=3;d=8
    P("q 3, 1 record+2 helpers, unknown:",run(q,1,[U(d,2),U(d,3)],[U(d,4+i) for i in range(4)],3,d,2,20))
if which=='d':
    d=6
    P("q 3, 1 record+2 helpers, unknown:",run(3,1,[U(d,2),U(d,3)],[U(d,4+i) for i in range(2)],2,d,2,50))
