"""XE1: independent checks of E1 (quantum universality). numpy only, < 30 s."""
import numpy as np, itertools as I, time
from fractions import Fraction as F
from math import comb, pi, sqrt
t0=time.time(); g=np.random.default_rng(11); bad=0
def ok(n,c,v=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+n,v)
def poly(n,ph=0):
    t=2*pi*np.arange(n)/n+ph; c=t+pi/n; return np.c_[np.cos(t),np.sin(t)]/np.cos(pi/n),-np.c_[np.cos(c),np.sin(c)]
def pr(a,b): return np.concatenate([a,b,np.outer(a,b).ravel()])
# ---- Theorem 5: moments of the matched vectors, without splitting the pair space
def proof(mu,E,VE,nu,X,lA,mu2,E2,VE2,nu2,X2,lB):
    W=[(m*k,pr(e,f),pr(lA*e,lB*f)) for m,e in zip(mu,E) for k,f in zip(mu2,E2)]
    Z=[(m*k,pr(x,y)) for m,x in zip(nu,X) for k,y in zip(nu2,X2)]
    mw=sum(m*w for m,w,v in W); C=[w@v for m,w,v in W]
    A=sum(m*np.outer(v,v) for m,w,v in W); B=sum(m*np.outer(z,z) for m,z in Z)
    return abs(mw).max(),abs(A-B).max(),min(C),max(C)
for n,m in ((3,3),(4,4),(5,3),(6,5)):
    (V,E),(U,H)=poly(n),poly(m,.3); a,b=1/np.cos(pi/n),1/np.cos(pi/m); u,w=np.ones(n)/n,np.ones(m)/m
    r=proof(u,E,E,u,V,a,w,H,H,w,U,b); ok(f'T5 polygons {n},{m}: shifts cancel, moments match, C=(1+A)(1+B)-1',max(r[:2])<1e-12 and abs(r[2]-r[3])<1e-12 and abs(r[2]-((1+a)*(1+b)-1))<1e-12,f'{r[2]:.4f}')
def ratio(L,c,c2,Ws,Zs):  # largest inner copy, smallest outer copy of the ellipsoid L^T(ball)
    inn=((1+Ws@c)/np.linalg.norm(Ws@L.T,axis=1)).min(); return np.inf if inn<=0 else np.linalg.norm((Zs-c2)@np.linalg.inv(L),axis=1).max()/inn
for n,m in ((3,4),(5,5)):
    (V,E),(U,H)=poly(n),poly(m); a,b=1/np.cos(pi/n),1/np.cos(pi/m); D=(1+a)*(1+b)-1
    Ws=np.array([pr(e,f) for e in E for f in H]); Zs=np.array([pr(x,y) for x in V for y in U]); L=np.eye(8); c=np.zeros(8); d=np.zeros(8); best=ratio(L,c,d,Ws,Zs); s=.3
    for k in range(9000):
        q=(L+s*g.normal(size=(8,8))*(g.random((8,8))<.3),c+s*.3*g.normal(size=8),d+s*.3*g.normal(size=8)); r=ratio(*q,Ws,Zs)
        if r<best: L,c,d=q;best=r
        elif k%60==59: s=max(s*.93,1e-4)
    ok(f'T5 {n},{m}: free search (all ellipsoids, free centres) never beats the bound',D-1e-9<=best<D*1.12,f'{best:.4f} >= {D:.4f}')
# ---- no symmetry, common centre: irregular hexagon, contact weights exist
def hexa(p):
    V=np.array(p+[(-x,-y) for x,y in p]); E=[]
    for i in range(6): E.append(-np.linalg.solve(np.array([V[i],V[(i+1)%6]]),np.ones(2)))
    return V,np.array(E)
def fit(V,E):
    def f(q): P=np.array([[np.exp(q[0]),q[1]],[q[1],(1+q[1]**2)*np.exp(-q[0])]]); return ((V@P)*V).sum(1).max()*((E @ np.linalg.inv(P))*E).sum(1).max()
    q=np.zeros(2);h=.5;b=f(q)
    while h>1e-11:
        hit=False
        for t in np.linspace(0,2*pi,24,endpoint=False):
            r=q+h*np.array([np.cos(t),np.sin(t)]);v=f(r)
            if v<b: q,b,hit=r,v,True
        if not hit:h*=.6
    P=np.array([[np.exp(q[0]),q[1]],[q[1],(1+q[1]**2)*np.exp(-q[0])]]); L=np.linalg.cholesky(P); X,W=V@L,E @ np.linalg.inv(L).T
    s=np.linalg.norm(W,axis=1).max(); X,W=X*s,W/s; l=np.linalg.norm(X,axis=1).max()
    X=X[np.linalg.norm(X,axis=1)>l-1e-6]; W=W[np.linalg.norm(W,axis=1)>1-1e-6]
    M=np.array([[1.*(i<len(W)),1.*(i>=len(W)),z[0]*z[0]-z[1]*z[1],2*z[0]*z[1]] for i,z in enumerate(np.r_[W,-X/l])]).T
    M[2:,len(W):]*=-1; y=np.linalg.pinv(M)@np.array([1,1,0,0]); return l,W,y[:len(W)],X,y[len(W):],abs(M@y-[1,1,0,0]).max()
