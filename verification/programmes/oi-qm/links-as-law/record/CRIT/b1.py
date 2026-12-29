import numpy as np, itertools, random
random.seed(6); R2=2**.5
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]]);P=dict(I=I,X=X,Y=Y,Z=Z)
def op(q):
    m=np.eye(1)
    for c in q: m=np.kron(m,P[c])
    return m
def g(m): return (max(0,3-2*R2*m)**.5-1)**2
for k in range(1,8): print('k',k,'bound %.5f'%(2*R2-min(g(j*2.**(1-k)) for j in range(-2**(k-1),2**(k-1)+1))/R2))
def rq(n):
    while 1:
        q=''.join(random.choice('IXYZ') for _ in range(n))
        if set(q)!={'I'}: return q
def plan(n,h,k):      # n halves, h blank helpers; adaptive, spoiling allowed; returns observable on halves, leaves
    N=n+h; e=np.zeros((2**h,1)); e[0]=1; V=np.kron(np.eye(2**n),e); leaves=[]
    def go(M,d):
        if d==0 or random.random()<.1: leaves.append((V.T @ (M.conj().T @ M) @ V,random.choice((1,-1)))); return
        o=op(rq(N))
        for s in(1,-1):
            Q=(np.eye(2**N)+s*o)/2 @ M
            if abs(Q @ V).max()>1e-12: go(Q,d-1)
    go(np.eye(2**N),k); return sum(s*E for E,s in leaves),leaves
def simple(n):        # random simple state by asking
    v=np.random.default_rng(random.randrange(10**9)).normal(size=2**n)+0j
    for _ in range(6*n):
        w=v+random.choice((1,-1))*op(rq(n)) @ v
        if np.linalg.norm(w)>1e-9*np.linalg.norm(v): v=w/np.linalg.norm(w)
    return v
def is_simple(v,n): return sum(abs(abs((v.conj() @ op(q) @ v))-1)<1e-7 for q in map(''.join,itertools.product('IXYZ',repeat=n)))==2**n
bad=[0]*5; mx={}; cnt=0; tested=0; nonproj=0
for tr in range(1500):
    n=2;h=random.choice((0,0,1)); k=random.choice((1,2,3)); D=4
    a0,L=plan(n,h,k); a1,_=plan(n,h,4); b0,_=plan(n,h,4); b1,_=plan(n,h,4)
    ip=lambda A,B: np.trace(A.conj().T @ B).real/D
    S=ip(b0,a0+a1)+ip(b1,a0-a1); r0=b0-(a0+a1)/R2; r1=b1-(a0-a1)/R2; f=(ip(r0,r0)+ip(r1,r1))/R2
    proj=all(abs(m @ m-np.eye(D)).max()<1e-9 for m in(a0,a1,b0,b1)); nonproj+=not proj
    bad[0]+= 2*R2-S < f-1e-9; bad[1]+= proj and abs(2*R2-S-f)>1e-9
    for E,_ in L:                        # leaf = 2^-j times projector
        t=np.trace(E @ E).real/np.trace(E).real; bad[2]+= abs(E @ E-t*E).max()>1e-9 or abs(np.log2(t)-round(np.log2(t)))>1e-9
    v=simple(n)
    if is_simple(v,n): tested+=1; m=(v.conj() @ a0 @ v).real*2**(k-1); bad[3]+=abs(m-round(m))>1e-7
    bad[4]+= S>2*R2-min(g(j*2.**(1-k)) for j in range(-2**(k-1),2**(k-1)+1))/R2+1e-9
    mx[k]=max(mx.get(k,0),S)
print('plans 1500, with spoiling/helper effects',nonproj,'| wrong: inequality',bad[0],'equality for sharp ones',bad[1],'leaf form',bad[2],'means (of',tested,'states)',bad[3],'bound',bad[4],'| largest S seen',mx)
# control: a question halfway between x and p breaks the means
H=(op('XI')+op('ZI'))/R2; v=np.array([1,0,0,0]); print('CONTROL halfway question, mean',(v @ H@v).real)
# ALT's plan, partner side transposed
p=lambda q,s:(np.eye(4)+s*op(q))/2
A0=p('IZ',1) @ op('ZI')+p('IZ',-1) @ op('XI'); A1=p('IX',1) @ op('ZI')+p('IX',-1) @ op('XI')
best=0
for s1,s2,s3 in itertools.product((1,-1),repeat=3):
  for u,w in((('ZX','ZZ')),('XZ','ZZ'),('XZ','XX'),('ZX','XX')):
    B1=p('YY',s1) @ (s2*op(u))+p('YY',-s1) @ (s3*op(w)); t=lambda A,B: np.trace(A @ B.T).real/4
    if abs(B1 @ B1-np.eye(4)).max()<1e-9:
        E=(t(A0,A0.T),t(A0,B1),t(A1,A0.T),t(A1,B1)); S=E[0]+E[1]+E[2]-E[3]
        if S>best: best=S; print("ALT's form",E,'S',S)
# agreeing pair: numerical maximum over vectors
r=np.random.default_rng(1); u=r.normal(size=(3,200000,3)); u/=np.linalg.norm(u,axis=2,keepdims=True); d=lambda a,b:(a*b).sum(1)
print('agreeing A0,B0: largest of 200000',(1+d(u[0],u[1])+d(u[0],u[2])-d(u[1],u[2])).max())
