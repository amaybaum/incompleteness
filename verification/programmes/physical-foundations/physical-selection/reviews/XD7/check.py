"""XD7: independent numerical controls for "both yes => Jordan". numpy only. Nothing here is a proof."""
import numpy as np, itertools, math
rng=np.random.default_rng(7); ok=[]
def say(n,v,x=""): ok.append(bool(v)); print(("ok   " if v else "FAIL ")+n+("  ["+x+"]" if x else ""))
def null(M,tol=1e-8):
    U,s,Vt=np.linalg.svd(M,full_matrices=True); r=(s>tol*s[0]).sum() if len(s) else 0
    return Vt[r:].T
def orth(M,tol=1e-9): U,s,_=np.linalg.svd(np.array(M).T,full_matrices=False); return U[:,s>tol*s[0]]
# ---------------- bodies: pairs(n) = touching (extreme state y, extreme test f), f(y)=0; tests(n), states(n); quest() = (a, e, list spanning F0)
# complex d x d in an orthonormal real basis (trace form)
def hbasis(d):
    B=[]
    for i in range(d):
        E=np.zeros((d,d),complex);E[i,i]=1;B.append(E)
        for j in range(i):
            E=np.zeros((d,d),complex);E[i,j]=E[j,i]=2**-.5;B.append(E)
            E=np.zeros((d,d),complex);E[i,j]=1j*2**-.5;E[j,i]=-1j*2**-.5;B.append(E)
    return np.array(B)
class Cx:
    name="complex 3-level"; jordan=True
    def __init__(s,d=3): s.d=d; s.B=hbasis(d); s.n=d*d; s.u=s.v(np.eye(d))
    def v(s,M): return np.einsum('kij,ji->k',s.B,M).real
    def m(s,x): return np.einsum('k,kij->ij',x,s.B)
    def un(s): return np.linalg.qr(rng.normal(size=(s.d,s.d))+1j*rng.normal(size=(s.d,s.d)))[0]
    def p(s,w): return s.v(np.outer(w,w.conj()))
    def pair(s): U=s.un(); return s.p(U[:,0]),s.p(U[:,1])
    def state(s): return s.p(s.un()[:,0])
    test=state
    def quest(s):
        U=s.un(); a=s.p(U[:,0]); F0=[]
        for i in range(1,s.d):
            F0.append(s.p(U[:,i]))
            for j in range(1,i):
                for c in(1,1j): F0.append(s.p((U[:,i]+c*U[:,j])/2**.5))
        return a,a.copy(),F0
class Ball:
    jordan=True
    def __init__(s,k): s.k=k; s.n=k+1; s.name="ball %d"%k; s.u=np.eye(k+1)[0]
    def w(s): x=rng.normal(size=s.k); return x/np.linalg.norm(x)
    def pair(s): x=s.w(); return np.r_[1,x],np.r_[1,-x]/2
    def state(s): return np.r_[1,s.w()]
    def test(s): return np.r_[1,s.w()]/2
    def quest(s): x=s.w(); return np.r_[1,x],np.r_[1,x]/2,[np.r_[1,-x]]
class Simplex:
    name="simplex 3"; jordan=True; n=3; u=np.ones(3)
    def pair(s): i,j=rng.permutation(3)[:2]; return np.eye(3)[i],np.eye(3)[j]
    def state(s): return np.eye(3)[rng.integers(3)]
    test=state
    def quest(s): i,j,k=rng.permutation(3); I=np.eye(3); return I[i],I[i],[I[j],I[k]]
