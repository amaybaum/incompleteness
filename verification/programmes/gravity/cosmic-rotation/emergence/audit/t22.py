from core import *
# structured binary media: does the stripe medium (0,0,1,1) or the broadcast medium survive a small blob?
rng=np.random.default_rng(0);N=68;c=N//2
B=np.array([0,0,1,1])[np.arange(N)%4][None,:,None]*np.ones((N,1,N),int)
for q in(2,3,8):
  for kind in('one cell','5x5x5 random'):
    A=B.copy();D=B.copy()
    if kind=='one cell': D[c,c,c]^=1
    else:
        for z in(A,D): z[c-2:c+3,c-2:c+3,c-2:c+3]=rng.integers(0,q,(5,5,5))
    s=Sim(q,A,D,0);ref=Sim(q,B,B,0);o=[]
    for t in(10,20,30,60): s.to(t);ref.to(t);m=np.argwhere(s.b!=ref.b)-c;o.append((t,tuple(int(v) for v in abs(m).max(0)) if len(m) else 0,len(m)))
    print(q,kind,'medium stationary',bool((ref.b==B).all()),o)
