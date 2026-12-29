import copy, random, itertools, sys
import numpy as np
from ri import *
# q is kept in slot field 'tag2' -> use attribute p for the momentum-like digit, x for x, and q stored in dict-free list Q alongside
class F(P):
    __slots__=['q']
    def __init__(s,z,v=(0,0),x=0,p=0,q=0,tag='',h=0): P.__init__(s,z,v,x,p,tag,h); s.q=q
def turn(T,C,sg):      # T turned if coarse x of C is 1, C.p kicked; sg=-1 undoes
    s=C.x
    def a(o): C.p=(C.p-o*s*T.p*T.p)%4; T.x=(T.x+o*s*s*T.p)%4
    def b(o): C.p=(C.p-o*s*T.x*T.x)%4; T.p=(T.p-o*s*s*T.x)%4
    a(sg);b(sg);a(sg)
def contactF(W,rev=False):
    S=sites(W)
    for z,L in S.items():
        if len(L)!=2: continue
        i,j=L;A,B=W[i],W[j]
        if (A.f and A.f[0]==j) or (B.f and B.f[0]==i): continue
        sa,sb=slots(W,S,i),slots(W,S,j)
        if sa is None or sb is None: continue
        ua=[sa[0][k]+sa[1][k] for k in(0,1)]; ub=[sb[0][k]+sb[1][k] for k in(0,1)]; fa,fb=fast(ua),fast(ub)
        if fa!=fb:
            R,C=(A,B) if fa else (B,A); g=-1 if rev else 1
            R.x=(R.x+g*C.x)%4; C.p=(C.p-g*R.p)%4; C.q^=1; continue
        push=True
        if A.q!=B.q: T,C=(A,B) if A.q else (B,A); turn(T,C,-1 if rev else 1)
        elif A.q==0: push=(A.x*B.x)%2==1
        if push:
            d=[ub[k]-ua[k] for k in(0,1)]
            if d[0]%2 or d[1]%2: continue
            e=[d[0]//2,d[1]//2]
            if any(abs(s[k]+e[k])>c for s in sa for k in(0,1)) or any(abs(s[k]-e[k])>c for s in sb for k in(0,1)): continue
            for k in(0,1):
                for s in sa: s[k]+=e[k]
                for s in sb: s[k]-=e[k]
def stepF(W): contactF(W); bonds(W); move(W)
def backF(W): unmove(W); bonds(W,True); contactF(W,True)
fullF=lambda W:tuple((q.z,tuple(q.r),tuple(q.l),q.h,q.f,q.b,q.x,q.p,q.q) for q in W)
def crowd(r,n,chain=True):
    W=[]
    for _ in range(n):
        v=r.choice([(0,0),(2,0),(-2,0),(0,2),(0,-2),(4,0),(0,4),(-4,0),(0,-4),(4,2)])
        W.append(F((2*r.randint(-3,3),2*r.randint(-3,3)),v,r.randint(0,3),r.randint(0,3),r.randint(0,1),h=r.choice([0,0,1,4])))
    if chain:
        k=len(W); z=(2*r.randint(-4,0),2*r.randint(-2,2))
        for i in range(3): W.append(F((z[0]+5*i,z[1]),x=1,p=r.randint(0,3)))
        bond(W,k,k+1,0);bond(W,k+1,k+2,0)
    return W
def machine(U,pr,m0=0,N=4,o=10):
    W=[F((0,0),x=m0,p=pr(),tag='M')]
    for i in range(N): W.append(F((o+5*i,0),x=1,p=pr(),tag='body'))
    for i in range(N-1): bond(W,1+i,2+i,0)
    for k in range(1,len(U)+2): W.append(F((o+5*(N-1)+2*k,0),x=1,p=pr()))
    for j,(x,p) in enumerate(U):
        t=2+16*j; W.append(F((-2*t,0),(2,0),x,p,1,tag=f'car{j}')); W.append(F((0,-4*(t+3)),(0,4),0,pr(),0,tag=f'rep{j}'))
    return W
def rk(M):
    M=M.copy()%2;r=0
    for c_ in range(M.shape[1]):
        q=np.nonzero(M[r:,c_])[0]
        if not len(q): continue
        q=q[0]+r;M[[r,q]]=M[[q,r]];o=np.nonzero(M[:,c_])[0];o=o[o!=r];M[o]^=M[r];r+=1
        if r==len(M):break
    return r
def tangent(W,T):
    def go(W):
        for _ in range(T): stepF(W)
        return np.array([v for q in W for v in(q.x,q.p)]),[ (q.z,q.r,q.l,q.q,q.f,q.x%2,q.p%2) for q in W]
    b,m=go(copy.deepcopy(W)); D=[]
    for i in range(len(W)):
        for c_ in 'xp':
            X=copy.deepcopy(W); setattr(X[i],c_,(getattr(X[i],c_)+2)%4); y,m2=go(X); assert m2==m   # fine digits never touch motion or coarse
            D.append((y-b)%4//2)
    return np.array(D,dtype=np.int8).T
def sums(D,car,r,tries,known=False,sets=()):
    N=len(D)//2; W=[2*c_+k for c_ in car for k in(0,1)]; Un=[] if known else [2*i+1 for i in range(N) if i not in car]
    def I(A):
        R=[2*i+k for i in A for k in(0,1)]
        return rk(D[R][:,W+Un])-(rk(D[R][:,Un]) if Un else 0) if R else 0
    out=[]
    for t in range(tries):
        A=sets[t] if t<len(sets) else [i for i in range(N) if r.random()<.5]; out.append((I(A),I([i for i in range(N) if i not in A])))
    return out
if __name__=='__main__':
    r=random.Random(3); bad=0
    for t in range(40):
        W=crowd(r,12); e=cons(W); f0=fullF(W)
        for s in range(15): stepF(W); bad+=cons(W)!=e
        for s in range(15): backF(W)
        bad+=fullF(W)!=f0
    print('R1 crowds 40 x 15 steps: faults',bad,flush=True)
    bad=0;n=0; pr=lambda:r.randint(0,3)
    for U in itertools.product(itertools.product(range(4),repeat=2),repeat=2):
        U=list(U)+[(pr(),pr())]; W=machine(U,pr); m=0;s=0
        for t in range(2+16*3+16): stepF(W)
        for j,(x,p) in enumerate(U):
            y=p if m else x; rep=[q for q in W if q.tag==f'rep{j}'][0]; bad+=rep.x!=y; m=y%2; s+=m*(j<2)
        B=[q for q in W if q.tag=='body']; bad+=[q.z for q in B]!=[(10+2*s+5*i,0) for i in range(4)] or any(q.r+q.l!=[0]*4 for q in B); n+=1
    print('R2 machine, 3 runs, all contents of the first two:',n,'errors',bad,flush=True)
    cnt=collections.Counter(); ctl=collections.Counter()
    for t in range(60):
        W=crowd(r,9,chain=t%2==0); W[0].q=1; D=tangent(W,14)
        for a,b in sums(D,[0],r,12): cnt[(a+b)]+=1
        for a,b in sums(D,[0],r,12,known=True): ctl[(a+b)]+=1
    print('R3 crowds, one carrier, sums I_A+I_B:',dict(cnt),' CONTROL all p known:',dict(ctl),flush=True)
    # catcher sent ahead (K1's plan) in RF: C ahead of the report, turner, second report
    W=[F((-20,0),(2,0),1,2,1),F((0,-16),(0,2),0,0,0),F((0,0),(0,1),1,0,0),F((0,-40),(0,4),0,1),F((0,-52),(0,4),0,3)]
    c2=collections.Counter()
    for T in range(8,26):
        D=tangent(W,T)
        for k in range(32):
            A=[i for i in range(5) if k>>i&1]
            for a,b in sums(D,[0],r,1,sets=[A]): c2[(a,b)]+=1
    print('R3 catcher ahead, ALL 32 splits, steps 8..25:',dict(c2),flush=True)
    # R4 law RI, shell
    bad=n=0; dirs=[(a,b) for a in range(-4,5) for b in range(-4,5) if max(abs(a),abs(b))==4]
    for w in dirs:
        if w[0]%2 or w[1]%2: pass
        for x in(0,1):
            for p in(0,1):
                W=[P((0,0),x=x,p=p)]+[P(d,x=0) for d in dirs]; L=P((-3*w[0],-3*w[1]),(0,0)); L.r=[w[0]//2,w[1]//2]; L.l=[w[0]-w[0]//2,w[1]-w[1]//2]; W.append(L)
                for t in range(5): step(W)
                k=1+dirs.index(w); n+=1; bad+=not(W[0].p is None and W[0].x==x and W[k].p==p and W[k].z==w and W[-1].p is None)
    print('R4 shell of',len(dirs),'resting catchers in law RI: cases',n,'waste not caught',bad)
