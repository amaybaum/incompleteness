from rk import *
d=2
def step(y):
    a=np.stack([np.roll(y[c],1 if c%2==0 else -1,axis=c//2) for c in range(4)])
    S=a.sum(0); return S//2-a[[1,0,3,2]]
def comp(y): return {'A':y.sum(0),'J1':y[0]-y[1],'J2':y[2]-y[3],'E':y[0]+y[1]-y[2]-y[3]}
par={'A':1,'J1':-1,'J2':-1,'E':1}
def run(removed,R,L):
    ks=[k for k in par if k[0]!=removed]; rs=box(2,R)
    def key(r,c,e): return max((r,c,e),(tuple(-x for x in r),e,c))
    lab=sorted({key(r,c,e) for r in rs if any(r) for c in ks for e in ks}|{key((0,0),c,e) for c in par for e in par})
    # odd combinations under inversion: X_c(n)X_e(n+r) -> par*X_c X_e at -r
    idx={x:i for i,x in enumerate(lab)}
    def f(y):
        q=comp(y); return [int((q[c]*np.roll(q[e],(-r[0],-r[1]),axis=(0,1))).sum()) for r,c,e in lab]
    M=[]
    for _ in range(len(lab)+20):
        y=4*rng.integers(-5,6,(4,L,L)); M.append([b-a for a,b in zip(f(y),f(step(y)))])
    M=np.array(M,dtype=np.int64); O=[]
    for x,i in idx.items():
        r,c,e=x; j=idx[key(tuple(-z for z in r),c,e)]; p=par[c]*par[e]
        if i<j: O.append(M[:,i]-p*M[:,j])
        elif i==j and p==-1: O.append(M[:,i])
    O=np.stack(O,1)
    print('removed',removed,'offsets',R,'L',L,'unknowns',len(lab),'conserved',len(lab)-rankmod(M),'odd',O.shape[1]-rankmod(O),flush=True)
for rem in('-','A','J','E'):
    run(rem,2,7)
for rem in('A','J','E'): run(rem,3,9)
