"""CX: hidden partner beside other bodies; the even sign and the third body; two heaps on three bodies; dilution of tables."""
import numpy as np, itertools as I, random
rng=np.random.default_rng(5); random.seed(5)
P={0:np.eye(2,dtype=complex),1:np.array([[0,1],[1,0]],complex),2:np.array([[0,-1j],[1j,0]]),3:np.diag([1,-1]).astype(complex)}
def kr(*a):
    r=np.eye(1)
    for x in a: r=np.kron(r,x)
    return r
# ---- 1. hidden partner. A state is made of couples that hold a quaternion matrix Q = A + B j (pair A, B of complex 4x4 matrices) and a complex matrix on the rest.
# As complex 8x8 matrix: [[A,B],[-conj B, conj A]]; Q >= 0 as quaternion matrix iff this is >= 0.
big=lambda A,B:np.block([[A,B],[-B.conj(),A.conj()]])
K0,K1=np.eye(4)[:,0],np.eye(4)[:,3]; K2,K3=np.eye(4)[:,1],np.eye(4)[:,2]
def alt(u,v,s):   # projector on (u + s v j)/sqrt2 : A = (uu+vv)/2, B part from u (s v j)^* and (s v j) u^*
    A=(np.outer(u,u)+np.outer(v,v))/2; B=s*(-np.outer(u,v)+np.outer(v,u))/2; return A.astype(complex),B.astype(complex)
Js=[alt(K0,K1,1),alt(K0,K1,-1),alt(K2,K3,1),alt(K2,K3,-1)]
for A,B in Js: M=big(A,B); assert np.allclose(M @ M,M) and np.allclose(M,M.conj().T)
assert np.allclose(sum(big(*j) for j in Js),np.eye(8))
def retr(j,Q): return np.trace(big(*j) @ big(*Q)).real/2
def embed(ops,n):  # dict body->2x2
    return kr(*[ops.get(b,P[0]) for b in range(n)])
def ptr_pair(R,bodies,a,b):   # move a,b to the front
    n=len(bodies); ia,ib=bodies.index(a),bodies.index(b); o=[ia,ib]+[i for i in range(n) if i not in(ia,ib)]
    T=R.reshape((2,)*(2*n)).transpose(o+[n+i for i in o]).reshape(2**n,2**n); return T,[bodies[i] for i in o]
class S:
    "couples: dict (a,b)->(A,B); rest: list of bodies and complex matrix. Shadow: the ordinary quantum state of all bodies"
    def __init__(s,n): s.n=n; s.c={}; s.b=list(range(n)); v=[random.choice([1,2,3]) for _ in range(n)]; s.R=kr(*[(P[0]+P[x])/2 for x in v])
    def dissolve(s,a,keep=None):
        for p in list(s.c):
            if a in p and p!=keep: A,_=s.c.pop(p); s.R=np.kron(s.R,A); s.b+=list(p)
    def shadow(s):
        M=s.R; b=list(s.b)
        for p,(A,_) in s.c.items(): M=np.kron(M,A); b+=list(p)
        n=s.n; o=[b.index(i) for i in range(n)]; return M.reshape((2,)*(2*n)).transpose(o+[n+i for i in o]).reshape(2**n,2**n)
    def one(s,a,Kr):
        for p in s.c:
            if a in p:
                A,B=s.c[p]; k=np.kron(Kr,P[0]) if p[0]==a else np.kron(P[0],Kr); s.c[p]=(k @ A @ k.conj().T,k @ B @ k.T); return
        k=kr(*[Kr if x==a else P[0] for x in s.b]); s.R=k @ s.R @ k.conj().T
    def two(s,a,b,Kr):
        for p in s.c:
            if set(p)=={a,b}:
                k=Kr if p==(a,b) else SW @ Kr @ SW; A,B=s.c[p]; s.c[p]=(k @ A @ k.conj().T,k @ B @ k.T); return
        s.dissolve(a); s.dissolve(b); T,o=ptr_pair(s.R,s.b,a,b); k=np.kron(Kr,np.eye(2**(len(o)-2))); s.R,s.b=k @ T @ k.conj().T,o
    def J(s,a,b):   # chances, then a random answer
        for p in s.c:
            if set(p)=={a,b}:
                Q=s.c[p]; Q=Q if p==(a,b) else (SW @ Q[0] @ SW,SW @ Q[1] @ SW); ch=[retr(j,Q) for j in Js]; break
        else: p=None; s.dissolve(a); s.dissolve(b); T,o=ptr_pair(s.R,s.b,a,b); d=len(T)//4; ch=[np.trace(np.kron(j[0],np.eye(d)) @ T).real for j in Js]
        t=sum(ch); i=random.choices(range(4),[max(x,0) for x in ch])[0]
        if p: s.c.pop(p)
        else:
            U=(np.kron(Js[i][0],np.eye(d)) @ T).reshape(4,d,4,d); s.R=np.einsum('iaib->ab',U)/ch[i]; s.b=o[2:]
        s.c[(a,b)]=Js[i]; return ch,i
