# statements 3 and 4
import numpy as np, itertools, sympy as sp, sys
from collections import Counter
h=np.array([[1,1],[1,-1]])/2**.5; s=np.diag([1,1j]); I=np.eye(2)
def on(u,j,n):
    m=np.eye(1)
    for k in range(n): m=np.kron(m,u if k==j else I)
    return m
def cn(i,j,n):
    m=np.zeros((2**n,2**n))
    for v in range(2**n): m[v^((v>>(n-1-i)&1)<<(n-1-j)),v]=1
    return m
def key(v):
    k=np.flatnonzero(abs(v)>1e-6)[0]; v=v*abs(v[k])/v[k]; return tuple(np.round(np.r_[v.real,v.imag]*1000).astype(int)),v
def check(n,extra=None,cap=2000):
    gens=[("turn",j,on(h,j,n)) for j in range(n)]+[("phase",j,on(s,j,n)) for j in range(n)]+[("copy",(i,j),cn(i,j,n)) for i in range(n) for j in range(n) if i!=j]
    if extra is not None: gens.append(("decision",1,extra))
    k0,v0=key(np.eye(2**n)[0].astype(complex)); D={k0:v0}; Q=[k0]; bad=0; tot=0; img={g[0]+str(g[1]):set() for g in gens}
    while Q and len(D)<=cap:
        k=Q.pop(); v=D[k]; p=abs(v)**2; sup=[z for z in range(2**n) if p[z]>1e-6]; m=2**n//len(sup)
        for nm,j,u in gens:
            k2,w=key(u @ v); 
            if k2 not in D: D[k2]=w; Q.append(k2)
            p2=abs(w)**2; sup2=[z for z in range(2**n) if p2[z]>1e-6]
            if abs(2**n/len(sup2)-2**n//len(sup2))>0 or max(abs(p2[z]-1/len(sup2)) for z in sup2)>1e-6: bad+=1; continue
            m2=2**n//len(sup2)
            A=[(z,c) for z in sup for c in range(m)]; B=[(z,c) for z in sup2 for c in range(m2)]
            if nm=="copy": M=None; f=lambda z:int(np.flatnonzero(u[:,z])[0]); im=[(f(z),c) for z,c in A]
            elif nm=="phase": im=A
            else:
                bit=1<<(n-1-j); im=[]; used=Counter(); fib={}
                for z,c in B: fib.setdefault(z&~bit,[]).append((z,c))
                for z,c in A:
                    r=z&~bit; L=fib.get(r,[])
                    if used[r]>=len(L): bad+=1; break
                    im.append(L[used[r]]); used[r]+=1
            if set(im)!=set(B): bad+=1
            tot+=len(im)
            S=img[nm+str(j)]; 
            for t in im:
                if (k2,t) in S: bad+=1
                S.add((k2,t))
    return len(D),len(D)*2**n,tot,bad
for n in (1,2,3): print("simple contacts, cells",n,"-> pictures, hidden states, transitions, faults:",check(n))
CH=np.eye(4); CH[2:,2:]=h
print("control, with undoable decision, stopped above cap:",check(2,CH,400))
r=1/sp.sqrt(2)
A=sp.eye(4);A[2,2]=r;A[2,3]=r;A[3,2]=r;A[3,3]=-r
B=sp.eye(4);B[1,1]=r;B[1,3]=r;B[3,1]=r;B[3,3]=-r
U=sp.simplify(B*A); print("trace",sp.simplify(U.trace()),"minimal polynomial of trace:",sp.minimal_polynomial(U.trace()),"squares",A*A==sp.eye(4),B*B==sp.eye(4))
u=np.array(U.tolist(),float)
v=np.eye(4)[1]; p=[]
for k in range(4000): p.append(v[1]**2); v=u @ v
p=np.array(p); print("chance of start picture, k=0..5",np.round(p[:6],4),"largest again for 1<=k<4000:",p[1:].max(),"at",1+p[1:].argmax())
sv=lambda q:np.linalg.svd(np.array([[q[i+j] for j in range(12)] for i in range(12)]),compute_uv=False)
print("recurrence length of the chances:",(sv(p)>1e-8).sum())
# exact check: first errors of clock worlds and of every permutation world? smallest-N lower bound: match p_0..p_{K-1}
from numpy.linalg import lstsq
from scipy.optimize import linprog
def parts(N,m=None):
    m=m or N
    if N==0: yield []; return
    for a in range(min(N,m),0,-1):
        for q in parts(N-a,a): yield [a]+q
def fits(N,K):
    # answers on cycles: chance after k steps = sum over cycles of weights on (cycle, answer pattern, offset) ; N states: one pattern per cycle
    for cyc in parts(N):
        for pat in itertools.product(*[list({min(tuple(w[i:]+w[:i]) for i in range(c)) for w in itertools.product((0,1),repeat=c)}) for c in cyc]):
            cols=[[q[(o+k)%len(q)] for k in range(K)] for q in pat for o in range(len(q))]
            M=np.vstack([np.array(cols).T,np.ones(len(cols))]); y=np.r_[p[:K],1]
            if np.abs(M @ lstsq(M,y,rcond=None)[0]-y).max()>1e-8: continue
            if linprog(np.zeros(len(cols)),A_eq=M,b_eq=y,method="highs").status==0: return True
    return False
for N in range(2,9):
    K=1
    while fits(N,K): K+=1
    print("N =",N,"states: chances right at most for k = 0 ..",K-2,"; paper: wrong at some k <=",N+3)
