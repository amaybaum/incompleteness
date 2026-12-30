# Re-verifies the finite computations of REPORT.md. Run: python3 check.py  (< 30 s)
import numpy as np, itertools, math
from collections import defaultdict
ok=[]
def rec(name,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+name,flush=True)
rng=np.random.default_rng(5)
def H(d): v=np.array([x for x in d.values() if x>0]); return float(-(v*np.log2(v)).sum())
def h2(x): return 0 if x<=0 or x>=1 else -x*math.log2(x)-(1-x)*math.log2(1-x)

# --- 1. budget theorem, random models of 2 rounds; settings CORRELATED with the hidden value
def model(nh,conc):
    ph=rng.dirichlet(np.ones(nh)*conc); runs=[]
    F=[rng.integers(0,2,(nh,2,2,2,2,2,2,2)) for _ in range(2)]   # outcome bits: hidden, first settings(2), present settings(2), which wing..
    ps1=rng.dirichlet(np.ones(4),nh); ps2=rng.dirichlet(np.ones(4),(nh,4))
    for h in range(nh):
        for z1 in range(4):
            a,b=divmod(z1,2); q=F[0][h,a,b,0,0,0,0,0]; r=F[0][h,a,b,0,0,0,0,1]
            for z2 in range(4):
                c,d=divmod(z2,2); runs.append((ph[h]*ps1[h,z1]*ps2[h,z1,z2],h,((a,b,q,r),),(a,b,q,r),(c,d,F[1][h,a,b,c,d,0,0,0],F[1][h,a,b,c,d,0,0,1])))
    return ph,runs
def ent(runs,key):
    d=defaultdict(float)
    for w in runs: d[key(w)]+=w[0]
    return H(d)
def round_terms(runs,P,cur):   # returns mean of (S-2-sig)/2 and the info of hidden data on the settings
    g=defaultdict(lambda: np.zeros(4)); wz=defaultdict(float)
    for w in runs:
        z=P(w); a,b,q,r=cur(w); wz[z]+=w[0]
        g[z,a,b]+=w[0]*np.array([1,(-1)**q,(-1)**r,(-1)**(q+r)])
    tot=0
    for z,wt in wz.items():
        m={(a,b):g[z,a,b][1:]/g[z,a,b][0] for a in (0,1) for b in (0,1)}
        S=sum((-1)**(a*b)*m[a,b][2] for a in (0,1) for b in (0,1))
        sg=sum(abs(m[a,0][0]-m[a,1][0]) for a in (0,1))+sum(abs(m[0,b][1]-m[1,b][1]) for b in (0,1))
        tot+=wt*(S-2-sg)/2
    info=ent(runs,lambda w:(P(w),cur(w)[:2]))-ent(runs,P)-ent(runs,lambda w:(w[1],P(w),cur(w)[:2]))+ent(runs,lambda w:(w[1],P(w)))
    return tot,info
worst=9
for k in range(150):
    ph,runs=model(int(rng.integers(1,6)),float(rng.choice([.3,1,5])))
    t1,i1=round_terms(runs,lambda w:0,lambda w:w[3]); t2,i2=round_terms(runs,lambda w:w[3],lambda w:w[4])
    worst=min(worst,H(dict(enumerate(ph)))-(t1+t2+i1+i2))
rec('budget inequality in 150 random two-round models with correlated settings (least slack %.3f)'%worst, worst>-1e-9)

# control with equality: one PR round whose settings are themselves read off the hidden value (3 fair bits: sign, a, b)
runs=[(1/8,(s_,a,b),((a,b,s_,s_^(a&b)),),(a,b,s_,s_^(a&b)),None) for s_ in (0,1) for a in (0,1) for b in (0,1)]
t,i=round_terms(runs,lambda w:0,lambda w:w[3]); rec('equality: settings taken from the hidden data cost 2 bits, the PR answer 1 bit: %.3f + %.3f = 3'%(i,t), abs(i-2)<1e-9 and abs(t-1)<1e-9)