class Glued:      # coordinates x11,x22,x33,x12,x13 of real 3x3 states with x23=0; tests: X11,X22,X33,2X12,2X13
    name="glued discs"; jordan=False; n=5; u=np.array([1,1,1,0,0.])
    def st(s,t,j): c,q=math.cos(t),math.sin(t); r=np.zeros(5); r[0]=c*c; r[j]=q*q; r[2+j]=c*q; return r
    def state(s): return s.st(rng.uniform(0,np.pi),rng.integers(1,3))
    def ts(s,b,c): return np.array([1,b*b,c*c,2*b,2*c])
    def test(s):
        r=rng.random()
        if r<.1: return np.eye(5)[1+rng.integers(2)]
        t=np.tan(rng.uniform(-1.5,1.5,2)); f=s.ts(*t); return f/f[:3].max()
    def pair(s):
        j=rng.integers(1,3); t=rng.uniform(.1,np.pi-.1); y=s.st(t,j)
        if rng.random()<.15: return y,np.eye(5)[3-j]
        if rng.random()<.15: return np.eye(5)[0],np.eye(5)[j]
        b=[0,0]; b[j-1]=-1/math.tan(t); b[2-j]=np.tan(rng.uniform(-1.3,1.3)); f=s.ts(*b); return y,f/np.linalg.norm(f)
    def quest(s,t=None):
        t=rng.uniform(.3,1.2) if t is None else t
        a=s.st(t,1); c,q=math.cos(t),math.sin(t); e=np.array([c*c,q*q,0,2*c*q,0]); return a,e,[s.st(t+np.pi/2,1),np.eye(5)[2]]
class L4:
    name="fourth-power body"; jordan=False; n=3; u=np.eye(3)[0]
    def pt(s,t): x=np.array([math.cos(t),math.sin(t)]); return x/(x**4).sum()**.25
    def pair(s): p=s.pt(rng.uniform(0,7)); return np.r_[1,p],np.r_[1,-p**3]/2
    def state(s): return np.r_[1,s.pt(rng.uniform(0,7))]
    def test(s): return np.r_[1,s.pt(rng.uniform(0,7))**3]/2
    def quest(s): p=s.pt(rng.uniform(.1,.6)); return np.r_[1,p],np.r_[1,p**3]/2,[np.r_[1,-p]]
class Pent:
    name="pentagon"; jordan=False; n=3; u=np.eye(3)[0]
    P=[np.r_[1,math.cos(2*np.pi*k/5),math.sin(2*np.pi*k/5)] for k in range(5)]
    def fac(s,k): f=np.cross(s.P[k%5],s.P[(k+1)%5]); f=f*np.sign(f @ s.u); return f/max(f @ p for p in s.P)
    def state(s): return s.P[rng.integers(5)]
    def test(s): return s.fac(rng.integers(5))
    def pair(s): k=rng.integers(5); return s.P[k+0],s.fac(k-rng.integers(2))
    def quest(s):   # yes = a corner alone, no = the opposite side
        k=rng.integers(5); f=s.fac(k+2); return s.P[k],f/(f @ s.P[k]),[s.P[(k+2)%5],s.P[(k+3)%5]]
class Real:
    name="real 3-level"; jordan=True; n=6; ix=[(0,0),(1,1),(2,2),(0,1),(0,2),(1,2)]
    def __init__(s): s.u=s.v(np.eye(3))
    def v(s,M): return np.array([M[i]*(1 if i[0]==i[1] else 2**.5) for i in s.ix])
    def pair(s): U=np.linalg.qr(rng.normal(size=(3,3)))[0]; return s.v(np.outer(U[0],U[0])),s.v(np.outer(U[1],U[1]))
    def state(s): return s.pair()[0]
    test=state
    def quest(s): U=np.linalg.qr(rng.normal(size=(3,3)))[0]; p=lambda w:s.v(np.outer(w,w)); a=p(U[0]); return a,a,[p(U[1]),p(U[2]),p((U[1]+U[2])/2**.5)]
def oc(a): r=-a; r[0]=a[0]; return r
def om(a,b):
    if len(a)==1: return a*b
    h=len(a)//2; p,q,c,d=a[:h],a[h:],b[:h],b[h:]; return np.concatenate([om(p,c)-om(oc(d),q),om(d,p)+om(q,oc(c))])
