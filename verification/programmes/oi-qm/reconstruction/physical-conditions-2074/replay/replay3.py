# Coordinator's own recount for the direct theorem (A6): generators Z of a pair of d-balls allowed at first order.
# Z acts on (1+R^d)x(1+R^d). Conditions: (e_-a x e_c) Z (a x b) = 0, (e_c x e_-b) Z (a x b) = 0, total weight kept.
# Exact modulo a prime with rational points on the sphere, so each rank is a lower bound for the true rank;
# the generators listed in the proof give the matching upper bound.
import numpy as np, random
P=2147483629
def pt(d):
    while 1:
        v=[random.randrange(-6,7) for _ in range(d-1)]; n=sum(x*x for x in v); q=n+1
        w=[2*x for x in v]+[n-1]
        if q%P: i=pow(q,-1,P); return [x*i%P for x in w]
def rank(M):
    M=M.copy()%P; r=0
    for c in range(M.shape[1]):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]; M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,P)%P
        idx=np.nonzero(M[:,c])[0]; idx=idx[idx!=r]
        M[idx]=(M[idx]-(M[idx,c][:,None]*M[r][None,:])%P)%P
        r+=1
        if r==M.shape[0]: break
    return r
def kr(a,b): return np.array([x*y%P for x in a for y in b],dtype=np.int64)
random.seed(5)
for d,exp in ((2,7),(3,33),(4,96)):
    n=(d+1)**2; N=n*n; rows=[]
    for _ in range(int(1.2*N)):
        a,b,c=pt(d),pt(d),pt(d); s=kr([1]+a,[1]+b)
        f=kr([1]+[-x%P for x in a],[1]+c) if random.random()<.5 else kr([1]+c,[1]+[-x%P for x in b])
        rows.append((f[:,None]*s[None,:]%P).ravel())
    for k in range(n):                       # weight kept: component (1,1) of Z on basis vector k is 0
        r=np.zeros(N,dtype=np.int64); r[k]=1; rows.append(r)
    g=N-rank(np.array(rows)); j=d*(d-1)//2
    print('d',d,'first-order generators',g,'expected 2j+j^2+2jd =',2*j+j*j+2*j*d,'OK' if g==exp==2*j+j*j+2*j*d else 'FAIL')
# second order, exact integers: J_A x B_w and J_A x J_C on products, readings that vanish on the state
def E(d,i,k): M=np.zeros((d+1,d+1),dtype=int); M[i,k]=1; return M
def J(d,i,k): return E(d,i,k)-E(d,k,i)
def B(d,i): return E(d,0,i)+E(d,i,0)
def v(d,i,s=1): x=np.zeros(d+1,dtype=int); x[0]=1; x[i]=s; return x
for d in (3,4,5):
    Z=np.kron(J(d,1,2),B(d,3)); s=np.kron(v(d,1),v(d,1)); f=np.kron(v(d,1),v(d,1,-1)); q1=f@Z@Z@s; z1=(f@s,f@Z@s)
    Z=np.kron(J(d,1,2),J(d,1,2)); f=np.kron(v(d,1,-1),v(d,1)); q2=f@Z@Z@s; z2=(f@s,f@Z@s)
    print('d',d,'turn x boost second order',q1,'zeros',z1,'; turn x turn',q2,'zeros',z2)
# d=3: J_u x B_w +- B_u x J_w passes on all products with first-order zero (sampled), J_u x B_w alone fails
rng=np.random.default_rng(1); d=3
for name,Z in (('sum',np.kron(J(3,1,2),B(3,3))+np.kron(B(3,3),J(3,1,2))),('single',np.kron(J(3,1,2),B(3,3)))):
    m=9
    for _ in range(20000):
        a,b,c=[(lambda x:x/np.linalg.norm(x))(rng.normal(size=3)) for _ in range(3)]
        s=np.kron(np.r_[1,a],np.r_[1,b])
        for f in (np.kron(np.r_[1,-a],np.r_[1,c]),np.kron(np.r_[1,c],np.r_[1,-b])): m=min(m,f@Z@Z@s)
    print(name,'smallest second order (sampled) %.4f'%m)
