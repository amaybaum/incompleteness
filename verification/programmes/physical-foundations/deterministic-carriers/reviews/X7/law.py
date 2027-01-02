# Own version of the room law, written from the words of the report (not from world.py).
# Tests p = (x | z<<n).  The free parts of the tables (f outside the context, order of the slots) are drawn at random.
import itertools, random
import numpy as np
from fractions import Fraction
from collections import Counter, defaultdict
I2=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],complex); Z=np.diag([1,-1]).astype(complex); Y=1j*X@Z
def pauli(p,n):
    M=np.eye(1,dtype=complex)
    for k in range(n): M=np.kron(M,[[I2,Z],[X,Y]][p>>k&1][p>>(k+n)&1])
    return M
class Law:
    def __init__(s,n,seed=0):
        R=random.Random(seed); s.n=n; N=s.N=4**n; s.T=[pauli(p,n) for p in range(N)]
        pc=lambda v:bin(v).count('1')&1; m=(1<<n)-1
        s.w=[[pc((p&m)&(q>>n))^pc((p>>n)&(q&m)) for q in range(N)] for p in range(N)]
        # sign of T_p T_q = +-T_{p+q}, read off the matrices
        def sg(p,q):
            A=s.T[p]@s.T[q]; B=s.T[p^q]; k=np.argmax(abs(B)); return int((A.flat[k]/B.flat[k]).real<0)
        s.b={}
        for p in range(N):
            for q in range(N):
                if not s.w[p][q]: s.b[p,q]=sg(p,q)
        S={frozenset([0])}
        for _ in range(n): S={L|{l^r for l in L} for L in S for r in range(1,N) if r not in L and not any(s.w[r][l] for l in L)}
        s.C=[tuple(sorted(L)) for L in sorted(S,key=sorted)]; ix={frozenset(L):i for i,L in enumerate(s.C)}; s.ix=ix
        s.f=[]
        for L in s.C:
            F=[R.randrange(2) for _ in range(N)]; F[0]=0; B=s.basis(L); done=[0]
            for g in B:
                for l in list(done): F[l^g]=F[l]^F[g]^s.b[l,g]; done.append(l^g)
            s.f.append(F)
        s.to=[[ix[frozenset(l^t for l in L if not s.w[l][p] for t in (0,p))] if p else i for p in range(N)] for i,L in enumerate(s.C)]
        s.sh=[[0]*N for _ in s.C]
        for i,L in enumerate(s.C):
            for p in range(1,N):
                j=s.to[i][p]
                if i==j: continue
                c=[(q,s.f[i][q]^s.f[j][q]) for q in s.basis(s.C[j]) if q in L]+[(p,s.f[i][p]^s.f[j][p])]
                # keep: certain answers that survive, and the answer just given
                G=[g for g in range(N) if all(s.w[g][q]==v for q,v in c)and all(s.w[g][q]==s.f[i][q]^s.f[j][q] for q in L if not s.w[q][p])]
                s.sh[i][p]=R.choice(G)
        s.old={}; s.slot={}
        for p in range(1,N):
            for j in range(len(s.C)):
                if s.to[j][p]==j:
                    o=[i for i in range(len(s.C)) if s.to[i][p]==j and i!=j]; R.shuffle(o); o=[j]+o
                    for e,i in enumerate(o): s.old[p,j,e]=i; s.slot[p,i]=(j,e)
    def basis(s,L):
        B=[];S={0}
        for l in L:
            if l not in S: B.append(l); S|={x^l for x in S}
        return B
    def v(s,i,a,p): return s.w[a][p]^s.f[i][p]
    def contact(s,room,ptr):
        (i,a),(p,m,h,e)=room,ptr; j,e2=s.slot[p,i]; k=s.old[p,j,e]
        return (k,a^s.sh[i][p]^s.sh[k][p]^(p if h else 0)),(p,m^s.v(i,a,p),h,e2)
    def cell(s,i,a):  return [x for x in range(s.N) if all(s.v(i,x,q)==s.v(i,a,q) for q in s.C[i])]
    def rho(s,i,a):
        d=2**s.n; M=np.eye(d,dtype=complex)/d
        for g in s.basis(s.C[i]): M=M@(np.eye(d)+(-1)**s.v(i,a,g)*s.T[g])
        return M
