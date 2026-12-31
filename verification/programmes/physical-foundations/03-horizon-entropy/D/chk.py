import random, itertools
random.seed(1); N=4; C=list(itertools.product(range(N),repeat=3))
def sh(n,i,s=1): m=list(n); m[i]=(m[i]+s)%N; return tuple(m)
def curlb(w): # D-bar
    return {n:tuple((w[n][(i+2)%3]-w[sh(n,(i+1)%3,-1)][(i+2)%3])-(w[n][(i+1)%3]-w[sh(n,(i+2)%3,-1)][(i+1)%3]) for i in range(3)) for n in C}
def curlf(w):
    return {n:tuple((w[sh(n,(i+1)%3)][(i+2)%3]-w[n][(i+2)%3])-(w[sh(n,(i+2)%3)][(i+1)%3]-w[n][(i+1)%3]) for i in range(3)) for n in C}
def divb(E): return {n:sum(E[n][i]-E[sh(n,i,-1)][i] for i in range(3)) for n in C}
cube=[n for n in C if max(n)<2]
def flux(E): return sum(E[n][i]*(n[i]==1)-E[sh(n,i,-1)][i]*(n[i]==0) for n in cube for i in range(3))
# --- 1. bounded law P: |E|<=K, A mod q
K,q=3,7
order=[(n,i) for i in range(3) for p in (0,1) for n in C if n[i]%2==p]
def plaq(n,i): # links around square normal i : curl_b g part, squares at n use links that contain n
    j,k=(i+1)%3,(i+2)%3   # unit g_i(n) enters curl_b at: (n)_k... from formula
    return [((n),k,-0)]
def loops():
    # effect of unit g_i(n) on curl_b g, found from the formula itself
    out=[]
    for n in C:
        for i in range(3):
            j,k=(i+1)%3,(i+2)%3
            # (curl g)_k = Db_i g_j - Db_j g_i ; (curl g)_j = Db_k g_i - Db_i g_k
            out.append((n,i,[(n,k,-1),(sh(n,j),k,1),(n,j,1),(sh(n,k),j,-1)]))
    return out
LP=loops()
def Fmod(A): f=curlf(A); return {n:tuple(x%q for x in f[n]) for n in C}
def shift(E,F,sgn):
    cut=0
    for n,i,l in (LP if sgn>0 else LP[::-1]):
        lo=max((-K-E[m][k]) if s>0 else (E[m][k]-K) for m,k,s in l); hi=min((K-E[m][k]) if s>0 else (E[m][k]+K) for m,k,s in l)
        g=sgn*((F[n][i]+q//2)%q-q//2); t=(g-lo)%(hi-lo+1)+lo
        cut+=t!=g
        for m,k,s in l: E[m][k]+=s*t
    return cut
def hops(E,F,rev):
    c=0; r=divb(E)
    for n,i in (order[::-1] if rev else order):
        m=sh(n,i); d=r[m]-r[n]
        if F[n][(i+1)%3]%3==0 and d and abs(E[n][i]+d)<=K: E[n][i]+=d; r[n],r[m]=r[m],r[n]; c+=1
    return c
bad=mv=cut=chg=0
for start in range(6):
    E={n:[random.randint(-K,K) for _ in range(3)] for n in C}; A={n:[random.randrange(q) for _ in range(3)] for n in C}
    E0={n:list(E[n]) for n in C};A0={n:list(A[n]) for n in C}; T=5; fl=[]
    for t in range(T):
        r0=divb(E); cut+=shift(E,Fmod(A),1); bad+=divb(E)!=r0
        for n in C:
            for i in range(3): A[n][i]=(A[n][i]+E[n][i])%q
        r1=divb(E); mv+=hops(E,Fmod(A),0); r2=divb(E)
        bad+=sorted(r1.values())!=sorted(r2.values()); bad+=max(abs(x) for n in C for x in E[n])>K
        bad+=flux(E)!=sum(r2[n] for n in cube); fl.append(flux(E))
    chg+=len(set(fl))>1
    for t in range(T):
        hops(E,Fmod(A),1)
        for n in C:
            for i in range(3): A[n][i]=(A[n][i]-E[n][i])%q
        shift(E,Fmod(A),-1)
    bad+=E!=E0 or A!=A0
print("1 bounded law P: errors",bad,"charge moves",mv,"limit touched",cut,"of",6*5*len(LP),"cube charge changed in",chg,"of 6; last fluxes",fl)
# --- 2. selected rule mod q, matter m=(3 numbers) reads curls only, pushes w by a longitudinal current too
a=pow(3,-1,q)
def run(w0,w1,m,T,hid=False,bad_exchange=False):
    out=[]
    for t in range(T):
        G=curlb(w1); w2={}
        for n in C:
            w2[n]=tuple((a*sum(w1[sh(n,i,s)][c] for i in range(3) for s in(1,-1))-w0[n][c]+m[n][c]*(1+G[n][c]))%q for c in range(3))
        m={n:tuple((m[n][c]+G[n][(c+1)%3]**2+m[sh(n,c)][c])%q for c in range(3)) for n in C}
        if bad_exchange: w2[(0,0,0)],w2[(1,0,0)]=w2[(1,0,0)],w2[(0,0,0)]
        w0,w1=w1,w2
        G=curlb(w1); El={n:tuple(w0[n][c]-w1[n][c] for c in range(3)) for n in C}
        ET=curlb(El)
        out.append(({n:tuple(x%q for x in G[n]) for n in C},m,flux(ET)%q,flux(El)%q))
    return out
def R(): return {n:tuple(random.randrange(q) for _ in range(3)) for n in C}
def G_(w,c): return {n:tuple(w[n][i]+c[n]-c[sh(n,i,-1)] for i in range(3)) for n in C}
same=trans=lon=diff=ex=0
for s in range(10):
    w0,w1,m=R(),R(),R(); c={n:random.randrange(q) for n in C}; d={n:random.randrange(q) for n in C}
    x=run(w0,w1,m,4); y=run(G_(w0,c),G_(w1,d),m,4)
    same+=all(p[:2]==r[:2] for p,r in zip(x,y)); trans+=any(p[2] for p in x); lon+=any(p[3] for p in x); diff+=any(p[3]!=r[3] for p,r in zip(x,y))
    x=run(w0,w1,m,4,bad_exchange=True); y=run(G_(w0,c),G_(w1,d),m,4,bad_exchange=True); ex+=any(p[:2]!=r[:2] for p,r in zip(x,y))
print("2 of 10: readable world same after hidden shift",same,"; flux of curl field nonzero",trans,"; flux of -change(w) nonzero",lon,", altered by unreadable shift",diff,"; exchange of two w cells breaks closure",ex)
