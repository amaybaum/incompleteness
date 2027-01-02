# lower bounds on violation of the n-copy premise by product weights W (x) ... (x) W on even strings; ratio>1 = excluded
import itertools,numpy as np
rng=np.random.default_rng(1)
def setup(n,nb):
    S=np.array([s for s in itertools.product((0,1),repeat=n) if sum(s)%2==0]); B=np.array(list(itertools.product(range(nb),repeat=n)))
    R=np.array([(1,)+r for r in itertools.product((1,-1),repeat=len(S)-1)])
    return S,B,R
def ten(W,S,B): return np.prod(W[S[:,None,:],B[None,:,:]],axis=2)
def ratio(W,M,st): 
    T=ten(W,st[0],st[1]); return (T*M).sum()/np.abs(st[2] @ T).sum(1).max()
T={'two-copy witness, not quantum':[(1,.5),(-.45,.6)],'quantum, near cos=3/5':[(.8,.96),(1,.6)],'quantum right angle S=2.8':[(.6,.8),(.8,-.6)],'ordinary':[(1,.6),(.6,1)]}
for k,u in T.items():
    c=np.array(u).T; out=[]
    for n in (2,3,4):
        st=setup(n,2); M=ten(c,st[0],st[1]); best=0;bW=None
        for i in range(60 if n==4 else 200):
            W=rng.normal(size=(2,2)); r=ratio(W,M,st); 
            if r>best: best,bW=r,W
        s=.3
        for i in range(250 if n==4 else 600):
            W=bW+s*rng.normal(size=(2,2)); r=ratio(W,M,st)
            if r>best: best,bW=r,W
            else: s=max(s*.99,1e-3)
        out.append((n,round(best,4)))
    print(k,out)
