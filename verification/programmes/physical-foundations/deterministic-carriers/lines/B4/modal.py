"""Possibility tables of a two-carrier linear theory over a finite field.
mode 'all': any basis is a measurement; mode 'form': only bases orthogonal for the (hermitian) form."""
import itertools, sys, numpy as np
from scipy.optimize import linprog
class GF:
    def __init__(s,p,k):
        s.p,s.k,s.q=p,k,p**k
        if k==1:
            s.add=[[(a+b)%p for b in range(p)] for a in range(p)]; s.mul=[[a*b%p for b in range(p)] for a in range(p)]
            s.conj=list(range(p)); return
        # quadratic extension: find irreducible t^2 = r t + c
        for r,c in itertools.product(range(p),repeat=2):
            if all((t*t-r*t-c)%p for t in range(p)): break
        e=[(a,b) for a in range(p) for b in range(p)]; ix={x:i for i,x in enumerate(e)}
        A=lambda x,y:((x[0]+y[0])%p,(x[1]+y[1])%p)
        M=lambda x,y:((x[0]*y[0]+c*x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0]+r*x[1]*y[1])%p)
        s.add=[[ix[A(x,y)] for y in e] for x in e]; s.mul=[[ix[M(x,y)] for y in e] for x in e]
        s.one=ix[(1,0)]
        def pw(i,n):
            o=s.one
            for _ in range(n): o=s.mul[o][i]
            return o
        s.conj=[pw(i,p) for i in range(s.q)]
        # relabel not needed; zero is index 0
    one=1
    def neg(s,a): return next(b for b in range(s.q) if s.add[a][b]==0)
def points(F):
    return [(F.one,a) for a in range(F.q)]+[(0,F.one)]
def measurements(F,mode):
    P=points(F)
    if mode=='all': return list(itertools.combinations(P,2))
    out=set()
    def norm(u):
        a,b=u; l=a if a else b
        inv=next(i for i in range(F.q) if F.mul[i][l]==F.one)
        return (F.mul[inv][a],F.mul[inv][b])
    for u in P:
        n=F.add[F.mul[u[0]][F.conj[u[0]]]][F.mul[u[1]][F.conj[u[1]]]]
        if n==0: continue
        # effects are functionals u; partner w with sum u_i conj(w_i)=0: w=(-conj u1, conj u0)
        w=norm((F.neg(F.conj[u[1]]),F.conj[u[0]])); out.add(tuple(sorted((u,w))))
    return sorted(out)
def amp(F,psi,u,v):
    s=0
    for i in (0,1):
        for j in (0,1): s=F.add[s][F.mul[F.mul[u[i]][v[j]]][psi[2*i+j]]]
    return s
def states(F):
    for psi in itertools.product(range(F.q),repeat=4):
        nz=[a for a in psi if a]
        if nz and nz[0]==F.one: yield psi
def ent(F,psi): return F.add[F.mul[psi[0]][psi[3]]][F.neg(F.mul[psi[1]][psi[2]])]!=0
def ns_rows(na,nb):
    R=[];b=[];ix=lambda x,y,a,c:4*(x*nb+y)+2*a+c;n=4*na*nb
    for x in range(na):
        for y in range(nb):
            r=np.zeros(n);r[[ix(x,y,a,c) for a in(0,1) for c in (0,1)]]=1;R.append(r);b.append(1)
    for x in range(na):
        for y in range(1,nb):
            r=np.zeros(n)
            for c in(0,1): r[ix(x,y,0,c)]+=1;r[ix(x,0,0,c)]-=1
            R.append(r);b.append(0)
    for y in range(nb):
        for x in range(1,na):
            r=np.zeros(n)
            for a in(0,1): r[ix(x,y,a,0)]+=1;r[ix(0,y,a,0)]-=1
            R.append(r);b.append(0)
    return np.array(R),np.array(b)
def loc_mat(na,nb):
    D=[]
    for f in itertools.product((0,1),repeat=na):
        for g in itertools.product((0,1),repeat=nb):
            D.append([1.0*(f[x]==a and g[y]==c) for x in range(na) for y in range(nb) for a in (0,1) for c in (0,1)])
    return np.array(D).T
def maxmin(tab,na,nb,kind):
    """largest eps such that a probability table of the given kind is 0 on impossible entries and >= eps on
    possible ones; None if not even eps=0 works."""
    n=4*na*nb; t=np.array(tab)
    if kind=='ns':
        R,b=ns_rows(na,nb); N=n; Aeq=np.hstack([R,np.zeros((len(R),1))]); beq=b; T=np.eye(n)
    else:
        T=loc_mat(na,nb); N=T.shape[1]; Aeq=np.vstack([np.hstack([np.ones(N),0])]); beq=[1]
    Z=np.hstack([T[t==0],np.zeros(((t==0).sum(),1))]); Aeq=np.vstack([Aeq,Z]); beq=np.concatenate([beq,np.zeros(len(Z))])
    Aub=np.hstack([-T[t==1],np.ones(((t==1).sum(),1))]); bub=np.zeros(len(Aub))
    c=np.zeros(N+1);c[-1]=-1
    r=linprog(c,A_ub=Aub,b_ub=bub,A_eq=Aeq,b_eq=beq,bounds=[(0,1)]*N+[(0,1)],method='highs')
    return None if r.status==2 else (-r.fun if r.status==0 else 'err%d'%r.status)
def table(F,psi,MA,MB):
    return tuple(int(amp(F,psi,u,v)!=0) for A in MA for B in MB for u in A for v in B)
