# Tester for worlds of up to 5 cells. Acts: ('t',a) turn, ('f',a) phase, ('c',s,r) pairing contact x_r+=x_s, ('d',c,act) act only if shown digit c is 1.
# A world offers: start() -> list of equally likely hidden states; act(h,op) -> h; shown(h) -> tuple of digits.
import numpy as np, random, collections
H=np.array([[1,1],[1,-1]])/2**.5; F=np.diag([1,1j])
def mat(n,op):
    D=1<<n; X=np.arange(D); bit=lambda c:(X>>(n-1-c))&1
    if op[0] in 'tf':
        M=np.eye(1)
        for c in range(n): M=np.kron(M,(H if op[0]=='t' else F) if c==op[1] else np.eye(2))
        return M
    if op[0]=='c':
        M=np.zeros((D,D)); M[X^(bit(op[1])<<(n-1-op[2])),X]=1; return M
    P=np.diag(bit(op[1])); return np.eye(D)-P + P @ mat(n,op[2])
MC={}
def U(n,op):
    if (n,op) not in MC: MC[n,op]=mat(n,op)
    return MC[n,op]
def digs(n,s): return tuple((s>>(n-1-c))&1 for c in range(n))
def exact(n,W,plan):
    for o in plan: u=U(n,o); W=u @ W @ u.conj().T
    d=np.diag(W).real; return {digs(n,s):d[s] for s in range(1<<n) if abs(d[s])>1e-9}
def run(w,plan):
    H_=w.start(); C=collections.Counter()
    for h in H_:
        for o in plan: h=w.act(h,o)
        C[w.shown(h)]+=1/len(H_)
    return C
def marg(C,cells):
    R=collections.Counter()
    for s,p in C.items(): R[tuple(s[c] for c in cells)]+=p
    return R
def tv(P,Q): return sum(abs(P.get(s,0)-Q.get(s,0)) for s in set(P)|set(Q))/2
def touched(o): return {o[1]} if o[0] in 'tf' else {o[1],o[2]} if o[0]=='c' else {o[1]}|touched(o[2])
def rplan(rng,sides,L,mode):   # mode plain / left (deciders never touched again) / free
    pl=[]; dec=set()
    while len(pl)<L:
        S=rng.randrange(2); cs=sides[S]; a=rng.choice(cs)
        def simple():
            r=rng.random(); b=rng.choice(cs)
            if r<.55 or b==a: return ('t',a)
            return ('c',a,b) if r<.9 else ('f',a)
        o=simple()
        if mode!='plain' and rng.random()<.4:
            c=rng.choice([c for c in cs])
            if c not in touched(o): o=('d',c,o)
        bad=touched(o)-({o[1]} if o[0]=='d' else set())
        if o[0]=='c' and o[1] in dec: bad-={o[1]} if False else set()
        if mode=='left' and bad&dec: 
            if set(cs)<=dec|{a} and rng.random()<.2: return pl
            continue
        if o[0]=='d': dec.add(o[1])
        pl.append((S,o))
    return pl
def signals(w,n,sides,mode,N,L,seed=1,W0=None):
    rng=random.Random(seed); bs=mx=wr=mw=0; first=None
    for _ in range(N):
        pl=rplan(rng,sides,rng.randint(2,L),mode); full=run(w,[o for _,o in pl]); m=0
        for S in(0,1):          # leave out the acts of the other side: own chances must not change
            m=max(m,tv(marg(full,sides[S]),marg(run(w,[o for s,o in pl if s==S]),sides[S])))
        bs+=m>1e-9; mx=max(mx,m)
        if m>1e-9 and (first is None or len(pl)<len(first)): first=pl
        if W0 is not None: e=tv(full,exact(n,W0,[o for _,o in pl])); wr+=e>1e-7; mw=max(mw,e)
    return dict(plans=N,signal=bs,largest=round(mx,4),wrong=wr,largest_wrong=round(mw,4),shortest=first)