SW=np.eye(4)[[0,2,1,3]]
def unit(n): 
    q,r=np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))); return q
least=1; err=0; njoint=0; used=0
for run in range(400):
    n=random.choice((3,4)); s=S(n); sh=s.shadow()
    for step in range(10):
        a,b=random.sample(range(n),2); w=random.random()
        if w<.2: U=unit(2); s.one(a,U); k=embed({a:U},n); sh=k @ sh @ k.conj().T
        elif w<.35:
            l=random.choice((1,2,3)); pr=[(P[0]+e*P[l])/2 for e in (1,-1)]; c=[np.trace(embed({a:x},n) @ sh).real for x in pr]; i=random.choices((0,1),[max(x,0) for x in c])[0]
            s.one(a,pr[i]); k=embed({a:pr[i]},n); sh=k @ sh @ k/c[i]
            t=np.trace(s.shadow()).real; err=max(err,abs(t-c[i])); 
            hit=[p for p in s.c if a in p]
            if hit: s.c[hit[0]]=tuple(x/t for x in s.c[hit[0]])
            else: s.R=s.R/t
        elif w<.6:
            U=unit(4) if random.random()<.5 else sum(x*np.kron(P[m],P[m]) for x,m in zip((1,1j),(0,random.choice((1,2,3)))))/2**.5
            s.two(a,b,U); T,o=ptr_pair(sh,list(range(n)),a,b); k=np.kron(U,np.eye(2**(n-2))); T=k @ T @ k.conj().T; inv=[o.index(i) for i in range(n)]; sh=T.reshape((2,)*(2*n)).transpose(inv+[n+i for i in inv]).reshape(2**n,2**n)
        else:
            was=any(set(p)=={a,b} for p in s.c); ch,i=s.J(a,b); njoint+=1; used+=was; least=min(least,*ch); err=max(err,abs(sum(ch)-1))
            T,o=ptr_pair(sh,list(range(n)),a,b); d=2**(n-2); q=[np.trace(np.kron(j[0],np.eye(d)) @ T).real for j in Js]
            if not was: err=max(err,max(abs(x-y) for x,y in zip(q,ch)))
            sh=s.shadow()                                   # J's answer picks the run; its table is the couple's part A beside the sorted rest
        err=max(err,np.abs(sh-s.shadow()).max()); least=min(least,np.linalg.eigvalsh(sh).min(),*[np.linalg.eigvalsh(big(*Q)).min() for Q in s.c.values()] or [1])
print(f"1. hidden partner, 400 random plans on 3 or 4 bodies, {njoint} uses of J ({used} on a couple with a j-part): least chance {least:.1e}; greatest error against the sum 1 and against quantum tables {err:.1e}")
def undone():
    s=S(3); s.J(0,1); c0,_=S.J.__get__(s)(0,1) if False else (None,None); p=(0,1); Q=s.c[p]; before=[retr(j,Q) for j in Js]; U=unit(4); s.two(0,2,U); s.two(0,2,U.conj().T); ch,_=s.J(0,1); return before,ch
b,c=undone(); print("   J repeated at once:",np.round(b,3),"; after a contact of body 1 with a third body that is undone at once:",np.round(c,3),"- an undone contact isn't nothing here")
# ---- 2. even sign and third body
X,Y,Z=P[1],P[2],P[3]
def rd(rho,i,j,s):
    M=(np.eye(8)+s*embed({i:Z,j:Z},3))/2; return M @ rho @ M
plus=kr(*[(P[0]+X)/2]*3); rho=rd(rd(plus,0,1,1),1,2,1); rho/=np.trace(rho).real
def avg(R,h): return np.trace(R @ embed({i:P[x] for i,x in enumerate(h)},3)).real
def signed(h,flip): return (-1)**sum(h[i]==2 for i in flip)   # Y renamed on the bodies in flip
def leastfull(flip,g,pairs):
    m=1
    for (i,j) in pairs:
        k=3-i-j
        for l in (1,2,3):
            for t in (1,-1):
                for x,y in I.product((1,-1),repeat=2):
                    v=0
                    for u in (0,1):
                        for c,w in ((0,1),(1,x),(2,y),(3,g[i,j]*x*y)):
                            h=[0]*3; h[i]=h[j]=c; h[k]=l*u; v+=w*(t if u else 1)*signed(h,flip)*avg(rho,h)
                    m=min(m,v/8)
    return round(m,6)
