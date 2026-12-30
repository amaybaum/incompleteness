"""An explicit world. Two-valued cubic lattice (torus), additive law: next = six neighbours + own value before. Reversible for any added function
of the present values of OTHER sites. Added: two long links whose presence depends on the state:
   at OA: if the switch GA is 1, OA also reads the well site W
   at OB: if the switch GB is 1, OB also reads W, and (if B's setting digit SB is 1) A's setting digit SA
The well is a ball of slightly uncertain digits. Labs, switches, settings are ordinary digits laid down at the start."""
import numpy as np, itertools, sys
rng=np.random.default_rng(7); T=8; L=56
W=(8,28,28); CA=(36,14,28); CB=(36,42,28)                      # distances > 3T
add=lambda c,d:tuple((a+b)%L for a,b in zip(c,d))
OA,GA,SA=CA,add(CA,(3,0,0)),add(CA,(0,3,0)); OB,GB,SB=CB,add(CB,(3,0,0)),add(CB,(0,3,0))
def nb(a):
    r=np.zeros_like(a)
    for ax in range(3): r^=np.roll(a,1,ax)^np.roll(a,-1,ax)
    return r
def F(x):
    f=nb(x)
    f[OA]^=x[GA]&x[W]; f[OB]^=x[GB]&(x[W]^(x[SB]&x[SA])); return f
def fwd(o,x): return x,F(x)^o
def back(o,x): return F(o)^x,o
# lab patterns: digits at ticks T-1,T in a small box so that switch/setting/output cells have the wanted history (linear equations over GF(2))
r=4; box=[d for d in itertools.product(range(-r,r+1),repeat=3) if sum(map(abs,d))<=r+1]
M=2*r+2*T+6; c0=(M//2,)*3
def hist(sites):
    """for every box digit (slice s, place d): values at the given sites at ticks T, T-1, ..., 0. Uses translation: one run per slice."""
    H=np.zeros((2*len(box),len(sites)*(T+1)),np.uint8)
    for s in(0,1):
        y=np.zeros((M,)*3,np.uint8); z=np.zeros_like(y); (y if s==0 else z)[c0]=1      # y = tick T, z = tick T-1
        seq=[y,z]
        for _ in range(T-1): seq.append(nb(seq[-1])^seq[-2])
        for k,d in enumerate(box):
            for j,g in enumerate(sites):
                q=tuple(c0[i]+g[i]-d[i] for i in range(3))
                for t in range(T+1): H[s*len(box)+k,j*(T+1)+t]=seq[t][q]
    return H
def solve(H,want):
    A=np.concatenate([H.T.copy(),want[:,None]],1).astype(np.uint8); piv=[]; row=0
    perm=rng.permutation(A.shape[1]-1)
    for c in perm:
        p=np.nonzero(A[row:,c])[0]
        if not len(p): continue
        p=p[0]+row; A[[row,p]]=A[[p,row]]; m=A[:,c].copy(); m[row]=0; A[m==1]^=A[row]; piv.append(c); row+=1
        if row==A.shape[0]: break
    assert not A[row:,-1].any(),'no solution'
    v=np.zeros(H.shape[0],np.uint8)
    for i,c in enumerate(piv): v[c]=A[i,-1]
    return v
sites=[(3,0,0),(0,3,0),(0,0,0)]; H=hist(sites)
def lab(setting):
    w=np.zeros((3,T+1),np.uint8); w[0,0]=1; w[1,0]=setting      # switch 1 only at tick T; setting digit shown at T; output place empty
    v=solve(H,w.reshape(-1)); return v
labs={s:lab(s) for s in(0,1)}
def place(o,x,c,v):
    for k,d in enumerate(box):
        x[add(c,d)]^=v[k]; o[add(c,d)]^=v[len(box)+k]
def start(a,b):
    o=np.zeros((L,)*3,np.uint8); x=o.copy(); place(o,x,CA,labs[a]); place(o,x,CB,labs[b])   # ticks T-1, T without well
    for _ in range(T-1+0): o,x=nb(o)^x,o                                                          # plain law back to ticks 0,1
    return o,x
g=np.indices((L,)*3); dist=sum(np.minimum(abs(g[i]-W[i]),L-abs(g[i]-W[i])) for i in range(3)); ball=dist<=T+1
def run(a,b,e,rg,extra=None):
    o,x=start(a,b); p=(1-e)/2
    o=o^((rg.random(o.shape)<p)&ball).astype(np.uint8); x=x^((rg.random(o.shape)<p)&ball).astype(np.uint8)
    s=(o.copy(),x.copy())
    for _ in range(T-1): o,x=fwd(o,x)
    lam=int(x[W]); o,x=fwd(o,x); A,B=int(x[OA]),int(x[OB])
    return A,B,lam,s,(o,x)
if __name__=='__main__':
    n=0; ok=0; rev=True; sig={}
    for e in(0.99,0.9):
        ones={}
        for a,b in itertools.product((0,1),repeat=2):
            for k in range(12):
                A,B,lam,s,f=run(a,b,e,rng); n+=1; ok+=(A==lam)and(A^B==a&b)
                if k==0:
                    o,x=f
                    for _ in range(T): o,x=back(o,x)
                    rev&=np.array_equal(o,s[0])and np.array_equal(x,s[1])
    print(f'{n} runs: A = well digit and A+B = a*b in {ok}; reversible: {rev}; so S = 4 if all')
    # exact evenness: how many uncertain digits enter the well digit
    y=np.zeros((2*T+5,)*3,np.uint8); y[(T+2,)*3]=1; z=np.zeros_like(y)
    for _ in range(T-1): y,z=nb(y)^z,y
    N=int(y.sum()+z.sum()); print('digits entering the well digit:',N,'; signal = |mean| =', {e:float('%.2g'%e**N) for e in(.999,.99,.9)})
