import sys,numpy as np,time
X=int(sys.argv[1]); ctl=len(sys.argv)>2
W=2; M=2*X+W+4; L=2*M+1
rng=np.random.default_rng(5)
rnd=lambda:rng.integers(0,2**63,size=(L,L),dtype=np.uint64)*np.uint64(2)+rng.integers(0,2,size=(L,L),dtype=np.uint64)
# h[s][n] = hash of the form x_s(n); obeys the rule itself since the hash is linear
T=X+1; h={0:rnd(),-1:rnd()}
def S(a): return np.roll(a,1,0)^np.roll(a,-1,0)^np.roll(a,1,1)^np.roll(a,-1,1)
for s in range(0,T): h[s+1]=S(h[s])^h[s-1] if not ctl else rnd()
for s in range(-1,-T-1,-1): h[s-1]=S(h[s])^h[s+1] if not ctl else rnd()
# cells used stay within X+W; wrap-around affects a cell only through a torus of side L > reach needed
def box(t,a,b): return [h[t-e][M+a+i,M+b+j] for e in(0,1) for i in(0,1) for j in(0,1)]
def span(f):
    v=np.zeros(1,dtype=np.uint64)
    for x in f: v=np.concatenate([v,v^x])
    return v[1:]
pos=[(t,a,b) for t in range(-X,X+1) for a in range(-X,X+1) for b in range(-X,X+1) if (t,a,b)!=(0,0,0)]
V=np.concatenate([span(box(*p)) for p in pos]); I=np.repeat(np.arange(len(pos)),255)
o=np.argsort(V); V=V[o]; I=I[o]; P=np.array(pos)
a1=span(box(0,0,0)); best={}; n=0; ex={}
for x in a1:
    Q=V^x
    k=np.searchsorted(V,Q); k[k==len(V)]=0
    hit=np.nonzero(V[k]==Q)[0]
    if len(hit)==0: continue
    p=P[I[hit]]; r=P[I[k[hit]]]
    m=np.minimum(np.minimum(abs(p).max(1),abs(r).max(1)),abs(p-r).max(1))
    for z in np.unique(m):
        c=int((m==z).sum()); best[int(z)]=best.get(int(z),0)+c
        j=int(np.nonzero(m==z)[0][0]); ex[int(z)]=(p[j].tolist(),r[j].tolist())
print("X",X,"control(random)" if ctl else "rule","relations by minimal separation",best,"examples",ex)