o=dict.fromkeys([(0,1),(1,2),(0,2)],-1); print("2. X sure on three bodies, ZZ12, ZZ23. Least chance of a full comparison beside the third answer. All pairs odd:",leastfull([],o,list(o)))
e={(0,1):1,(1,2):1,(0,2):1}; print("   12 and 23 even (Y renamed on body 2): pairs 12, 23 only:",leastfull([1],e,[(0,1),(1,2)]),"; 13 read with the odd sign:",leastfull([1],{**e,(0,2):-1},[(0,2)]),"; 13 read with the even sign:",leastfull([1],e,[(0,2)]))
# ---- 3. two heaps, three bodies, every one of the 512 contents (so every spread)
C=list(I.product((1,-1),repeat=3)); half=lambda c,a:tuple(v if i==a else -v for i,v in enumerate(c))
def cmp(w,i,j,a):   # fresh helper: answer = product of the two letters; coin decides on a common half turn about that letter
    r={}
    for (c,n),p in w.items():
        for k in (0,1):
            d=list(c)
            if k: d[i],d[j]=half(d[i],a),half(d[j],a)
            key=(tuple(d),n+(c[i][a]*c[j][a],)); r[key]=r.get(key,0)+p/2
    return r
def turnq(w): return {((((c[0][1],-c[0][0],c[0][2]),)+c[1:]),n):p for (c,n),p in w.items()}
def singles(w,q): 
    t={}
    for (c,n),p in w.items(): k=tuple(c[i][q[i]] for i in range(3))+n; t[k]=t.get(k,0)+p
    return t
ok=dict.fromkeys(['sum rule inside a full comparison, all orders, beside third answer','gentle to XX,YY,ZZ of the pair','gentle to Z,Z beside third','repeatable inside a full comparison','quarter turn'],True); prod=set()
for c in I.product(C,repeat=3):
    w={(c,()):1.}
    for i,j in ((0,1),(0,2),(1,2)):
        k=3-i-j; want=tuple(c[i][a]*c[j][a] for a in range(3))
        r=cmp(w,i,j,2); ok['gentle to Z,Z beside third']&=all({x[:3]:0 for x in singles(r,q)}.keys()=={tuple(c[b][q[b]] for b in range(3)):0}.keys() for q in [tuple(2 if b!=k else a for b in range(3)) for a in range(3)])
        for o_ in I.permutations(range(3)):
            f=w; g=r
            for a in o_: f=cmp(f,i,j,a); g=cmp(g,i,j,a)
            res={n for (_,n) in f}; ok['sum rule inside a full comparison, all orders, beside third answer']&=res=={tuple(want[a] for a in o_)} and {d[k] for (d,_) in f}=={c[k]}
            rg={n for (_,n) in g}; ok['gentle to XX,YY,ZZ of the pair']&={n[1:] for n in rg}==res; ok['repeatable inside a full comparison']&=all(n[0]==n[1+o_.index(2)] for n in rg)
        prod.add(want[0]*want[1]*want[2])
    ok['quarter turn']&=all(next(iter(singles(turnq(w),q)))[0]==(c[0][1],-c[0][0],c[0][2])[q[0]] for q in I.product(range(3),repeat=3))
print("3. two heaps, each of 512 contents:",ok,"; products that occur:",prod,"; X sure on three, products of 12 that occur:",{int(np.prod(a)*np.prod(b)) for a in C for b in C if a[0]==b[0]==1})
# ---- 4. dilution needs no property of links: any table T (|T_h| <= 1) diluted 1:62 is a mixture of settled unlinked bodies
H=[h for h in I.product(range(4),repeat=3) if any(h)]; T={h:random.uniform(-1,1) for h in H}; mix=dict.fromkeys(H,0.)
for h in H:       # U_h: letters h, all settled sign patterns, weight (1 + T_h * product)/2^n
    on=[i for i in range(3) if h[i]]
    for sg in I.product((1,-1),repeat=len(on)):
        wt=(1+T[h]*np.prod(sg))/2**len(on)
        for g in H:
            if all(g[i] in (0,h[i]) for i in range(3)): mix[g]+=wt*np.prod([sg[on.index(i)] for i in range(3) if g[i]])/63
print("4. table of 1 part anything + 62 parts fair = even mixture of 63 settled unlinked mixtures, for a random table: greatest difference",f"{max(abs(mix[h]-T[h]/63) for h in H):.1e}")
