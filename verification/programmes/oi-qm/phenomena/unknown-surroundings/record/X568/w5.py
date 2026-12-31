from line import *
r=np.random.default_rng(1);NB=24;Q=4;W=400
x=r.integers(0,2,(W,NB),dtype=np.uint8)
def dev(up,src=True,Q=Q,T=None,x=x,nb=NB):
    T=T or 3*Q*(nb-1)+12; L=T+2*Q*nb+40
    o,n=start(L,len(x),src); put(o,n,L,[(2*Q+7+2*Q*m,up[:,m]) for m in range(nb) if up is not None],[(4+2*Q*m,x[:,m]) for m in range(nb)])
    out={}
    for t in range(2,T):
        o,n=step(o,n)
        if t>=10+3*Q and (t-10)%(3*Q)==0: out[(t-10)//(3*Q)]=n[:,L+3].copy()
    return out
want={j:x[:,j]&x[:,j-1] for j in range(1,NB)}
def err(out,k=None): return [round(float((out[j]!=want[j]).mean()),2) for j in sorted(out)]
print('normal',err(dev(x)))
c=x.copy(); c[:,8]^=1
print('copy of bit 8 flipped: errors at answers 1..',err(dev(c)))
print('independent word from below',err(dev(r.integers(0,2,x.shape,dtype=np.uint8))))
print('clock from below, every second slot',err(dev(np.broadcast_to((np.arange(NB)%2).astype(np.uint8),x.shape))))
# trivial device: no source, two streams, copy from below. find (cell,tick) with AND for every j
def triv(Q,src=False,nb=12,flip=None,off=7):
    x=np.array([[k>>i&1 for i in range(nb)] for k in range(4096)],np.uint8); y=x.copy()
    if flip is not None: y[:,flip]^=1
    T=2*Q*nb+8; L=T+4*Q*nb+40
    o,n=start(L,len(x),src); put(o,n,L,[(2*Q+off+2*Q*m,y[:,m]) for m in range(nb)],[(4+2*Q*m,x[:,m]) for m in range(nb)])
    H=[o,n]
    for t in range(2,T): o,n=step(o,n); H.append(n)
    return x,H,L
for Q2 in (3,4,5):
  for off in (1,3,5,7):
    x2,H,L=triv(Q2,off=off); f=[]
    for z in range(-8,12):
        for ph in range(2*Q2):
            js=[j for j in range(2,10) if ph+2*Q2*j<len(H)]
            if all((H[ph+2*Q2*j][:,L+z]==(x2[:,j]&x2[:,j-1])).all() for j in js): f.append((z,ph,len(js)))
    print('no source, Q',Q2,'off',off,'(cell, phase) that show new AND previous for all 4096 words:',f[:6])
    if f and Q2==4:
        z,ph,_=f[0]; x3,H,L=triv(Q2,off=off,flip=5); print('  flipped copy of bit 5: share wrong per answer',[round(float((H[ph+2*Q2*j][:,L+z]!=(x3[:,j]&x3[:,j-1])).mean()),2) for j in range(2,10)])