h1,h2=fit(*hexa([(1,0),(.9,.7),(-.1,1.2)])),fit(*hexa([(1,.1),(.5,.9),(-.6,.8)]))
r=proof(h1[2],h1[1],0,h1[4],h1[3],h1[0],h2[2],h2[1],0,h2[4],h2[3],h2[0])
ok('T5+ irregular hexagons (only point reflection): weights exist, same bound',min(h1[2].min(),h1[4].min(),h2[2].min(),h2[4].min())>-1e-9 and max(h1[5],h2[5],r[0],r[1])<1e-4 and abs(r[2]-((1+h1[0])*(1+h2[0])-1))<1e-4,f'{h1[0]:.4f} {h2[0]:.4f} -> {r[2]:.4f}, residue {max(h1[5],h2[5],r[1]):.1e}')
# ---- Theorem 2: order of limits; three sides; quantum start
def box(N,m,runs=1):
    G,H=g.normal(size=(N,m)),g.normal(size=(N,m)); n=lambda A:A/abs(A).sum(0); G,H=n(G),n(H)
    return abs(np.outer(G[:,0],H[:,0]+H[:,1])+np.outer(G[:,1],H[:,0]-H[:,1])).sum()
ok('T2 few numbers, many questions: pi/sqrt2',abs(box(2500,2)-pi/sqrt(2))<.03)
G,H=g.normal(size=(6,6)),g.normal(size=(6,6)); A,B=np.linalg.inv(G),np.linalg.inv(H); e=[(G@A)[:,k] for k in(0,1)]; f=[(H@B)[:,k] for k in(0,1)]
ok('T2 as many numbers as questions: S=4 again',abs(abs(np.outer(e[0],f[0]+f[1])+np.outer(e[1],f[0]-f[1])).sum()-4)<1e-9)
z=g.normal(size=(3,60000,2)); top=0
def mer(an):
    a=[z[k,:,0] for k in range(3)]; b=[np.cos(t)*z[k,:,0]+np.sin(t)*z[k,:,1] for k,t in enumerate(an)]
    return (pi/2)**1.5*abs(a[0]*a[1]*b[2]+a[0]*b[1]*a[2]+b[0]*a[1]*a[2]-b[0]*b[1]*b[2]).mean()
v=[mer(np.arccos(g.uniform(-1,1,3))) for _ in range(500)]; o=mer([pi/2]*3)
ok('T2 three sides: 500 random settings stay below right angles (pi/2)^2',max(v)<=o+.02 and abs(o-pi*pi/4)<.05,f'{max(v):.3f} {o:.3f}')
C=np.sign(g.normal(size=(2500,2500))); G,H=[g.normal(size=(2500,2)) for _ in(0,1)]; G/=abs(G).sum(0); H/=abs(H).sum(0)
k=G.T@C@H; ok('T2 a table fixed before the weights shows nothing: S near 0',abs(k).sum()<.02,f'{abs(k).sum():.4f}')
X,Y,Z=np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]); gam=[np.kron(X,np.eye(2)),np.kron(Y,np.eye(2)),np.kron(Z,X),np.kron(Z,Y),np.kron(Z,Z)]
S=[]
for _ in range(20):
    q=[np.linalg.qr(g.normal(size=(5,2)))[0] for _ in(0,1)]; A,B=[[sum(c*M for c,M in zip(k[:,j],gam)) for j in(0,1)] for k in q]
    S.append(np.linalg.eigvalsh(np.kron(A[0],B[0]+B[1])+np.kron(A[1],B[0]-B[1]))[-1])
ok('Quantum start with five exclusive questions, random planes: S=2sqrt2 always',max(abs(np.array(S)-2*sqrt(2)))<1e-9)
# ---- (ii) hidden influence between the sides
S2=[(E[0]+E[1]+E[2]-E[3]) for E in I.product((1,-1),repeat=4)]; tabs=set(); leak=0
for f in I.product((1,-1),repeat=2):
    for h in I.product((1,-1),repeat=4):                      # a=r f(x), b=r h(x,y): one hidden bit x -> B, shared dice r
        tabs.add(tuple(f[x]*h[2*x+y] for x in(0,1) for y in(0,1)))
        leak=max(leak,max(abs(sum(r*h[2*x+y] for r in(1,-1))) for x in(0,1) for y in(0,1)))