# --- 2. attainment: PR rounds (fresh sign), signalling rounds, local rounds: equality H = sum (S-2-sig)/2
def rnd(kind,s):  # answers as function of (a,b)
    if kind=='pr': return lambda a,b:(s,s^(a&b))
    if kind=='sig': return lambda a,b:(0,a&b)
    return lambda a,b:(0,0)
def val(kind):
    bits=[0,1] if kind=='pr' else [0]
    E={};A={};B={}
    for a in (0,1):
        for b in (0,1):
            o=[rnd(kind,s)(a,b) for s in bits]
            E[a,b]=np.mean([(-1)**(q+r) for q,r in o]);A[a,b]=np.mean([(-1)**q for q,r in o]);B[a,b]=np.mean([(-1)**r for q,r in o])
    S=E[0,0]+E[0,1]+E[1,0]-E[1,1]; sg=sum(abs(A[a,0]-A[a,1]) for a in (0,1))+sum(abs(B[0,b]-B[1,b]) for b in (0,1))
    return S,sg,len(bits)-1
rec('attained: PR round (4,0,1 bit), signalling round (4,2,0 bit), local round (2,0,0): S = 2+sig+2H', all(S==2+sg+2*h for S,sg,h in map(val,('pr','sig','loc'))) and val('pr')==(4,0,1) and val('sig')==(4,2,0))
rec('entropy per round at 2sqrt2: 0.4142 averaged, 0.7362 if after every record', abs((2*2**.5-2)/2-.41421)<1e-4 and abs(h2((2**.5-1)/2)-.7362)<1e-3)

# --- 3. reused string, small memory: exact optimum over all 1-bit memories, L=3
L=3; xs=list(itertools.product((0,1),repeat=L)); best=0
for f in range(1,1<<7):   # all functions of the string into one bit (up to complement)
    W=[(f>>i)&1 for i in range(8)]; s=0
    for t in range(L):
        d=defaultdict(float); e=defaultdict(float)
        for w,x in zip(W,xs): d[w,x[:t],x[t]]+=1/8; e[w,x[:t]]+=1/8
        s+=1-(H(d)-H(e))
    best=max(best,s)
rec('reused 3-bit string, every 1-bit memory: bits predicted per period, maximum %.6f <= 1'%best, best<=1+1e-9 and best>1-1e-9)

# --- 4. k-1 stored rounds show nothing: x_t = last bit of a random polynomial of degree < k over GF(8)
def mul(a,b):
    r=0
    while b:
        if b&1: r^=a
        a<<=1
        if a&8: a^=11
        b>>=1
    return r
def seq(c):
    o=[]
    for t in range(8):
        v=0
        for x in reversed(c): v=mul(v,t)^x
        o.append(v&1)
    return o
for k in (2,3):
    D=np.array([seq(c) for c in itertools.product(range(8),repeat=k)])
    good=all(len(set(np.unique(D[:,T]@(1<<np.arange(k)),return_counts=True)[1]))==1 and len(np.unique(D[:,T]@(1<<np.arange(k))))==2**k for T in map(list,itertools.combinations(range(8),k)))
    rec('polynomial signs over GF(8): any %d of 8 rounds independent and fair, seed %d bits'%(k,3*k), good)

# --- 5. lifetime supply of a region, linear rule on a line: rank of the record (x_0..x_T on V)
def rank(M,q):
    M=M.copy()%q; r=0
    for c in range(M.shape[1]):
        p=np.nonzero(M[r:,c])[0]
        if len(p)==0: continue
        p=p[0]+r; M[[r,p]]=M[[p,r]]; M[r]=M[r]*pow(int(M[r,c]),-1,q)%q
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]=(M[o]-np.outer(M[o,c],M[r]))%q; r+=1
        if r==len(M): break
    return r
