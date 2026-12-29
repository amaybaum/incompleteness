import numpy as np, itertools, sys
from fractions import Fraction as Fr
from collections import Counter
print('K1')
for N,vals in((3,range(-3,4)),(4,range(-2,3)),(5,range(-1,2))):
    pr=list(itertools.combinations(range(N),2)); C=np.array(list(itertools.product(vals,repeat=len(pr))))
    G=np.zeros((len(C),N,N))
    for c,(i,j) in enumerate(pr): G[:,i,j]=G[:,j,i]=C[:,c]
    for i in range(N): G[:,i,i]=2-G[:,i,:].sum(1)
    # exact prefilter from the row theorem is NOT used: eigenvalues of all
    ev=np.linalg.eigvalsh(G); one=np.sum(abs(ev-2)<1e-7,1)==1
    ok=one&(ev[:,0]>-2+1e-7)&(ev[:,-1]<2+1e-7)
    typ=Counter()
    for g in G[ok]:
        off=sorted((g-np.diag(np.diag(g))).sum(1).astype(int)); good=set(np.unique(g))<={0,1} and all((g**2).sum(1)==2)
        typ[('path' if off.count(1)==2 else 'ring') if good else 'OTHER']+=1
    print(' N',N,'matrices',len(C),'bounded',ok.sum(),dict(typ))
print('K2')
R,Cn=3,4; idx=lambda r,c:r*Cn+c; N=R*Cn
xs=[idx(r,c if r%2==0 else Cn-1-c) for r in range(R) for c in range(Cn)]
ys=[idx(r if c%2==0 else R-1-r,c) for c in range(Cn) for r in range(R)]
def lap(b):
    K=np.zeros((N,N),dtype=object)
    for i,j in b:K[i,i]+=1;K[j,j]+=1;K[i,j]-=1;K[j,i]-=1
    return K
bx=list(zip(xs,xs[1:]));by=list(zip(ys,ys[1:]))
grid={tuple(sorted((idx(r,c),idx(r,c+1)))) for r in range(R) for c in range(Cn-1)}|{tuple(sorted((idx(r,c),idx(r+1,c)))) for r in range(R-1) for c in range(Cn)}
print(' union is whole grid:',{tuple(sorted(b)) for b in bx+by}==grid, 'grid bonds',len(grid))
def run(b,i,T,d=1):
    K=lap(b);u=np.array([0]*N,dtype=object);v=u.copy();v[i]+=d;E=None;ms=0;bad=0;st=[]
    for t in range(T):
        w=v-u;e=2*0+sum(w*w)+sum(u*(K.dot(v)));E=E if E is not None else e;bad+=e!=E
        ms=max([ms]+[abs(v[a]-v[c]) for a,c in b]);st.append((tuple(w),tuple(v[a]-v[c] for a,c in b)))
        u,v=v,2*v-u-K.dot(v)
    return bad,ms,all(st[t]==st[t+2*N] for t in range(T-2*N))
for nm,b in(('x along rows',bx),('y along columns',by),('CONTROL full grid',list(grid))):
    r=[run(b,i,60) for i in range(N)];print(' ',nm,'energy errors',sum(z[0] for z in r),'largest stretch per unit kick',max(z[1] for z in r),'back after 2N steps in',sum(z[2] for z in r),'of',N)
print(' straight cuts: x-snake bonds across a vertical cut',sum(1 for a,c in bx if (a%Cn<2)!=(c%Cn<2)),'; y-snake bonds across a horizontal cut',sum(1 for a,c in by if (a//Cn<1)!=(c//Cn<1)))
print('K3')
n=3;g=[(i*n+j,i*n+j+1) for i in range(n) for j in range(n-1)]+[(i*n+j,i*n+n+j) for i in range(n-1) for j in range(n)]
u=[Fr(0)]*9;v=u[:];v[1]=Fr(1);k=Fr(1,4);E0=None;o=[]
for t in range(201):
    F=[Fr(0)]*9
    for a,b in g:f=k*(v[b]-v[a]);F[a]+=f;F[b]-=f
    E=sum((b-a)**2 for a,b in zip(u,v))+sum(k*(u[b]-u[a])*(v[b]-v[a]) for a,b in g);E0=E0 or E;assert E==E0
    if t in(1,10,50,100,200):o.append((t,max(x.denominator.bit_length()-1 for x in v),round(max(abs(float(v[b]-v[a])) for a,b in g),2)))
    u,v=v,[2*b-a+f for a,b,f in zip(u,v,F)]
print(' energy exact; (step, binary digits after the point, largest stretch):',o)
print('K5')
def count(N,F,M,cap,stores):  # m_i in F_i/2+Z , units: k=1/3 -> F=n/3 ; use 6m integers ; energy 72*E=sum (6m)^2
    r=[]
    for sg in(1,-1):
        c=Counter();rng=range(-cap,cap+1)
        for t in itertools.product(rng,repeat=N-1):
            m=[6*a+sg*f for a,f in zip(t,F)];l=6*M-sum(m)
            if (l-sg*F[-1])%6:continue
            m.append(l);c[sum(x*x for x in m)]+=1
        r.append(c)
    return r
def cmp(N,F,M,cap,emax):
    a,b=count(N,F,M,cap,1);out=[]
    if not a: return None
    A=B=0
    for e in range(0,emax):
        A+=a[e];B+=b[e]
        if A!=B: out.append((e,A,B))
    return out
for N in(2,3):
    ne=tot=0;ex=None
    for F in itertools.product(range(-2,3),repeat=N-1):
        F=F+(-sum(F),)
        for M in range(-3,4):
            r=cmp(N,F,M,9,36*25)
            if r is None: continue
            tot+=1
            if r: 
                ne+=1
                if ex is None or r[0][0]<ex[2][0]:ex=(F,M,r[0],len(r))
    print(' N',N,'cases (forces in thirds, M)',tot,'with unequal counts at some energy:',ne,'first (F in thirds, M,(72E,before,after),how many levels):',ex)
    if N==3:
        print('  M multiple of 3 or force whole: unequal',sum(bool(cmp(3,(f,g,-f-g),M,9,900)) for f in range(-2,3) for g in range(-2,3) for M in(-3,0,3)))
print('K6')
S={'D':lambda a,b:2,'X':lambda a,b:a,'Y':lambda a,b:b,'B':lambda a,b:a+b-2}
def mm(A,B):return tuple(tuple(sum(A[i][k]*B[k][j] for k in(0,1)) for j in(0,1)) for i in(0,1))
modes=[(2,0),(0,2),(0,0)];res=[];cnt=0
cur={w:[((S[w](a,b),-1),(1,0)) for a,b in modes] for w in S}
for L in range(1,9):
    for w,Ms in cur.items():
        cnt+=1
        ok=all(abs(M[0][0]+M[1][1])<2 or M in(((1,0),(0,1)),((-1,0),(0,-1))) for M in Ms)
        if ok:res.append(w)
    if L<8: cur={w+q:[mm(((S[q](a,b),-1),(1,0)),M) for M,(a,b) in zip(Ms,modes)] for w,Ms in cur.items() for q in S}
print(' words tried',cnt,'bounded',len(res),res[:8])
