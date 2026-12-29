import itertools,random,sys
random.seed(3)
# cell (i,j) -> 3i+j; lines: 3 rows (+), cols + + -
L=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)];P=[1,1,1,1,1,-1]
line={}
for n,l in enumerate(L):
    for a in l:
        for b in l:
            if a!=b:line[a,b]=n
def upd(K,q,r):
    K=dict(K)
    if q in K:return tuple(sorted(K.items())) 
    kept=[a for a in K if (a,q) in line]
    N={q:r}
    if kept:
        a=kept[0];n=line[a,q];c=[x for x in L[n] if x not in(a,q)][0];N[a]=K[a];N[c]=P[n]*r*K[a]
    return tuple(sorted(N.items()))
UP={}
def up(K,q,r):
    if (K,q,r) not in UP:UP[K,q,r]=upd(K,q,r)
    return UP[K,q,r]
def ok(V,mode):
    """is there an update table for value lists V? lazy search. mode 0: one line at a time; 1: any order"""
    n=len(V)
    if mode==0:start=[(s,(),l) for s in range(n) for l in range(6)]
    else:start=[(s,(),-1) for s in range(n)]
    def go(todo,seen,T):
        todo=list(todo)
        while todo:
            s,K,l=x=todo.pop()
            if x in seen:continue
            seen=seen|{x};D=dict(K)
            for q in(range(9) if l<0 else L[l]):
                r=V[s][q]
                if q in D and D[q]!=r:return None
            br=[]
            for q in(range(9) if l<0 else L[l]):
                K2=up(K,q,V[s][q])
                if (s,q) in T:todo.append((T[s,q],K2,l))
                else:br.append((q,K2))
            if br:
                q,K2=br[0]
                for s2 in [s]+[z for z in range(n) if z!=s]:
                    if any(V[s2][a]!=b for a,b in K2):continue
                    T2=dict(T);T2[s,q]=s2
                    R=go(todo+[(s2,K2,l),x],seen-{x},T2)
                    if R is not None:return R
                return None
        return T
    return go(start,frozenset(),{})
allv=list(itertools.product((1,-1),repeat=9))
def viol(v):return tuple(n for n,l in enumerate(L) if v[l[0]]*v[l[1]]*v[l[2]]!=P[n])
one=[v for v in allv if len(viol(v))==1]
# one representative per violation pattern (sign changes by the 16 Paulis act freely)
rep={}
for v in allv:rep.setdefault(viol(v),v)
print('patterns',len(rep),'single-violation lists',len(one))
n1=sum(ok([v],0) is not None for v in rep.values())
n2=sum(ok([v,w],0) is not None for v in rep.values() for w in allv)
print('lines only: 1 state',n1,'2 states, all value lists:',n2,'of',len(rep)*512,flush=True)
def find(n,mode,N):
    for k in range(N):
        V=[random.choice(one) for _ in range(n)]
        T=ok(V,mode)
        if T is not None:return k+1,V,T
    return N,None,None
for n,mode,N in((3,0,20000),(3,1,6000),(4,1,60000)):
    k,V,T=find(n,mode,N);print('states',n,'mode',['lines','any order'][mode],'tries',k,'found',V is not None)
    if V:
        for s in range(n):print('  ',V[s],'jumps',{q:T[s,q] for q in range(9) if T.get((s,q),s)!=s})
        col=sum(1 for q in range(9) if len({(T.get((s,q),s),V[s][q]) for s in range(n)})<n)
        print('   questions for which two states end in the same state with the same result:',col,'of 9')
    sys.stdout.flush()
