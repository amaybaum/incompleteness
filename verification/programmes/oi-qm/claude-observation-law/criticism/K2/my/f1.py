import numpy as np, itertools, time
rng=np.random.default_rng(1)
# ---- W1: diameter and support, d=2
for q in (2,3,4,6):
    L=200;x0=np.zeros((L,L),int);x1=x0.copy();x1[100,100]=1;x0[101,100]=q-1
    out=[]
    for t in range(1,82):
        x0,x1=x1,(sum(np.roll(x1,s,a) for s in(1,-1) for a in(0,1))-x0)%q
        nz=np.argwhere((x0!=0)|(x1!=0)); out.append((t,int((nz.max(0)-nz.min(0)).max()),len(nz)))
    print('W1 q',q,[o for o in out if o[0] in(1,2,4,8,9,16,27,32,64,81)])
# ---- W3: ranks mod p, random symmetric / nonsymmetric A; "learn" also with unknown rest
def rk(M,p):
    M=M.copy()%p;r=0
    for c in range(M.shape[1]):
        k=[i for i in range(r,M.shape[0]) if M[i,c]]
        if not k: continue
        M[[r,k[0]]]=M[[k[0],r]];M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        for i in range(M.shape[0]):
            if i!=r and M[i,c]: M[i]=(M[i]-M[i,c]*M[r])%p
        r+=1
        if r==M.shape[0]:break
    return r
for sym in(1,0):
    bad=badm=badlayer=n=0
    for _ in range(300):
        p=int(rng.choice([2,3,5]));N=6
        A=rng.integers(0,p,(N,N))*(rng.random((N,N))<.5)
        if sym:A=np.triu(A)+np.triu(A,1).T
        M=np.block([[A,-np.eye(N,dtype=int)],[np.eye(N,dtype=int),np.zeros((N,N),int)]])%p
        P=np.eye(2*N,dtype=int)
        for _ in range(int(rng.integers(1,8))):P=P@M%p
        s=rng.permutation(N);a,b=rng.integers(1,4,2);R=s[:a];T=s[a:a+b]
        f=lambda S:np.r_[S,S+N]
        rest=lambda S:np.setdiff1d(np.arange(2*N),f(S))
        n+=1
        bad+=rk(P[np.ix_(f(R),f(T))],p)!=rk(P[np.ix_(f(T),f(R))],p)
        i1=2*a-rk(P[np.ix_(f(R),rest(T))],p);i2=2*b-rk(P[np.ix_(f(T),rest(R))],p)
        badm+=i1!=i2
        badlayer+=rk(P[np.ix_(R,f(T))],p)!=rk(P[np.ix_(f(T),R)],p)
    print('W3 sym',sym,'n',n,'block rank unequal',bad,'mutual info unequal',badm,'one-layer reader unequal',badlayer)
# ---- W5: mean-field dispersion, collision fraction f
d=2;Cm=np.full((4,4),1/2)-np.kron(np.eye(2),np.array([[0,1],[1,0]]))
def ev(kx,ky,f):
    D=np.diag(np.exp(-1j*np.array([kx,-kx,ky,-ky])))
    return np.linalg.eigvals(D@(f*Cm+(1-f)*np.eye(4)))
for f in(1,.5,.25):
  for k,name in(((.05,0),'axis'),((.05/2**.5,)*2,'diag')):
    w=ev(*k,f);print('W5 f',f,name,[(round(float(np.angle(z))/.05,4),round(float(-np.log(abs(z)))/.05**2,4)) for z in w])
