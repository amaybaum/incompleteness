import numpy as np, itertools
# (1)
P=np.array(list(itertools.product((-1,0,1),repeat=3))); ks=np.linspace(.1,3.1,13)
def rules():
    # polynomials as coefficient vectors; traces: a+d, dets: ad-bc
    A=P[:,None]+P[None]; ad=np.array([[np.convolve(p,q) for q in P] for p in P]).reshape(-1,5); tr=A.reshape(-1,3)
    ub=np.unique(ad,axis=0); u=np.unique(np.concatenate([tr,ad],1),axis=0)
    for bc in ub: yield np.concatenate([u[:,:3],u[:,3:]-bc],1)
S=np.unique(np.concatenate(list(rules())),axis=0)
def lam(S,k):
    t=S[:,:3]@np.exp(1j*k*np.arange(-1,2)); d=S[:,3:]@np.exp(1j*k*np.arange(-2,3)); r=np.sqrt(t*t/4-d+0j); return np.stack([t/2+r,t/2-r],1)
ok=np.ones(len(S),bool)
for k in ks: ok&=(abs(lam(S,k))<1+1e-7).all(1)
G=S[ok]; bad=0
def test(G):
    k1,k2=.0123,.0217; good=np.ones(len(G),bool)
    for k in (k1,k2,1.2345):
        l=lam(G,k)**24; g=np.zeros(l.shape,bool)
        for s in range(-48,49): g|=abs(l-np.exp(1j*k*s))<1e-6
        good&=(g|(abs(lam(G,k))<1e-9)).all(1)
    return good
print("trace/det classes",len(S),"without growth",len(G),"pure shifts",test(G).sum(),"control",test(np.array([[.5,0,.5,0,0,1,0,0]])))
# (2)
def scan(M,n=24):
    C,p,e=[np.array(v,float) for v in zip(*M)]; g=np.arange(n)*2*np.pi/n; K=np.stack(np.meshgrid(g,g,g,indexing='ij'),-1).reshape(-1,3)
    q=np.concatenate([e[:,None],p],1); ph=np.exp(1j*K@C.T); A=np.concatenate([ph[:,:,None]*q[None],-np.broadcast_to(q,(len(K),)+q.shape)],2)
    s=np.linalg.svd(np.einsum('kai,kaj->kij',A.conj(),A),compute_uv=False); nul=(s<1e-9).sum(1); return [(tuple(np.round(K[i]/np.pi,2).tolist()),int(nul[i])) for i in np.nonzero(nul)[0]]
st=lambda m:[c for c in itertools.product((-1,0,1),repeat=3) if sum(x*x for x in c)==m]
A=[(c,c,1) for c in st(1)];B=[(c,c,2) for c in st(2)];D=[(c,c,3) for c in st(3)];C2=[(tuple(2*x for x in c),tuple(2*x for x in c),4) for c in st(1)];Wt=[((0,0,0),c,1.5) for c in st(1)]
for n,M in (("law 3",A+B),("+body diagonals",A+B+D),("+double steps",A+B+C2),("+waiting carriers",A+B+Wt)): print(n,scan(M))
# (3)
for dbl in (0,1):
    c=[(1,0),(-1,0),(0,1),(0,-1),(1,1),(1,-1),(-1,1),(-1,-1)]+([(2,0),(-2,0),(0,2),(0,-2)] if dbl else []); c=np.array(c); e=(c**2).sum(1); b=len(c); N=1<<b
    bits=(np.arange(N)[:,None]>>np.arange(b))&1; E=bits@e; Q=bits@c; key=(E*64+Q[:,0]+32)*64+Q[:,1]+32; r=np.random.default_rng(3); tab=np.empty(N,int); tab[np.lexsort((r.random(N),key))]=np.lexsort((r.random(N),key))
    print("double steps",dbl,"additive cell numbers kept",b-np.linalg.matrix_rank(bits[tab]-bits),end=" ")
    L=64; x=np.arange(L)[:,None]; s=np.zeros((L,L),int); z=.3/.7
    for i in range(b): f=z**e[i]*np.exp(.5*c[i,0]*(-1.)**x); s|=(r.random((L,L))<f/(1+f))*(1<<i)
    out=[]
    for t in range(201):
        if t in (0,1,5,20,200): out.append((t,int((Q[s][...,0]*(-1)**(x+t)).sum()),int(E[s].sum()),Q[s].reshape(-1,2).sum(0).tolist()))
        q=tab[s]; s=np.zeros_like(s)
        for i in range(b): s|=np.roll(q&(1<<i),tuple(c[i]),(0,1))
    print("(t, staggered P_x, E, P):",out)
