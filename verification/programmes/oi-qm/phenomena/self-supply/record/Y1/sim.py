"""Y1: raw rounded rule q=2 on a 3-D torus, 64 runs at once in the bits of uint64 (own adder). Stripes background."""
import numpy as np, itertools, sys
U=np.uint64; ONE=~U(0)
def step(P,C):
    n=[np.roll(C,d,a) for a in range(3) for d in(1,-1)]
    # threshold counters: ge[k] = at least k ones seen
    ge=[np.zeros_like(C) for _ in range(6)]
    for x in n:
        for k in range(5,0,-1): ge[k]=ge[k]|(ge[k-1]&x) if k>1 else ge[1]|x
    return C,P^(ge[2]&~ge[5])
def bg(shape,t):
    x,y,z=np.indices(shape); return np.where((t//2+x+y)%2==1,ONE,U(0))
def pop(a): return np.unpackbits(a.reshape(-1).view(np.uint8)).reshape(a.shape+(64,)).astype(bool)
def rnd(rng,shape): return rng.integers(0,2**64,shape,dtype=np.uint64)
def lanes(S,F,T,watch,Z0):
    """run 64 lanes; returns err arrays of last 12 ticks restricted to |z-Z0|<=watch"""
    P,C=S[0]^bg(S[0].shape,0),S[1]^bg(S[1].shape,1); out=[]
    for t in range(2,T+2):
        P,C=step(P,C)
        if F: C=F(t,C)
        if t>T-10: out.append((C^bg(C.shape,t))[:,:,Z0-watch:Z0+watch+1])
    return out
def t1(L,seed,T=170):
    rng=np.random.default_rng(seed); sh=(8,8,2*T+80); Z0=sh[2]//2; x,y,z=np.indices(sh)
    h=rng.integers(-3,4,(4,4))[x//2,y//2]; m=(x%2==0)&(y%2==0)&(z>=Z0-L//2+h)&(z<Z0-L//2+h+L)
    E0,E1=np.where(m,rnd(rng,sh),U(0)),np.where(m,rnd(rng,sh),U(0)); q=(x%2==0)&(y%2==0)
    P,C=E0^bg(sh,0),E1^bg(sh,1); last=0; stray=False
    for t in range(2,T+2):
        P,C=step(P,C); e=C^bg(sh,t)
        if (e&np.where(m,ONE,U(0))).any(): last=t       # own cells wrong on slice t
        stray|=bool((e[~q]).any())
    return last,stray
def stuck(cells,T=110,sh=(10,10,None),window=8):
    """cells: list of (x,y,z) wholly unknown (both slots, <=6 slots): share of contents for which something near is still wrong at the end"""
    sh=(sh[0],sh[1],2*T+40); Z0=sh[2]//2; k=2*len(cells); n=1<<k; bad=0; grow=0
    for b in range(0,n,64):
        S=[np.zeros(sh,U),np.zeros(sh,U)]
        for i,(c,s) in enumerate(itertools.product(cells,(0,1))):
            w=U(sum((((b+j)>>i)&1)<<j for j in range(64) if b+j<n)); S[s][4+c[0],4+c[1],Z0+c[2]]=w
        o=lanes(S,None,T,window,Z0); a=np.zeros(64,bool)
        for e in o: a|=pop(e).any((0,1,2))
        bad+=int(a.sum())
    return bad,n
def column(L,k,clamp,T,seed=5):
    """one stripe column, L cells noisy (flip 2^-k per written value); clamp: column cells outside are held at the stripe value by hand"""
    rng=np.random.default_rng(seed); sh=(4,4,(2*T+60)//4*4 if not clamp else 60); Z0=sh[2]//2; lo=Z0-L//2; w=[]
    P,C=bg(sh,0),bg(sh,1)
    for t in range(2,T+2):
        P,C=step(P,C); n=np.full(L,ONE)
        for _ in range(k): n&=rnd(rng,L)
        C=C.copy(); C[0,0,lo:lo+L]^=n; B=bg(sh,t)
        if clamp: v=C[0,0,lo:lo+L].copy(); C[0,0]=B[0,0]; C[0,0,lo:lo+L]=v
        w.append(pop((C^B)[0,0,lo:lo+L]).mean())
        assert not ((C^B)[1:].any() or (C^B)[0,1:].any())
    return [round(float(np.mean(w[a:b])),3) for a,b in((T//16,T//8),(T//4,T//2),(T//2,T))]
if __name__=="__main__":
    print('T1 quarter columns wholly unknown, L cells, heights shifted: last slice with a wrong own cell; other columns touched?')
    for L in(1,4,8,16): print('  L',L,[t1(L,s) for s in range(2)],flush=True)
    print('T2 two single unknown cells: (column offset, height) -> contents of 16 that leave something wrong near for good')
    for off in((1,0),(1,1),(2,0)): print('  ',off,{h:stuck([(0,0,0),(off[0],off[1],h)])[0] for h in range(0,9)},flush=True)
    print('T3 three unknown cells round one column (x+-1, y+1), heights 0,h,k, of 64:',{(h,k):stuck([(-1,0,0),(1,0,h),(0,1,k)])[0] for h in(0,1,2) for k in(0,1,2)},flush=True)
    print('T4 noisy column of 8 cells, open ends / ends held right (share wrong early, middle, late)')
    for k in(4,6): print('  flip 2^-%d'%k,'open',column(8,k,False,512),'held',column(8,k,True,512 if k==4 else 2048),flush=True)