ok('H1 one hidden bit + shared dice: all 16 sign tables, no visible signal, S=4',len(tabs)==16 and leak==0 and max(S2)==4)
maj=lambda p,n:sum(comb(n,k)*p**k*(1-p)**(n-k) for k in range((n+1)//2,n+1))
d=[float(2*maj(F(1,2)+F(1,100),n)-1) for n in (1,9,81,729)]
ok('H2 a visible remainder of 2% grows under grouping by majority',all(1.8<d[i+1]/d[i]<3.6 for i in range(3)),' '.join(f'{x:.3f}' for x in d))
def own(E,n):  # exact: agreement of the two majorities, n copies with agreement E, even chances
    t=F(0);p=(1+F(E))/2
    for k in range(n+1):           # k agreeing copies; signs of a free
        w=comb(n,k)*p**k*(1-p)**(n-k)
        for i in range(k+1):
            for j in range(n-k+1):
                A=2*(i+j)-n; B=(2*i-k)-(2*j-(n-k)); t+=w*F(comb(k,i)*comb(n-k,j),2**n)*(1 if A*B>0 else -1)
    return t
seq=[]
for E in (F(1),F(9,10),F(707,1000)):
    x=E
    for _ in range(6): x=F(own(x,3)).limit_denominator(10**9)
    seq.append(float(4*x))
ok('H3 each side reads majorities of 3, six steps: 4 stays, all else falls through 2sqrt2',seq[0]==4 and seq[1]<2 and seq[2]<seq[1],' '.join(f'{x:.3f}' for x in seq))
# ---- (ii) hidden permutations, slow drift: amplitudes as deviations from even chances
P=[]
for p in I.permutations(range(4)):
    for s in I.product((1,-1),repeat=4): P.append((np.eye(4)[list(p)]*np.array(s)[:,None]))
J=np.array([[0,-1],[1,0]]);O=np.zeros((2,2));Id=np.eye(2); bl=lambda a,b:np.block([[a,O],[O,b]])
in_=lambda M:any(np.array_equal(M,Q) for Q in P)
ok('H4 the parts (J,0),(0,J),(1,0) are averages of signed permutations',all(in_(bl(*k)) for k in ((J,Id),(J,-Id),(Id,J),(-Id,J),(Id,Id),(Id,-Id))))
def spread(eta):
    e=.002; K=.3*bl(J,O)+.2*bl(O,J)+eta*bl(Id,O); T=(1-e)*np.eye(4)+e*K; M=np.linalg.matrix_power(T,40000); return np.linalg.norm(M[:2,:2])/np.linalg.norm(M[2:,2:])
r=[spread(x) for x in (0,.02,.1)]; ok('H5 two levels: sizes keep their ratio only for a tuned law',abs(r[0]-1)<.02 and r[1]>4 and r[2]>1000,' '.join(f'{x:.2g}' for x in r))
cnt=[0,0]
for _ in range(500):
    for i,dm in enumerate((2,4)):
        A=g.normal(size=(dm,dm));A=A-A.T; B=g.normal(size=(dm,dm)); K=A+.1*(B+B.T); w=np.linalg.eigvals(K).real; cnt[i]+=int(np.ptp(w)<1e-9)
ok('H6 small random disturbance: one turning pair survives, two never do',cnt[0]>400 and cnt[1]==0,cnt)
# ---- (iii) weak contacts with fresh neighbours
def con(D,eps,t,p,order):
    n=round(t/eps**order); R=np.eye(D);
    def rot(a): R=np.eye(D);R[:2,:2]=[[np.cos(a),-np.sin(a)],[np.sin(a),np.cos(a)]];return R
    M=np.linalg.matrix_power(p*rot(eps)+(1-p)*rot(-eps),n); return M,rot((2*p-1)*n*eps)
for D in (2,3,5):
    e1=[np.linalg.norm(np.subtract(*con(D,x,1,.8,1))) for x in (.1,.01,.001)]
    M,_=con(D,.01,3,.5,2); ok(f'C1 ball with {D} numbers: weak contacts give a pure turn (error ~ strength), later a lasting record',e1[0]/e1[1]>8 and e1[1]/e1[2]>8 and e1[2]<1e-3 and abs(np.linalg.norm(M[:2,:2],2)-np.exp(-1.5))<1e-3)
print('time %.0f s'%(time.time()-t0)); print('all as expected' if not bad else f'{bad} FAILED')