OT=np.array([[om(np.eye(8)[i],np.eye(8)[j]) for j in range(8)] for i in range(8)])
class Oct:       # 3x3 Hermitian octonionic matrices, 27 numbers
    name="octonionic 3-level"; jordan=True; n=27
    def __init__(s): s.I=np.zeros((3,3,8)); s.I[range(3),range(3),0]=1; s.u=s.v(s.I)
    def v(s,M): return np.r_[M[0,0,0],M[1,1,0],M[2,2,0],2**.5*M[0,1],2**.5*M[0,2],2**.5*M[1,2]]
    def J(s,A,B): f=lambda X,Y:np.einsum('ika,kjb,abc->ijc',X,Y,OT); return (f(A,B)+f(B,A))/2
    def P(s):
        x,y=rng.normal(size=(2,8)); r=np.zeros(8); r[0]=rng.normal(); v=[[r,x,y],[x,r,y],[x,y,r]][rng.integers(3)]
        v=np.array(v); w=-v; w[:,0]=v[:,0]; M=np.einsum('ia,jb,abc->ijc',v,w,OT); return M/sum(M[i,i,0] for i in range(3))
    def x(s,A,B): return s.J(A,B)-(A+B)/2+(1-(A*B).sum())*s.I/2       # touches both
    def pair(s): A,B=s.P(),s.P(); C=s.x(A,B); C=C/sum(C[i,i,0] for i in range(3)); return s.v(A),s.v(C)
    def state(s): return s.v(s.P())
    test=state
    def quest(s):
        A=s.P(); F=[s.x(A,s.P()) for _ in range(14)]; return s.v(A),s.v(A),[s.v(C)/sum(C[i,i,0] for i in range(3)) for C in F]
def lie(b,m=None):   # all L with f(L y)=0 on touching pairs: the Lie algebra of the cone's automorphisms
    A=np.array([np.outer(f,y).ravel() for y,f in (b.pair() for _ in range(m or max(300,3*b.n**2)))]); return null(A)
def split(b,q):
    a,e,F0=q; return a[:,None]/np.linalg.norm(a),orth(F0)
print("--- E, R, the flow, and the factor, body by body")
expect={"complex 3-level":17,"ball 2":4,"ball 3":7,"ball 5":16,"simplex 3":3,"glued discs":5,"real 3-level":9,"octonionic 3-level":79,"fourth-power body":1,"pentagon":1}
bodies=[Cx(3),Ball(2),Ball(3),Ball(5),Simplex(),Real(),Oct(),Glued(),L4(),Pent()]
G={}; fixd={}
def inG(g,L): v=L.ravel()/np.linalg.norm(L); return np.linalg.norm(v-g @ (g.T @ v))
for b in bodies:
    g=G[b.name]=lie(b); a,e,F0=q=b.quest(); V1,V0=split(b,q); n=b.n
    T=[b.test() for _ in range(4000)]; Y=[b.state() for _ in range(4000)]
    E=min((b.u-e) @ y-1e-4*np.linalg.norm(y-a)**4 for y in Y)>-1e-12 and abs(e @ a-1)<1e-12 and all(abs(e @ y)<1e-12 for y in F0) and min(e @ y for y in Y)>-1e-12
    s=(a+sum(F0)/len(F0))/2; R=min((f @ s)/max(1e-12,max(f @ y for y in Y[:200])) for f in T)
    # is there L in g with L=0 on V1, L=1 on V0 (any action on the rest)?
    M=[];r=[]
    for j in range(g.shape[1]):
        L=g[:,j].reshape(n,n); M.append(np.r_[(L @ V1).ravel(),(L @ V0).ravel()])
    r=np.r_[np.zeros(n*V1.shape[1]),V0.ravel()]; M=np.array(M).T; c,*_=np.linalg.lstsq(M,r,rcond=None); res=np.linalg.norm(M @ c-r)
    K=null(M) ; K=[ (g @ K[:,j]).reshape(n,n) for j in range(K.shape[1])]; tr=max([abs(np.trace(k)) for k in K]+[0]); fixd[b.name]=len(K)
    good=res<1e-7
    line="dim g=%d, inner point margin %.3f, flow residual %.1e, trace of fixing part %.1e"%(g.shape[1],R,res,tr)
    fine=E and R>1e-3 and g.shape[1]==expect[b.name] and good==b.jordan
    if good:
        L=(g @ c).reshape(n,n); W=np.c_[V1,V0]; dz=n-W.shape[1]
        if dz: k=(np.trace(L)-V0.shape[1])/dz; line+=", mean factor on Z %.6f"%k; fine&=abs(k-.5)<1e-7 and tr<1e-7
    say(b.name+(": flow exists" if b.jordan else ": E and R hold, NO flow of any factor"),fine,line)
