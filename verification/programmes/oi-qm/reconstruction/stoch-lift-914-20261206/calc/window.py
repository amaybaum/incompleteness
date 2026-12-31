# Finite-depth cocompact window on 2Z^3: G_K = F2[z^{+-2}]-span of v_k = A^{-k} e1, 0 <= k <= K.
# All v_k lie in F2[p]^2.  Writing x = alpha(s) + p beta(s) with s = p^2 (in F2[z^{+-2}]), membership
# over F2[z^{+-2}] reduces to membership over the PID F2[s] ([W]: faithful flatness).  We decide it
# exactly by a Hermite basis over F2[s] (polynomials as int bitmasks).
# Output: the time set T_K (scanned over a finite range) = {t : A^t e1 in G_K} on the target's orbit, and the kernel of the
# compressed time law (path adjacency induced on T_K), with the target's component.
import sys
from fractions import Fraction
def pmul(a,b):
    r=0
    while b:
        if b&1: r^=a
        a<<=1; b>>=1
    return r
def pdivmod(a,b):
    q=0; db=b.bit_length()
    while a and a.bit_length()>=db:
        sh=a.bit_length()-db; q^=1<<sh; a^=b<<sh
    return q,a
def Q(t):  # Q_t(p) in F2[p] as bitmask in p; A^t e1 = (Q_t, Q_{t-1}); Q_{-s-2}=Q_s
    if t<0: return Q(-t-2) if -t-2>=0 else (0 if t==-1 else None)
    a,b=0,1  # Q_{-1}=0, Q_0=1
    for _ in range(t): a,b=b,pmul(2,b)^a
    return b
def Qall(t):
    if t==-1: return 0
    return Q(t) if t>=0 else Q(-t-2)
def split(x):  # x(p) -> (alpha(s), beta(s))
    al=be=0; i=0
    while x:
        if x&1:
            if i%2==0: al|=1<<(i//2)
            else: be|=1<<(i//2)
        x>>=1; i+=1
    return al,be
def vec(t):
    a,b=Qall(t),Qall(t-1)
    return list(split(a))+list(split(b))
def hermite(gens,n=4):
    rows=[g[:] for g in gens if any(g)]
    basis=[]
    for c in range(n):
        piv=[r for r in rows if r[c]]
        rest=[r for r in rows if not r[c]]
        while len(piv)>1:
            piv.sort(key=lambda r:r[c].bit_length())
            p0=piv[0]; new=[p0]
            for r in piv[1:]:
                q,_=pdivmod(r[c],p0[c])
                r2=[x^pmul(q,y) for x,y in zip(r,p0)]
                (new if r2[c] else rest).append(r2) if any(r2) else None
            piv=new
        if piv: basis.append((c,piv[0]))
        rows=rest
    return basis
def member(basis,v):
    v=v[:]
    for c,b in basis:
        if v[c]:
            q,r=pdivmod(v[c],b[c])
            if r: return False
            v=[x^pmul(q,y) for x,y in zip(v,b)]
    return not any(v)
def kernel_info(T):
    # path adjacency induced on the finite set T (edges t ~ t+1); exact rational nullspace
    T=sorted(T); idx={t:i for i,t in enumerate(T)}; n=len(T)
    Mx=[[Fraction(0)]*n for _ in range(n)]
    for t in T:
        for u in (t-1,t+1):
            if u in idx: Mx[idx[t]][idx[u]]=Fraction(1)
    # row reduce
    A=[r[:] for r in Mx]; pivc=[]; r=0
    for c in range(n):
        pr=next((i for i in range(r,n) if A[i][c]!=0),None)
        if pr is None: continue
        A[r],A[pr]=A[pr],A[r]; pv=A[r][c]; A[r]=[x/pv for x in A[r]]
        for i in range(n):
            if i!=r and A[i][c]!=0:
                f=A[i][c]; A[i]=[x-f*y for x,y in zip(A[i],A[r])]
        pivc.append(c); r+=1
    free=[c for c in range(n) if c not in pivc]
    kers=[]
    for fc in free:
        v=[Fraction(0)]*n; v[fc]=Fraction(1)
        for i,c in enumerate(pivc): v[c]=-A[i][fc]
        kers.append(v)
    # target component: max |<e_0, k>|^2/||k||^2 over kernel = ||Pi_ker e_0||^2 ; compute via Gram
    if not kers: return 0,Fraction(0)
    import itertools
    m=len(kers); G=[[sum(a*b for a,b in zip(kers[i],kers[j])) for j in range(m)] for i in range(m)]
    bvec=[kers[i][idx[0]] for i in range(m)]
    # solve G x = b
    Aug=[G[i][:]+[bvec[i]] for i in range(m)]
    for c in range(m):
        pr=next(i for i in range(c,m) if Aug[i][c]!=0); Aug[c],Aug[pr]=Aug[pr],Aug[c]
        pv=Aug[c][c]; Aug[c]=[x/pv for x in Aug[c]]
        for i in range(m):
            if i!=c and Aug[i][c]!=0:
                f=Aug[i][c]; Aug[i]=[x-f*y for x,y in zip(Aug[i],Aug[c])]
    x=[Aug[i][m] for i in range(m)]
    return m, sum(a*b for a,b in zip(x,bvec))
if __name__=="__main__":
    Kmax=int(sys.argv[1]) if len(sys.argv)>1 else 16
    for K in range(Kmax+1):
        gens=[vec(-k) for k in range(K+1)]
        B=hermite(gens)
        lo,hi=-4*K-12,4*K+12
        T=set(t for t in range(lo,hi+1) if member(B,vec(t)))
        # connected component of 0 in T under t ~ t+1 (the compressed time law couples neighbours only)
        comp={0}; stack=[0]
        while stack:
            t=stack.pop()
            for u in (t-1,t+1):
                if u in T and u not in comp: comp.add(u); stack.append(u)
        if lo in comp or hi in comp:
            print("K=%2d component of 0 reaches the scan range: unbounded, no finite kernel claim"%K)
        else:
            dimk,proj=kernel_info(sorted(comp))
            print("K=%2d component of 0 = %s  dim ker=%d  ||Pi_ker b||^2=%s"%(K,sorted(comp),dimk,proj))
