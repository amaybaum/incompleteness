# S with simple questions and adaptive plans, 2 cells per side: explicit example, non-adaptive control, independent check; then 3 cells per side by search
import numpy as np, itertools, random, sys, time
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=1j * X @ Z
P=[I,X,Z,Y];nm="1xpy"
def kron(*a):
    r=np.eye(1)
    for m in a: r=np.kron(r,m)
    return r
two=[kron(P[a],P[b]) for a in range(4) for b in range(4)]
lab=[nm[a]+nm[b] for a in range(4) for b in range(4)]
E=np.eye(4)
def build(adaptive):
    D={}
    for g in range(1,16):
        G=two[g];comm=[h for h in range(1,16) if h!=g and np.allclose(G @ two[h],two[h] @ G)]
        opts=[(s,0) for s in(1,-1)]+[(s,h) for h in comm for s in(1,-1)]
        for a in opts:
            for b in opts:
                if not adaptive and a[1] and b[1] and a[1]!=b[1]: continue
                O=(E+G)/2 @ (a[0]*two[a[1]])+(E-G)/2 @ (b[0]*two[b[1]])
                v=tuple(np.round([np.trace(O @ t).real/4 for t in two],6))
                D.setdefault(v,(g,a,b))
    return D
def bestS(V):
    G=V @ V.T;b=(0,)
    for i in range(len(V)):
        s=(G[i]+G).max(1)+(G[i]-G).max(1);j=int(s.argmax())
        if s[j]>b[0]+1e-9: b=(s[j],i,j,int((G[i]+G[j]).argmax()),int((G[i]-G[j]).argmax()))
    return b
for ad in(False,True):
    D=build(ad);K=list(D);V2=np.array(K);b=bestS(V2)
    print("results may decide the next question:",ad,"| questions",len(V2),"| largest S",b[0])
show=lambda t:f"ask {lab[t[0]]}; if + answer {'+-'[t[1][0]<0]}{lab[t[1][1]]}, if - answer {'+-'[t[2][0]<0]}{lab[t[2][1]]}"
for n,i in zip(("A0","A1","B0","B1"),b[1:]): print(" ",n,show(D[K[i]]))
# independent check: state vector of two shared pairs, projectors for each branch, joint chances
psi=np.zeros(16);
for k in range(4): psi[5*k]=.5
def outs(t,tr):
    M=[m.T if tr else m for m in two];g,a,bb=t;r=[np.zeros((4,4),complex)]*2
    for s,(sg,h) in((1,a),(-1,bb)):
        Q=(E+s*M[g])/2
        for o in(1,-1):
            f=Q @ (E+o*M[h])/2 if h else (Q if o==1 else 0*Q)
            k=0 if o*sg==1 else 1; r[k]=r[k]+f
    return r
S=0
for x,y in itertools.product((0,1),repeat=2):
    A=outs(D[K[b[1+x]]],0);B=outs(D[K[b[3+y]]],1)
    p=np.array([[(psi @ np.kron(A[i],B[j]) @ psi).real for j in(0,1)] for i in(0,1)])
    e=p[0,0]+p[1,1]-p[0,1]-p[1,0];S+=e*(-1 if x*y else 1)
    print("  settings",x,y,"chances",np.round(p,4).tolist(),"agreement",round(e,4),"sums",np.round(p.sum(1),3).tolist())
print("  S from chances",round(S,6))
sys.stdout.flush()
# three cells per side
T=[kron(two[a],P[c]) for a in range(16) for c in range(4)]
F=np.array([t.ravel() for t in T]);Id=np.eye(8)
idx=lambda M:(lambda c:(int(np.abs(c).argmax()),int(round(c[np.abs(c).argmax()].real))))(F.conj() @ M.ravel()/8)
z3=2; cl=[]
for g in range(1,64):
    U=lambda R:(Id-1j*T[R])/2**.5
    anti=lambda i,j:np.allclose(T[i] @ T[j],-T[j] @ T[i])
    W=Id;cur=g
    if cur!=z3 and not anti(cur,z3):
        r=next(r for r in range(1,64) if anti(r,cur) and anti(r,z3))
        W=U(r) @ W;cur=idx(W @ T[g] @ W.conj().T)[0]
    if cur!=z3: W=U(cur^z3) @ W
    i,sg=idx(W @ T[g] @ W.conj().T);assert i==z3 and abs(sg)==1
    if sg<0: W=T[1] @ W
    found=W
    pe=[];si=[]
    for t in T:                # preimage table: W^+ t W = s * T[i]
        i,s=idx(found.conj().T @ t @ found);pe.append(i);si.append(s)
    cl.append((pe,si))
pe=np.array([c[0] for c in cl]);si=np.array([c[1] for c in cl])
q0=np.arange(16)*4;qz=q0+2
def best(w):
    y=w[pe]*si                      # 63 x 64, functional in turned frame
    p=(y[:,q0]+y[:,qz])/2;m=(y[:,q0]-y[:,qz])/2
    A=p @ V2.T;B=m @ V2.T
    v=A.max(1)+B.max(1);k=int(v.argmax())
    a=V2[A[k].argmax()];b=V2[B[k].argmax()]
    o=np.zeros(64);u=np.zeros(64);u[q0]=(a+b)/2;u[qz]=(a-b)/2
    o[pe[k]]=u*si[k];return v[k],o
rng=np.random.default_rng(3);t0=time.process_time();hist={};top=0;runs=0
while time.process_time()-t0<float(sys.argv[1]):
    a0=best(rng.normal(size=64))[1];a1=best(rng.normal(size=64))[1];S=-1
    while 1:
        b0=best(a0+a1+1e-6*rng.normal(size=64))[1];b1=best(a0-a1+1e-6*rng.normal(size=64))[1]
        a0=best(b0+b1+1e-6*rng.normal(size=64))[1];a1=best(b0-b1+1e-6*rng.normal(size=64))[1]
        n=a0 @ b0+a0 @ b1+a1 @ b0-a1 @ b1
        if n<=S+1e-9:break
        S=n
    runs+=1;k=round(float(S),4);hist[k]=hist.get(k,0)+1
print("three cells per side, search runs",runs,"values reached",dict(sorted(hist.items())))