def supply(q,n,V,Ts,ring):  # n sites; if not ring the line is long enough for the cone
    A=np.zeros((n,n),int)
    for i in range(n):
        for j in (i-1,i+1):
            if ring or 0<=j<n: A[i,j%n]+=1
    old=np.hstack([np.eye(n,dtype=int),np.zeros((n,n),int)]); cur=np.hstack([np.zeros((n,n),int),np.eye(n,dtype=int)])
    R=[old[V],cur[V]]; out={1:rank(np.vstack(R),q)}
    for t in range(2,max(Ts)+1):
        old,cur=cur,(A@cur-old)%q; R.append(cur[V])
        if t in Ts: out[t]=rank(np.vstack(R),q)
    return [out[t] for t in Ts]
Ts=[1,2,5,10,15]
o=all(supply(q,60,list(range(28,28+l)),Ts,False)==[2*l+(t-1)*(2 if l>1 else 1) for t in Ts] for q in (2,3) for l in (1,3,4))
rec('infinite line, linear rule: supply = 2|V| + (T-1)*(sites with an outside neighbour), in units log q', o)
s=supply(3,8,[0,1,2],[1,3,6,12,40],True); print('     ring of 8 sites, V=3:',s); rec('closed ring: supply stops at the total 16', s[-1]<=16 and s[-1]==supply(3,8,[0,1,2],[80],True)[0])

# --- 6. own-record constant (floating-point linear programme)
from lp_own import build,simplex
idx,A,b,S,XA,YB=build()
v=simplex(A,b,S-8/3*(XA+YB))[1]; w=simplex(A,b,S-2.6*(XA+YB))[1]
rec('own-record round: S-2 <= c*(sum of error rates) holds for c=8/3 (%.6f), fails for c=2.6 (%.4f) [floating point]'%(v,w), abs(v-2)<1e-6 and w>2.01)

# --- 7. imported cosmology, orders of magnitude (H0=67.4, Om=.315, OL=.685, Or=9.2e-5)
c=2.998e8;G=6.674e-11;hb=1.0546e-34;kB=1.381e-23;Mpc=3.0857e22;yr=3.156e7
H0=67.4e3/Mpc;Om,OL,Or=.315,.685,9.2e-5; HL=H0*OL**.5; lp2=hb*G/c**3
a=np.exp(np.linspace(math.log(1e-9),math.log(1e4),400001)); E=np.sqrt(Or/a**4+Om/a**3+OL)
f=1/(a*E); da=np.diff(np.log(a)); cum=np.concatenate([[0],np.cumsum((f[1:]+f[:-1])/2*da)])*c/H0
now=np.interp(0,np.log(a),cum); ev=cum[-1]-now; tot=cum[-1]; Gly=c*yr*1e9
SdS=math.pi*(c/HL)**2/lp2; bits=SdS/math.log(2)
rho=3*H0**2/(8*math.pi*G); V=lambda R:4/3*math.pi*R**3
Mev=rho*Om*V(ev); T=hb*HL/(2*math.pi*kB); erase=Mev*c*c/(kB*T*math.log(2))
sph=V(tot)*2.89e9/math.log(2)      # photons+neutrinos, entropy density 2.89e9 k_B/m^3
rate=1/90/math.log(2)              # bits per Hubble time, two polarisations, geometric optics
ops=2*rho*V(c/H0)*c*c*13.8e9*yr/(math.pi*hb)
print('     comoving distance: event horizon %.1f Gly, everything that can ever arrive %.1f Gly'%(ev/Gly,tot/Gly))
print('     de Sitter entropy %.2e bits; rounds at 2sqrt2: %.1e'%(bits,bits/.41421))
print('     light-borne entropy inside that comoving volume %.1e bits; rounds %.1e'%(sph,sph/.41421))
print('     matter inside event horizon %.1e kg; T %.1e K; bits erasable at T %.1e; ratio to S_dS %.2f'%(Mev,T,erase,erase/bits))
print('     horizon radiation %.3f bits per Hubble time (%.1f Gyr); operations so far %.1e'%(rate,1/HL/yr/1e9,ops))
rec('orders of magnitude', 1e122<bits<1e123 and 16<ev/Gly<18 and 60<tot/Gly<66 and 1e89<sph<1e92 and .1<erase/bits<1 and 1e119<ops<1e124)
print('all as expected' if all(ok) else 'SOMETHING FAILED')