def seq_world(L,i,A,ps):    # exact chances of the whole record; fresh ready pointers, h fair
    st={((),(i,a)):1 for a in A}
    for p in ps:
        n={}
        for (o,r),c in st.items():
            for h in (0,1):
                r2,q=L.contact(r,(p,0,h,0)); k=(o+(q[1],),r2); n[k]=n.get(k,0)+c
        st=n
    D=Counter(); t=len(A)*2**len(ps)
    for (o,r),c in st.items(): D[o]+=c
    return {k:v/t for k,v in D.items()}
def seq_quantum(L,R,ps):
    st={():R}; d=len(R)
    for p in ps:
        n={}
        for o,M in st.items():
            for r in (0,1):
                E=(np.eye(d)+(-1)**r*L.T[p])/2; Q=E@M@E
                if np.trace(Q).real>1e-12: n[o+(r,)]=Q
        st=n
    return {k:np.trace(M).real for k,M in st.items()}
same=lambda P,Q: set(P)==set(Q) and all(abs(P[k]-Q[k])<1e-9 for k in P)
def tv(P,Q): return sum(abs(P.get(k,0)-Q.get(k,0)) for k in set(P)|set(Q))/2
# ---- several rooms: program of ('t',room,pointer) contact, ('r',pointer) copy on a fresh rest digit with fair partner digit
def multi_world(L,starts,ptrs,prog,fairA=None):
    # starts: list of (context, list of contents); ptrs: tests; exact enumeration
    st={}; w0=1
    for A in itertools.product(*[a for _,a in starts]):
        st[(),tuple((i,a) for (i,_),a in zip(starts,A)),tuple((p,0,None,0) for p in ptrs)]=1.
    t=len(st); st={k:1./t for k in st}
    n={}
    for (o,r,q),c in st.items():
        for hs in itertools.product((0,1),repeat=len(ptrs)):
            n[o,r,tuple((p,m,h,e) for (p,m,_,e),h in zip(q,hs))]=c/2**len(ptrs)
    st=n
    for x in prog:
        n={}
        for (o,r,q),c in st.items():
            if x[0]=='t':
                r=list(r);q=list(q); r[x[1]],q[x[2]]=L.contact(r[x[1]],q[x[2]]); k=(o,tuple(r),tuple(q)); n[k]=n.get(k,0)+c
            elif x[0]=='r':
                p,m,h,e=q[x[1]]
                for H in (0,1):
                    q2=list(q); q2[x[1]]=(p,m,h^H,e); k=(o+(m,),r,tuple(q2)); n[k]=n.get(k,0)+c/2
        st=n
    D=Counter()
    for (o,r,q),c in st.items(): D[o+tuple(y[1] for y in q)]+=c
    return dict(D)
def multi_quantum(L,rhos,ptrs,prog):
    # pointers are quantum bits; copy = reading in the record basis; final reading of all pointers
    n=L.n; dr=2**n; R=len(rhos); K=len(ptrs); M=np.eye(1)
    for r in rhos: M=np.kron(M,r)
    P0=np.diag([1.,0]).astype(complex)
    for _ in ptrs: M=np.kron(M,P0)
    def emb(ops):
        U=np.eye(1)
        for k in range(R): U=np.kron(U,ops.get(('R',k),np.eye(dr)))
        for k in range(K): U=np.kron(U,ops.get(('P',k),I2))
        return U
    def cont(k,q):
        T=L.T[ptrs[q]]; return emb({('R',k):(np.eye(dr)+T)/2})+emb({('R',k):(np.eye(dr)-T)/2,('P',q):X})
    st={():M}
    for x in prog+[('f',k) for k in range(K)]:
        if x[0]=='t': U=cont(x[1],x[2]); st={o:U@M @ U.conj().T for o,M in st.items()}
        else:
            n_={}
            for o,M in st.items():
                for r in (0,1):
                    E=emb({('P',x[1]):np.diag([1.-r,r])}); Q=E@M@E
                    if np.trace(Q).real>1e-12: n_[o+(r,)]=Q
            st=n_
    return {k:np.trace(M).real for k,M in st.items()}