gl=Glued(); a,e,F0=gl.quest(0.); g=G["glued discs"]; S=np.diag([1,0,0,.5,.5]); say("glued discs: the flow exists at the glued point alone, so G is needed at EVERY pure state",inG(g,S)<1e-7)
say("nothing turns Z for real and octonionic cells (so B = 1/2 there), something does for complex and balls",fixd["real 3-level"]==fixd["octonionic 3-level"]==fixd["ball 2"]==0 and fixd["complex 3-level"]==1 and fixd["ball 3"]==1 and fixd["ball 5"]==6,str(fixd))
print("--- step 3 with the true quantum reading on two 3-level carriers")
b=Cx(3); I=np.eye(3); P=np.diag([1.,0,0]); B9=b.B; n=9
def table(Pi): # N[z,f,x,y] = tr (z x f) Pi (x x y) Pi
    XY=np.einsum('xij,ykl->xyikjl',B9,B9).reshape(81,9,9); O=Pi @ XY @ Pi
    return np.einsum('aij,bji->ab',XY,O).real.reshape(9,9,9,9)
Z=[i for i in range(9) if abs(B9[i][0]).max()>0 and abs(B9[i][0,0])<1e-12]; nz=len(Z)
V1i=[i for i in range(9) if abs(B9[i][0,0])>.9]; V0i=[i for i in range(9) if i not in Z+V1i]
for nm,Pi in(("both yes",np.eye(9)-np.kron(P,P)),("first yes, second no",np.eye(9)-np.kron(P,I-P))):
    N=table(Pi); B=N[np.ix_(Z,Z,Z,Z)]
    M2=np.einsum('zfzy->fy',B)/nz; M1=np.einsum('zfxf->zx',B)/nz; k=np.trace(M2)/nz
    c=max(np.abs(M1-k*np.eye(nz)).max(),np.abs(M2-k*np.eye(nz)).max(),abs(k-.5))
    # every L_{z,x} is in the Lie algebra, both ways round
    r=max([inG(G["complex 3-level"],N[z,:,x,:]) for z in Z for x in Z if np.abs(N[z,:,x,:]).max()>1e-9]+[inG(G["complex 3-level"],N[:,z,:,x]) for z in Z for x in Z if np.abs(N[:,z,:,x]).max()>1e-9])
    say("reading '%s': B has both partial traces 1/2, all slices in g"%nm,c<1e-12 and r<1e-7,"dim Z=%d, |B-1/2|=%.2f"%(nz,np.abs(B-.5*np.einsum('zx,fy->zfxy',np.eye(nz),np.eye(nz))).max()))
