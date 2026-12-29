# (a) all plans, 1 bit of memory; (b) exchange of cells. Written from the two reports only
import numpy as np, itertools, random, sys
rg=np.random.default_rng(5)
P4=list(itertools.permutations(range(4)))
FULL=[np.argsort(p) for p in P4]
def best(N,maps,steps=4):
    n=1<<N; h=n//2
    # D[...,m,w,rest] = P(.|p=0)-P(.|p=1). p enters the window by exchange, the bit it replaces lands in memory m
    D=np.zeros((1,4,h)); D[0,0]=D[0,2]=1/n; D[0,1]=D[0,3]=-1/n   # index 2m+w: w=p, m=old window bit
    out=[]
    for t in range(steps):
        X=D.reshape(-1,2,n); Y=np.empty_like(X); Y[:,:,maps[t%len(maps)]]=X; D=Y.reshape(-1,4,h)  # state = w*h+rest
        s=D.sum(2); out.append(max(np.abs(s[:,[a,b]].sum(1)).max() for a,b in((0,1),(0,2),(0,3))))
        if t<steps-1:
            # 24 maps of (m,w); up to a flip of the memory bit 12 are enough
            D=np.concatenate([D[:,list(p)] for p in P4 if p.index(0)<2 ]) if D.shape[0]*12*4*h<3e8 else sys.exit('too big')
    return out
def sh(N,k=1): # shift register: window = top bit
    x=np.arange(1<<N); return ((x<<1)&((1<<N)-1))|(x>>(N-1))
def lin(N):
    while 1:
        c=rg.integers(1,1<<N,N); x=np.arange(1<<N); y=np.zeros_like(x)
        for i in range(N): y^=np.where(x>>i&1,c[i],0)
        if len(set(y))==1<<N: return y
if __name__=='__main__':
    for N,d in((4,12),(5,12),(6,8),(7,2)):
        a=[best(N,[rg.permutation(1<<N) for _ in range(4)])[-1] for _ in range(d)]
        b=[best(N,[rg.permutation(1<<N)])[-1] for _ in range(d if N<7 else 1)]
        print('N',N,'new map each step %.2f-%.2f'%(min(a),max(a)),' one fixed map %.2f-%.2f'%(min(b),max(b)),flush=True)
    for N in(4,5): print('shift register N',N,'by step',np.round(best(N,[sh(N)]),2))
    L=[best(4,[lin(4)]) for _ in range(12)]; print('linear N=4 fixed: step-4 values',sorted(round(l[-1],2) for l in L))
    L=[best(4,[lin(4) for _ in range(4)]) for _ in range(12)]; print('linear N=4, new each step:',sorted(round(l[-1],2) for l in L))
