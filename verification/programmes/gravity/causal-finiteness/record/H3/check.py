"""Re-checks the computed statements of REPORT.md (H3).  About 15 s."""
import numpy as np, itertools, math, time
T0=time.time(); ok=True
def say(name, cond, info=""):
    global ok; ok&=bool(cond); print(("ok   " if cond else "FAIL ")+name, info, flush=True)

def rank(M,p):
    M=np.array(M,dtype=np.int64)%p; r=0
    for c in range(M.shape[1]):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]
        if i!=r: M[[r,i]]=M[[i,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]
        M[o]=(M[o]-np.outer(M[o,c],M[r]))%p
        r+=1
        if r==M.shape[0]: break
    return r

# --- 1. linear rule, box a x b x L, outside 0: contents <-> two-face records of L ticks; inflow of L ticks <-> contents
def box_adj(a,b,L):
    idx={s:i for i,s in enumerate(itertools.product(range(a),range(b),range(L)))}
    A=np.zeros((len(idx),)*2,dtype=np.int64)
    for s,i in idx.items():
        for d in range(3):
            for e in (1,-1):
                n=list(s); n[d]+=e; j=idx.get(tuple(n))
                if j is not None: A[i,j]=1
    return A,idx
for a,b,L in ((2,3,4),(3,3,2),(2,2,6)):
    A,idx=box_adj(a,b,L); n=len(A); I=np.eye(n,dtype=np.int64)
    f0=[idx[x,y,0] for x in range(a) for y in range(b)]; f1=[idx[x,y,L-1] for x in range(a) for y in range(b)]
    for p in (2,3,5):
        def reach(T):       # rows of face records at times 0..T-1 as functions of (x0,x1)
            X=[np.hstack([I,0*I]),np.hstack([0*I,I])]
            while len(X)<T: X.append((A@X[-1]-X[-2])%p)
            return np.vstack([X[t][f0+f1] for t in range(T)])
        r=[rank(reach(T),p) for T in range(1,L+1)]
        # inflow: faces driven at times 1..L, content at L, L+1
        U=[0*I,I]                      # response after s ticks
        while len(U)<L+2: U.append((A@U[-1]-U[-2])%p)
        W=np.vstack([np.hstack([U[T-t][:,f0+f1] if T>=t else 0*U[0][:,f0+f1] for t in range(1,L+1)]) for T in (L,L+1)])
        say(f"1 box {a}x{b}x{L} mod {p}: records of T ticks carry 2abT symbols, T<=L; inflow of L ticks reaches all",
            r==[2*a*b*T for T in range(1,L+1)] and rank(W,p)==2*n, f"{r} of {2*n}")
# control: the rounded rule does not have this property (one-dimensional box, outside 0)
def rec(q,L,ticks,f):
    N=q**(2*L); c=np.arange(N); s=np.stack([(c//q**i)%q for i in range(2*L)],1)
    old,new=s[:,:L],s[:,L:]; code=np.zeros(N,dtype=np.uint64); H=np.uint64(1099511628211)
    for t in range(ticks):
        code=(code*H+old[:,0].astype(np.uint64))*H+old[:,-1].astype(np.uint64)+np.uint64(7)
        P=np.pad(new,((0,0),(1,1))); old,new=new,(f(P[:,2:]+P[:,:-2])-old)%q
    return len(np.unique(code)),N
a=rec(4,4,4,lambda m:m); b=rec(4,4,4,lambda m:(m+1)//3); b2=rec(4,4,40,lambda m:(m+1)//3)
say("1c control 1-D, q=4, L=4: linear tells all contents apart in 4 ticks, rounded does not, even in 40",a[0]==a[1] and b[0]<b[1] and b2[0]<b2[1],f"{a} {b} {b2}")

# --- 2. one-tick capacity of a surface: cells, not links
dirs=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
for R2 in (6,14,21,30):
    m=int(R2**.5)+1; V={s for s in itertools.product(range(-m,m+1),repeat=3) if sum(x*x for x in s)<=R2}
    links=[(s,tuple(x+y for x,y in zip(s,d))) for s in V for d in dirs]; links=[l for l in links if l[1] not in V]
    inn=sorted({l[0] for l in links}); out=sorted({l[1] for l in links}); M=np.zeros((len(inn),len(out)),dtype=int)
    for u,v in links: M[inn.index(u),out.index(v)]=1
    rk=[rank(M,p) for p in (2,3)]
    say(f"2 ball r^2={R2}: rank of the one-tick inflow = inner surface cells",rk==[len(inn)]*2,f"inner {len(inn)} outer {len(out)} links {len(links)} rank {rk}")
R=90; g=np.arange(-R-1,R+2); X,Y,Z=np.meshgrid(g,g,g,indexing='ij'); B=(X*X+Y*Y+Z*Z<=R*R+1)
inn=np.zeros_like(B); lk=0
for ax in range(3):
    for s in (1,-1):
        o=B&~np.roll(B,s,ax); inn|=o; lk+=o.sum()
c=3*math.sqrt(2)/math.pi*math.atan(1/math.sqrt(2)); area=4*math.pi*(R*R+1)
t=(np.arange(2000)+.5)/1000-1; I=(1/(1+t[:,None]**2+t[None,:]**2)**2).mean()*4*6/(4*math.pi)
say("2b sphere: links/area -> 3/2, inner cells/area -> (3 sqrt2/pi) atan(1/sqrt2)",abs(lk/area-1.5)<.01 and abs(inn.sum()/area-c)<.012 and abs(I-c)<1e-5,f"{lk/area:.4f} {inn.sum()/area:.4f} {c:.4f}")
del X,Y,Z,B,inn

# --- 3. rounded rule: values one outside neighbour can give a cell
rng_ok=all({len({((m+u+1)//3)%q for u in range(q)}) for m in range(30)}=={(q+2)//3,(q+1)//3+1} for q in range(2,40))
say("3 rounded rule, one outside neighbour: between ceil(q/3) and floor((q+1)/3)+1 values",rng_ok,
    "q=8: "+str(sorted({len({(m+u+1)//3%8 for u in range(8)}) for m in range(9)})))

# --- 4. a store without upkeep, raw rounded rule on a 14^3 torus
def step(old,new,q):
    S=sum(np.roll(new,s,ax) for ax in range(3) for s in (1,-1)); return new,((S+1)//3-old)%q
rng=np.random.default_rng(1); g=np.arange(14); X,Y,Z=np.meshgrid(g,g,g,indexing='ij'); mark=(X+2*Y+3*Z)%7==0; good=True
for q in range(3,10):
    v=q//2; a=v+rng.integers(-1,2,mark.shape)*mark; b=v+rng.integers(-1,2,mark.shape)*mark; o,n=a,b
    for t in range(40): o,n=step(o,n,q)
    good&=(o==a).all() and (n==b).all()
say("4 store: density 1/7, 9 values per store cell, period 4, q=3..9",good and mark.mean()==1/7,f"{math.log(9)/7:.3f} nats per cell")
m2=(X+2*Y+3*Z)%7<=1; o=a=4+m2*rng.integers(-1,2,mark.shape); n=b=4+m2*rng.integers(-1,2,mark.shape)
for t in range(40): o,n=step(o,n,8)
say("4c control: at density 2/7 the store fails",not((o==a).all() and (n==b).all()))

# --- 5. bundle of guided wires, raw rounded rule q=8, background 3: a volume of bits leaves through one face
f={0:1,2:-2,4:2,6:-1}; rc=[1,0,-1,0]; per=5; nx=20; nz=100; nb=5
def pulse(w,t): return (-1)**(t%2)*-1*f.get(3*w-t,0)
def slices(bits,t):
    A=np.zeros((nx,nx,nz),dtype=int)
    for i in range(nx//per):
        for j in range(nx//per):
            x,y=per*i+2,per*j+2
            for w in range(nz):
                for k in range(nb):
                    if bits[i,j,k]: A[x,y,w]+=pulse(w-8-4*k,t)
                r=rc[(t-w)%4]
                A[x+1,y-1,w]=r; A[x-1,y+1,w]=r
    return A
def runw(bits,ticks):
    o,n=slices(bits,0)+3,slices(bits,1)+3
    for t in range(ticks): o,n=step(o,n,8)
    return o-3
bits=rng.integers(0,2,(nx//per,nx//per,nb)); ticks=120
got=runw(bits,ticks)
want=slices(bits,ticks)   # pulses and guides as if nothing else existed
z=slice(30,75)             # away from the periodic ends of the test box
say("5 wires: random bits, density one per 4 layers and 25 columns, all move 40 layers unchanged",(got[:,:,z]==want[:,:,z]).all(),f"{bits.size} bits in 20x20x20 cells")
b2=bits.copy(); b2[0,0,2]^=1
d=np.argwhere(runw(b2,ticks)[:,:,z]!=got[:,:,z]); say("5c control: one changed bit is seen only on its own wire",len(d)>0 and set(map(tuple,d[:,:2]))=={(2,2)})

# --- 6. mutual information between a region and the rest, linear rule mod 2, X_0 = 0, X_1 uniform
def gf2(rows):
    piv={}; r=0
    for x in rows:
        while x:
            h=x.bit_length()
            if h in piv: x^=piv[h]
            else: piv[h]=x; r+=1; break
    return r
n=12; S=list(itertools.product(range(n),repeat=3)); ix={s:i for i,s in enumerate(S)}
nbr=[[ix[tuple((x+y)%n for x,y in zip(s,d))] for d in dirs] for s in S]
def xsum(v,l):
    a=0
    for j in l: a^=v[j]
    return a
ell=6; V={ix[s] for s in S if max(s)<ell}; din={i for i in V if any(j not in V for j in nbr[i])}; dout={j for i in V for j in nbr[i] if j not in V}
old=[0]*len(S); new=[1<<i for i in range(len(S))]; mi=[]
for t in range(8):
    I=gf2([x[i] for x in(old,new) for i in V])+gf2([x[i] for x in(old,new) for i in range(len(S)) if i not in V])-len(S); mi.append(I)
    old,new=new,[xsum(new,nbr[i])^old[i] for i in range(len(S))]
cap=len(din)+len(dout)
say("6 cube 6^3 in a 12^3 torus: correlation starts at 0, grows by at most the surface per tick, reaches the whole content",mi[0]==0 and max(mi)==2*ell**3 and all(y-x<=cap for x,y in zip(mi,mi[1:])),f"{mi} bits; per tick <= {cap}; 2|V| = {2*ell**3}")

# --- 7. when the content count passes A/4 l_p^2 = 9 sigma L^2 (eps_lat^2 = 6 sigma l_p^2, GR 3.1 and 4), sigma <= ln q
good=all(2*6**3*math.log(q)>9*s*36 for q in range(2,50) for s in (.01,.3*math.log(q),math.log(q)))
L7=next(L for L in range(2,400) if L**3*math.log(9)/7>9*L*L)
say("7 side 6 already exceeds the area count for every q and sigma <= ln q; the store of item 4 (sigma=1) from side",good and L7==29,L7)
# --- 8. an entropy density ~ 1/f(n) needs f(n)*R_nn = const on the sphere with R quadratic: best fit for f = max|n_i| and |n|_1
nv=rng.normal(size=(4000,3)); nv/=np.linalg.norm(nv,axis=1)[:,None]
Q=np.stack([np.ones(4000),*nv.T,*(nv[:,i]*nv[:,j] for i,j in((0,1),(0,2),(1,2),(0,0),(1,1)))],1); res=[]
for h in (1/np.abs(nv).max(1),1/np.abs(nv).sum(1),np.ones(4000)): res.append(np.abs(Q @ np.linalg.lstsq(Q,h,rcond=None)[0]-h).max()/h.mean())
say("8 1/max|n| and 1/|n|_1 are not quadratic in n; a constant is",res[0]>.05 and res[1]>.05 and res[2]<1e-12,f"misfit {res[0]:.2f} {res[1]:.2f} {res[2]:.0e}")
print(f"{time.time()-T0:.0f} s"); print("all as expected" if ok else "NOT as expected")