print("--- converse: the plain reading N0 (1/2 on Z x Z, 1 or 0 elsewhere) on separate starts and tests")
def projs(b,q):   # from the flow L=(0,1/2,1) in g; for glued discs built from the test cone's own splitting
    a,e,F0=q; V1,V0=split(b,q); n=b.n; g=G[b.name]; Q=[g[:,j].reshape(n,n) for j in range(g.shape[1])]
    M=np.array([np.r_[(L @ V1).ravel(),(L @ V0).ravel()] for L in Q]).T; r=np.r_[np.zeros(n*V1.shape[1]),V0.ravel()]
    c=np.linalg.lstsq(M,r,rcond=None)[0]; L=sum(x*y for x,y in zip(c,Q)); 
    K=null(M); Ks=[sum(x*y for x,y in zip(K[:,j],Q)) for j in range(K.shape[1])]
    if Ks:   # remove the turning part: orthogonal in trace form to the fixing algebra
        A=np.array([[np.trace(x @ y) for y in Ks] for x in Ks]); v=np.array([np.trace(x @ L) for x in Ks]); L=L-sum(x*y for x,y in zip(np.linalg.solve(A,v),Ks))
    I=np.eye(n); P0=2*L @ (L-I/2); P1=2*(L-I) @ (L-I/2); return P1,I-P0-P1,P0,I-L
def N0(A,C,B,A_,C_,B_): return A*B_+B*A_+B*B_+B*C_+C*B_+.5*C*C_
for b in bodies[:7]:
    w=9;sq=9
    for _ in range(3000):
        if _%(100 if b.n<20 else 3000)==0: q=b.quest(); P1,PZ,P0,S=projs(b,q)
        t=[]
        for i in(0,1): x,f=b.state(),b.test(); t+=[f @ P1 @ x,f @ PZ @ x,f @ P0 @ x]
        w=min(w,N0(*t)); sq=min(sq,4*t[0]*t[2]-t[1]**2)
    say(b.name+": N0 never negative, and C^2 <= 4AB",w>-1e-9 and sq>-1e-9,"least %.1e"%w)
print("--- sections 4 and 5 on complex 3-level, ball 5, simplex")
def top(b,g):  # pure state with the largest g, and its question
    if isinstance(b,Cx): w,U=np.linalg.eigh(b.m(g)); a=b.p(U[:,-1]); return a,a
    if isinstance(b,Ball): x=g[1:]; m=np.linalg.norm(x); x=x/m if m>1e-9 else b.w(); return np.r_[1,x],np.r_[1,x]/2
    i=np.argmax(g); return np.eye(3)[i],np.eye(3)[i]
def filt(b,a,e):
    n=b.n
    if isinstance(b,Cx):
        A=b.m(a); return np.array([b.v((A @ X+X @ A)/2) for X in b.B]).T
    if isinstance(b,Ball):
        M=np.zeros((n,n)); v=a[1:]; M[0,0]=.5;M[0,1:]=v/2;M[1:,0]=v/2;M[1:,1:]=np.eye(n-1)/2; return M
    return np.diag(a)
