from fractions import Fraction as F
import itertools,random,numpy as np
random.seed(5)
def u3():
    p,q=F(random.randint(-5,5),random.randint(1,4)),F(random.randint(-5,5),random.randint(1,4));s=1+p*p+q*q
    return (2*p/s,2*q/s,(1-p*p-q*q)/s)
d=lambda a,b:sum(x*y for x,y in zip(a,b)); neg=lambda a:tuple(-x for x in a); Z=(F(0),F(0),F(1))
def rot(a): # half turn about z+a : z<->a, own inverse
    m=tuple(x+y for x,y in zip(a,Z));k=d(m,m); return lambda v:tuple(2*d(m,v)*mi/k-vi for mi,vi in zip(m,v))
# labels = bit masks; contact control i, recorder j, question a
def g(c,i,j,a,n):
    R=rot(a);o=dict(c)
    for v in c:
        if v>>i&1:
            x=c[v^(1<<j)]; o[v]=R(x) if v in(1<<i,(1<<i)|(1<<j)) else x
    return o
def prod(xs):
    n=len(xs);c={v:Z for v in range(1,2**n)}
    for i,x in enumerate(xs):c[1<<i]=x
    return c
def marg(c,i):
    k=F(1)
    for v in c:
        if v>>i&1 and v!=1<<i:k*=d(c[v],Z)
    return tuple(k*x for x in c[1<<i])
b=(F(3,5),F(0),F(4,5)); y=(F(4,5),F(0),F(-3,5)); a=(F(2,3),F(1,3),F(2,3)); O=(0,0,0)
res=[]
for h in (u3(),u3()):
    L=lambda c:g(g(c,0,1,a,3),1,2,b,3)     # record a in cell 2, then copy question b of cell 2 into helper 3
    A=[marg(L(prod([s,r,h])),1) for r in(b,y) for s in(a,neg(a))]
    res.append((A[0]==b,A[1]==neg(b),A[2]==O,A[3]==O))
    for _ in range(20):   # b on arbitrary 3-cell states
        c={v:u3() for v in range(1,8)}; assert d(marg(L(c),0),a)==d(marg(c,0),a)
print('helper law: start b records, start y perp b blank (centre):',res)
c2=[marg(g(g(prod([s,r]),0,1,a,2),1,0,b,2),1) for r in(b,y) for s in(a,neg(a))]
print('pair law without helper, c and letter-d:',c2[0]==b,c2[1]==neg(b),c2[2]==c2[3]==O,'but b fails:',d(marg(g(g(prod([a,y]),0,1,a,2),1,0,b,2),0),a))
# dimension of the symmetry algebra of the pair body, modulo a prime
P=1000003
def dim(D):
    def uv():
        while 1:
            t=[random.randrange(P) for _ in range(D-1)]+[0]; s=(1+sum(x*x for x in t))%P
            if s: 
                i=pow(s,-1,P); return np.array([2*x*i%P for x in t[:-1]]+[(2-s)*i%P],dtype=np.int64)
    N=3*D*D; rows=[]
    vec=lambda A,B,C:np.concatenate([np.outer(A,C).ravel(),np.outer(B,C).ravel(),np.outer(A,B).ravel()])%P
    def tang(n): return [np.array([(-n[j] if k==i else n[i] if k==j else 0) for k in range(D)]) for i in range(D) for j in range(i)]
    def elim(M):
        M=M.copy()%P;r=0;pc=[]
        for c in range(M.shape[1]):
            w=np.nonzero(M[r:,c])[0]
            if len(w)==0: continue
            q=r+w[0]; M[[r,q]]=M[[q,r]]; M[r]=M[r]*pow(int(M[r,c]),-1,P)%P
            idx=np.nonzero(M[:,c])[0]; idx=idx[idx!=r]; M[idx]=(M[idx]-np.outer(M[idx,c],M[r]))%P
            pc.append(c);r+=1
            if r==M.shape[0]:break
        return M[:r],pc
    for _ in range(N//(N-3*(D-1))*D*D*3//1+6 if D==2 else 38):
        A,B,C=uv(),uv(),uv(); x=vec(A,B,C)
        T=[np.concatenate([np.outer(t,C).ravel(),np.zeros(D*D,int),np.outer(t,B).ravel()]) for t in tang(A)]+[np.concatenate([np.zeros(D*D,int),np.outer(t,C).ravel(),np.outer(A,t).ravel()]) for t in tang(B)]+[np.concatenate([np.outer(A,t).ravel(),np.outer(B,t).ravel(),np.zeros(D*D,int)]) for t in tang(C)]
        E,pc=elim(np.array(T,dtype=np.int64)); fr=[k for k in range(N) if k not in pc]
        for f in fr: # functional killing the tangent space
            n=np.zeros(N,dtype=np.int64); n[f]=1
            for r,p in zip(E,pc): n[p]=-r[f]%P
            rows.append(np.outer(n,x).ravel()%P)
    M=np.array(rows)
    if D==3: M=M[np.random.RandomState(1).permutation(len(M))]
    return N*N-len(elim(M)[1])
print('symmetry algebra D=2:',dim(2),'(turns only: 3)');print('D=3:',dim(3),'(turns only: 9)')
