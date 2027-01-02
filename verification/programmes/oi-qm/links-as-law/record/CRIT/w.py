# Own rebuild. picture: free[], ph[] (free: 0..3, tied: 0/1 = constant), L symmetric bit masks.
# state vector = sum over free digits u of i^(sum ph*u + 2*sum links u*u), tied digit = constant + linked free digits
import itertools
class W:
    def __init__(s,n,sign=True): s.n=n; s.free=[0]*n; s.ph=[0]*n; s.L=[0]*n; s.x=[0]*n; s.sign=sign; s.read=0
    def cp(s):
        t=W(s.n,s.sign); t.free=s.free[:]; t.ph=s.ph[:]; t.L=s.L[:]; t.x=s.x[:]; return t
    def key(s): return tuple(s.free),tuple(s.ph),tuple(s.L)
    def nb(s,a): return [b for b in range(s.n) if s.L[a]>>b&1]
    def tog(s,a,b): s.L[a]^=1<<b; s.L[b]^=1<<a
    def addphase(s,p,k,vs):       # phase i^(p*(k+sum vs mod 2)) on free digits vs
        if k: p=-p
        for v in vs: s.ph[v]=(s.ph[v]+p)%4
        if p%2:
            for a,b in itertools.combinations(vs,2): s.tog(a,b)
    def tied_partner(s,a): return [b for b in s.nb(a) if not s.free[b]]
    def subst(s,a,k,vs):          # free digit a leaves: a = k + sum vs (vs free, a not in vs)
        p=s.ph[a]; nb=s.nb(a); s.ph[a]=0
        for b in nb: s.tog(a,b)
        s.addphase(p,k,vs)
        for b in nb:
            if s.free[b]:
                if k: s.ph[b]=(s.ph[b]+2)%4
                for v in vs:
                    if v==b:
                        if s.sign: s.ph[b]=(s.ph[b]+2)%4      # SIGN TERM: link meets itself
                    else: s.tog(v,b)
            else:
                s.ph[b]^=k
                for v in vs: s.tog(b,v)
    def exch(s,a,t):              # a free, t tied, linked: exchange marks
        k=s.ph[t]; vs=[v for v in s.nb(t) if v!=a]
        for v in vs+[a]: s.tog(t,v)
        s.free[t]=1; s.ph[t]=0
        s.subst(a,k,vs+[t])
        s.free[a]=0; s.ph[a]=k
        for v in vs+[t]: s.tog(a,v)
    def pair(s,S,R):
        s.x[R]^=s.x[S]
        if s.free[R]:
            if s.free[S]:
                nb=None; p=s.ph[R]; old=s.nb(R)   # R = R' + S
                s.addphase(0,0,[])
                # phase i^(p*(R'+S))
                q=p; s.ph[S]=(s.ph[S]+q)%4
                for b in old:
                    if b==S:
                        if s.sign: s.ph[S]=(s.ph[S]+2)%4
                    else: s.tog(S,b)
                if p%2: s.tog(R,S)
            else:
                if s.L[S]>>R&1: s.exch(R,S); return s.pairpic(S,R)
                vs=s.nb(S); k=s.ph[S]; old=s.nb(R); p=s.ph[R]
                if vs or k:
                    if k: s.ph[R]=(-p)%4
                    s.addphase(p,k,vs)
                    if p%2:
                        for v in vs: s.tog(R,v)
                    for b in old:
                        if s.free[b]:
                            if k: s.ph[b]=(s.ph[b]+2)%4
                            for v in vs:
                                if v==b:
                                    if s.sign: s.ph[b]=(s.ph[b]+2)%4
                                else: s.tog(v,b)
                        else:
                            s.ph[b]^=k
                            for v in vs: s.tog(b,v)
        else: s.pairpic(S,R)
    def pairpic(s,S,R):           # R tied
        if s.free[S]: s.tog(R,S)
        else:
            s.ph[R]^=s.ph[S]
            for v in s.nb(S): s.tog(R,v)
    def phase(s,a):
        if s.free[a]: s.ph[a]=(s.ph[a]+1)%4
        else: s.addphase(1,s.ph[a],s.nb(a))
    def turn(s,a,T):              # T=[coin,memory]: a cell pair, exchanged
        if s.free[a]:
            tp=s.tied_partner(a)
            if tp: s.exch(a,tp[0])
        if not s.free[a]:
            c=s.ph[a]; v=c
            for b in s.nb(a): v^=s.x[b]
            s.x[a],T[0],T[1]=T[0],T[1]^0,s.x[a]^v     # coin out, residue (0 if allowed) into store
            s.free[a]=1; s.ph[a]=2*c
        elif s.ph[a]%2==0:
            v=s.ph[a]//2
            for b in s.nb(a): v^=s.x[b]
            s.x[a],T[0],T[1]=v^T[1],s.x[a],T[0]
            s.free[a]=0; s.ph[a]//=2
        else:
            p=s.ph[a]; nb=s.nb(a); s.ph[a]=(-p)%4; s.addphase(-p,0,nb)
    def vec(s):
        fr=[a for a in range(s.n) if s.free[a]]; V={}
        for u in itertools.product((0,1),repeat=len(fr)):
            d=dict(zip(fr,u)); e=0; xs=[0]*s.n
            for a in fr: xs[a]=d[a]; e+=s.ph[a]*d[a]
            for a,b in itertools.combinations(fr,2):
                if s.L[a]>>b&1: e+=2*d[a]*d[b]
            for t in range(s.n):
                if not s.free[t]: xs[t]=(s.ph[t]+sum(d[b] for b in s.nb(t)))%2
            V[tuple(xs)]=1j**(e%4)*2**(-len(fr)/2)
        return V
# exact quantum amplitudes, independent of the picture
def qpair(V,S,R):
    O={}
    for x,v in V.items(): y=list(x); y[R]^=x[S]; O[tuple(y)]=v
    return O
def qphase(V,a): return {x:v*(1j if x[a] else 1) for x,v in V.items()}
def qturn(V,a):
    O={}
    for x,v in V.items():
        for b in(0,1): y=x[:a]+(b,)+x[a+1:]; O[y]=O.get(y,0)+v*(-1)**(b*x[a])*2**-.5
    return {k:v for k,v in O.items() if abs(v)>1e-9}
def same(V,U):
    if set(V)!=set(U): return False
    k=min(V); r=U[k]/V[k]; return all(abs(U[x]-r*V[x])<1e-9 for x in V)