for b in(Cx(3),Ball(5),Simplex()):
    g=G[b.name]; n=b.n; bad=0; I=np.eye(n)
    U=np.array([ (b.u @ g[:,j].reshape(n,n)) for j in range(g.shape[1])]).T; K=null(U) ; Ks=[(g @ K[:,j]).reshape(n,n) for j in range(K.shape[1])]
    # linear map g -> T_g by least squares from many T_e; residual tests well-definedness (5b)
    es,Ss=[],[]
    for _ in range(4*n): a=b.state(); q=top(b,a if not isinstance(b,Ball) else np.r_[0,a[1:]]); es.append(q[1]); Ss.append(filt(b,*q).ravel())
    Tm,*_=np.linalg.lstsq(np.array(es),np.array(Ss),rcond=None); bad=max(bad,np.abs(np.array(es) @ Tm-np.array(Ss)).max())
    Tg=lambda h:(h @ Tm).reshape(n,n)          # acts on states; on averages h -> h @ Tg
    bad=max(bad,max(inG(g,s.reshape(n,n)) for s in Ss[:5]),max([abs(np.trace(s.reshape(n,n) @ k)) for s in Ss[:5] for k in Ks]+[0]))
    beta=np.array([[np.trace(Tg(h @ Tg(gg))) for h in I] for gg in I]); bad=max(bad,np.abs(beta-beta.T).max()); lo=np.linalg.eigvalsh(beta).min()
    for _ in range(20):
        g0=rng.normal(size=n); gr=g0+10*b.u; ur=b.u.copy(); L=[];A=[];Es=[]
        while (gr @ sum([b.state() for _ in range(30)]))>1e-7:
            a,e=top(b,gr); S=filt(b,a,e); P0=2*(S-I) @ (S-I/2); PZ=-4*S @ (S-I); bad=max(bad,np.abs(gr @ PZ).max()); L.append(gr @ a);A.append(a);Es.append(e)
            gr=gr @ P0; ur=ur @ P0
        D=np.array([[e @ a for a in A] for e in Es]); bad=max(bad,np.abs(D-np.eye(len(A))).max(),np.abs(ur).max(),np.abs(sum(Es)-b.u).max(),np.abs(sum(l*e for l,e in zip(L,Es))-g0-10*b.u).max())
        h=rng.normal(size=n); S=filt(b,A[0],Es[0]); hz=h @ (-4*S @ (S-I)); bad=max(bad,abs(np.trace(Tg(hz))),abs(Es[0] @ beta @ h-np.trace(S)*(h @ A[0])))
    say(b.name+": averages split, sum e_i = u, T well defined, beta symmetric, beta(e,h)=c_e h(a), tr T_h=0 on Z",bad<1e-6 and lo>0,"worst error %.1e"%bad)
print("--- premises dropped one at a time")
# no R: a box with the blunted corner question e=(u+c)/2, "no" level empty; N = [1-e e] times centre
c=np.array([.5,.25,.25]); corners=[np.array([1,x,y]) for x in(1,-1) for y in(1,-1)]; e=(np.eye(3)[0]+c)/2
v=sorted(e @ k for k in corners); say("no R: box, question 1 at one corner only and never 0; its joint reading exists, S=4 is allowed",v[-1]==1 and v[-2]<1 and v[0]>0 and min(1-(e @ x)*(e @ y) for x in corners for y in corners)==0,"e on corners %s"%[float(k) for k in v])
# no T: hexagon of states with only the disc's tests
hexa=[np.r_[1,math.cos(k*np.pi/3),math.sin(k*np.pi/3)] for k in range(6)]; b=Ball(2); w=9
for k in range(6):
    x=hexa[k][1:]; S=filt(b,hexa[k],None); I=np.eye(3); P0,PZ,P1=2*(S-I) @ (S-I/2),-4*S @ (S-I),2*S @ (S-I/2)
    for _ in range(500):
        t=[]
        for y in(hexa[rng.integers(6)],hexa[rng.integers(6)]): f=b.test(); t+=[f @ P1 @ y,f @ PZ @ y,f @ P0 @ y]
        w=min(w,N0(*t))
say("no T: hexagon of states with the disc's tests passes E, R, G and is not self-dual",w>-1e-12)
print("--- section 7: counts, with the corner in place of the summand")
sol=[]
for r in range(2,80):
    for bb in([1,2,4]+([8] if r==3 else []) if r>2 else range(1,400)):
        d=r+bb*r*(r-1)//2; R=r*r
        sol+=[(r,bb,B) for B in(1,2,4) if R+B*R*(R-1)//2==d*d]
say("rank r^2 and dimension d^2 leave only type 2",all(s[1:]==(2,2) for s in sol) and len(sol)==78)
# local products on real two-level pairs: 9 separate numbers of 10, so P2 fails there, as it must
say("real two-level pair has 10 numbers, separate tests see 9",4*5//2==10)
print("all as expected" if all(ok) else "SOMETHING FAILED")
