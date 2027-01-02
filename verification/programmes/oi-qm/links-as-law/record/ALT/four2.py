# four cells per side = two blocks of two; plans: any block-1 plan, then a block-2 plan chosen by its result, or block 2 first
import numpy as np, sys, time, itertools
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=1j * X @ Z
P=[I,X,Z,Y];two=[np.kron(P[a],P[b]) for a in range(4) for b in range(4)];E=np.eye(4)
D=set()
for g in range(1,16):
    G=two[g];h=[k for k in range(1,16) if k!=g and np.allclose(G @ two[k],two[k] @ G)]
    op=[s*E for s in(1,-1)]+[s*two[k] for k in h for s in(1,-1)]
    for a in op:
        for b in op:
            O=(E+G)/2 @ a+(E-G)/2 @ b
            D.add(tuple(np.round([np.trace(O @ t).real/4 for t in two],6)))
V=np.array(sorted(D));VT=V.T
def one(w):
    R=V @ w                                  # functional of block 2 after weighting with v_i
    A=((w[0]+R)/2) @ VT;B=((w[0]-R)/2) @ VT
    t=A.max(1)+B.max(1);i=int(t.argmax())
    gp=V[A[i].argmax()];gm=V[B[i].argmax()]
    o=np.outer(V[i],gp-gm)/2;o[0]+=(gp+gm)/2
    return t[i],o
def best(w):
    a=one(w);b=one(w.T)
    return a[1] if a[0]>=b[0] else b[1].T
# climbing with kicks from the best plan so far
rng=np.random.default_rng(int(sys.argv[2]));t0=time.process_time()
def climb(a0,a1,sig):
    S=-1
    while 1:
        n0=lambda s:s*rng.normal(size=(16,16))
        b0=best(a0+a1+n0(sig));b1=best(a0-a1+n0(sig));a0=best(b0+b1+n0(1e-5));a1=best(b0-b1+n0(1e-5));sig=1e-5
        c=[float((p*q).sum()) for p,q in((a0,b0),(a0,b1),(a1,b0),(a1,b1))];n=c[0]+c[1]+c[2]-c[3]
        if n<=S+1e-9:return S,a0,a1,c
        S=n
cur=climb(best(rng.normal(size=(16,16))),best(rng.normal(size=(16,16))),1e-5);h={};pat=set();top=cur[0]
while time.process_time()-t0<float(sys.argv[1]):
    new=climb(cur[1],cur[2],10**rng.uniform(-1.6,-.4))
    k=round(new[0],4);h[k]=h.get(k,0)+1
    if new[0]>=2.49: pat.add(tuple(sorted(np.round(np.abs(new[3]),4))))
    if new[0]>=cur[0]-1e-9 or rng.random()<.03: cur=new
    top=max(top,new[0])
print("kicks",sum(h.values()),"largest",top,dict(sorted(h.items())[-8:]),"agreement patterns at 2.5:",sorted(pat))
