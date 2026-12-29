import numpy as np
g=np.array([0,1,0,3])
def st(p,c):
    s=sum(np.roll(g[c],sg,ax) for ax in range(c.ndim) for sg in(1,-1)); return c,(s-p)%4
rng=np.random.default_rng(5)
for d,n in((1,301),(2,161)):
  o=n//2
  for kind in('none','dist 6','dist 7','random'):
    P=[]
    bg=rng.integers(0,4,(2,)+(n,)*d)
    for rec in(0,1):
        p=np.zeros((n,)*d,int); c=p.copy()
        if kind=='random': p,c=bg[0].copy(),bg[1].copy()
        if rec: c[(o,)*d]=(c[(o,)*d]+2)%4
        if kind[:4]=='dist': 
            i=[o]*d; i[0]-=int(kind[-1]); c[tuple(i)]=(c[tuple(i)]+1)%4
        P.append((p,c))
    out=[]
    for t in range(1,61):
        P=[st(*x) for x in P]
        if t in(5,20,40,60):
            D=(P[0][0]!=P[1][0])|(P[0][1]!=P[1][1]); w=np.argwhere(D)-o
            out.append((t,int(D.sum()),int(abs(w).max()) if len(w) else 0))
    print('d',d,kind,'(t, cells differing, extent):',out)
