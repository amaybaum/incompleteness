import itertools, math, numpy as np
from fractions import Fraction as Fr
# K1.3: 2 cells, count maps f with q(f(u)^f(v))=q(u^v), f arbitrary (not assumed bijective/affine): backtracking
def q(v): return ((v>>3)&(v>>2)&1)^((v>>1)&v&1)
Q=[q(v) for v in range(16)]
sols=[]
def bt(f):
    k=len(f)
    if k==16: sols.append(tuple(f)); return
    for y in range(16):
        if all(Q[f[j]^y]==Q[j^k] for j in range(k)): bt(f+[y])
bt([0])           # f(0)=0, times 16 translations
aff=sum(all(f[a^b]==f[a]^f[b] for a in range(16) for b in range(16)) for f in sols)
bij=sum(len(set(f))==16 for f in sols)
print("K1.3 maps preserving q of differences:",16*len(sols),"affine",16*aff,"bijective",16*bij)
# those f also preserve span q=0 under pullback (check V1 _|_ V0 pairing)
chi=np.array([[(-1)**bin(a&v).count('1') for v in range(16)] for a in range(16)])
def swp(a): return ((a>>1)&5)|((a&5)<<1)
qa=[q(a) for a in range(16)]
bad=0
for f in sols:
    M=chi[:,list(f)]@chi.T
    bad+= any(M[a,b]!=0 for a in range(16) for b in range(16) if qa[a]!=qa[b])
print("violations of both-span invariance:",bad)
# generation: local group + every nonlocal sol generates all (linear parts, order 72)
S=set(sols); H1=tuple(((v>>1)&4)|((v&4)<<1)|(v&3) for v in range(16)); SW=tuple(((v&3)<<2)|(v>>2) for v in range(16))
def gen(gs):
    G={tuple(range(16))}; fr=list(G)
    while fr:
        n=[]
        for g in fr:
            for h in gs:
                c=tuple(h[x] for x in g)
                if c not in G: G.add(c); n.append(c)
        fr=n
    return G
L=gen([H1,SW]); print("local linear",len(L),"generated sizes",{len(gen([H1,SW,t])) for t in S-L})
# K1.4 constant map and biased start
v=0; print("reset to 0 : image has y component", (-1)**(0), "(nonzero => exposed)")
# K1.10
def adv(N,p=Fr(1,3)): return 1-2*sum(math.comb(N,k)*p**k*(1-p)**(N-k) for k in range((N+1)//2,N+1))
for N in(13,15,17): print("readers",N,"CHSH",float(2*math.sqrt(2)*adv(N)**2))
# K1.5 1/3 decomposition
for t in np.linspace(0,math.pi/2,7):
    Sg,C=math.sin(t),math.cos(t); e=np.eye(3); x,y,z=e
    W=[(Sg/6,x,x),(Sg/6,-x,-x),(Sg/6,y,-y),(Sg/6,-y,y),((2-Sg+C)/6,z,z),((2-Sg-C)/6,-z,-z),((1-Sg)/6,z,-z),((1-Sg)/6,-z,z)]
    T=sum(w*np.outer(a,b) for w,a,b in W); A=sum(w*a for w,a,b in W); B=sum(w*b for w,a,b in W)
    ok=np.allclose(T,np.diag([Sg,-Sg,1])/3) and np.allclose(A,C*z/3) and np.allclose(B,C*z/3) and min(w for w,_,_ in W)>-1e-12 and abs(sum(w for w,_,_ in W)-1)<1e-12
    print("K1.5",round(t,2),ok,end=" ")
print()
# K1.6: max over angles (Lagrangian form 1): 2 az bz - perp >=... ; grid of dual inequality
r=math.sqrt(3); g=np.linspace(0,math.pi,1001); c,s=np.cos(g),np.sin(g)
print("K1.6 min of 2+2ab-|perp|..:",(2+2*np.outer(c,c)-np.outer(s,s)-r*(c[:,None]+c[None])).min())
# K1.6 counterexample to the wording: u->(u,u): x=y=1, joint u_i u_j not affine
# K1.7 ring and random generators; and driven two-state counterexample
rng=np.random.default_rng(1); worst=9
for _ in range(3000):
    n=rng.integers(3,7); G=rng.exponential(size=(n,n))**3; np.fill_diagonal(G,0); G-=np.diag(G.sum(1))
    for l in np.linalg.eigvals(G):
        if l.imag>1e-9: worst=min(worst,-l.real/l.imag/math.tan(math.pi/n))
print("K1.7 min ratio",worst)
# driven 2-state law: p'=-a(t)p+b(t)(1-p), target p=(1+0.5cos t)/2, a=1+... choose b=max(p',0)/(1-p), a=max(-p',0)/p
p=.75; dt=1e-4; err=0
for i in range(int(12/dt)):
    t=i*dt; P=(1+.5*math.cos(t))/2; d=-.25*math.sin(t); p+=dt*(-max(-d,0)/P*p+max(d,0)/(1-P)*(1-p)); err=max(err,abs(p-(1+.5*math.cos(t+dt))/2))
print("K1.7 driven two-state follows undamped cosine, err",err)
