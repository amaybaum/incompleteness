import numpy as np, itertools
rng=np.random.default_rng(1)
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);J=np.array([[0,-1.],[1,0]]) # J=-iY, real
s={'1':I,'x':X,'z':Z,'y':J}
kr=lambda *a:np.kron(np.kron(a[0],a[1]),a[2])
# ---- K2.37: extra coordinates generated (complex Paulis)
Y=1j*J;cs={'1':I+0j,'x':X+0j,'z':Z+0j,'y':Y}
def closure(Hs):
    vis={a+b for a in'1xz' for b in'1xz'}|set();S=set(vis)
    while 1:
        new=set()
        for H in Hs+['y1','1y']:
            h=np.kron(cs[H[0]],cs[H[1]])
            for q in S:
                m=np.kron(cs[q[0]],cs[q[1]]);c=h@m-m@h
                for a in cs:
                    for b in cs:
                        if abs(np.trace(c@np.kron(cs[a],cs[b])))>1e-9:new.add(a+b)
        if new<=S:break
        S|=new
    return sorted(S-vis)
print("K2.37 extra for yy:",closure(['yy'])," K2.38 extra for yx,xy:",closure(['yx','xy']))
# ---- spare cell: chain 1-3-2 with contact yy (plus y-rotations), then READ cell 3 in the plane
def U(H,t):
    w,v=np.linalg.eigh(H);return v@np.diag(np.exp(-1j*t*w))@v.conj().T
K=lambda a,b,c:np.kron(np.kron(cs[a],cs[b]),cs[c])   # order 1,3,2
psi=np.kron(np.kron([1,0],[1,0]),[1,0]).astype(complex)
def cz(p): # contact + local turns about y
    H=K(*p); return H
psi=U(K('y','y','1')+K('1','y','y'),np.pi/4)@psi
best=0
for k in range(24):
    th=k*np.pi/12;R=np.cos(th)*Z+np.sin(th)*X
    P=np.kron(np.kron(I,(I+R)/2),I);f=P@psi;n=np.vdot(f,f).real
    M=np.array([[np.vdot(f,K(a,'1',b)@f).real/n for b in'xz'] for a in'xz'])
    sv=np.linalg.svd(M)[1];S=2*np.hypot(*sv)
    if S>best+1e-9:best=S;info=(k,n,M.round(3).tolist())
print("K2.37 with spare cell read in plane: max CHSH",best,info)
# ---- K2.39
lab=[a+b+c for a in'1xyz' for b in'1xyz' for c in'1xyz' if (a+b+c).count('y')%2==0]
P=np.array([kr(*(s[c] for c in q))*(-1 if q.count('y')==2 else 1) for q in lab])  # real symmetric
assert len(lab)==36
def adm(O): return np.einsum('aij,jk,bkl,il->ab',P,O,P,O,optimize=True)/8
def rot(i,j):  # random SO(4) or a special generator turn on cells i<j
    if rng.random()<.6:
        G=[('y','x'),('x','y'),('y','z'),('z','y')][rng.integers(4)];g=np.kron(s[G[0]],s[G[1]]);t=rng.choice([1,2,3])*np.pi/4*rng.choice([.5,1])
        L=rng.normal(size=2);O=np.cos(t)*np.eye(4)+np.sin(t)*g
    else:
        O=np.linalg.qr(rng.normal(size=(4,4)))[0]
        if np.linalg.det(O)<0:O[:,0]*=-1
    O=O.reshape(2,2,2,2);k=3-i-j;T=np.zeros((2,)*6)
    for a,b,c,d,e in itertools.product((0,1),repeat=5):
        o=[0]*3;p=[0]*3;o[i],o[j],p[i],p[j]=a,b,c,d;o[k]=p[k]=e;T[tuple(o+p)]=O[a,b,c,d]
    return T.reshape(8,8)
pairs=[(0,1),(0,2),(1,2)]
laws={p:[adm(rot(*p)) for _ in range(40)] for p in pairs}
def sg(p,e): # signs on Y_ik.v_j (e0) and Y_jk.v_i (e1)
    i,j=p;k=3-i-j;d=np.ones(36)
    for n,q in enumerate(lab):
        if q[k]=='y' and q[i]=='y' and q[j] in'xz':d[n]*=e[0]
        if q[k]=='y' and q[j]=='y' and q[i] in'xz':d[n]*=e[1]
    return d
def vec(t): return {'1':1,'x':np.sin(t),'z':np.cos(t),'y':0}
def prod(ts):return np.array([np.prod([vec(t)[c] for t,c in zip(ts,q)]) for q in lab])
g=np.arange(12)*np.pi/6
E=np.array([prod(t) for t in itertools.product(g,repeat=3)])
V0=np.array([prod(t) for t in itertools.product(g[::2],repeat=3)][:216]).T
res=[]
for e in itertools.product((1,-1),repeat=6):
    D={p:sg(p,e[2*n:2*n+2]) for n,p in enumerate(pairs)};mn=9
    for tr in range(60 if e!=(1,)*6 else 200):
        V=V0
        for st in range(4):
            p=pairs[rng.integers(3)];M=laws[p][rng.integers(40)];d=D[p];V=(d[:,None]*M*d)@V
            if st: mn=min(mn,(E[::3]@V[:,::4]).min()/8)
        if mn<-.01 and e!=(1,)*6:break
    res.append((mn,e))
q=[m for m,e in res if e==(1,)*6][0];o=[m for m,e in res if e!=(1,)*6]
print("K2.39 choices",len(res),"quantum min",q,"negative among other 63:",sum(m<-1e-6 for m in o),"weakest",max(o))
