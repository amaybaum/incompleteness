import random,time
import numpy as np
R=random.Random(21)
def run(plan,H):
    T=sum(o[0]=='show' for o in plan);nb=2+H+T;s=np.arange(2**nb);bit=lambda i:((s>>i)&1).astype(np.int8);t=0
    x=[bit(0)]+[0*bit(0) for _ in range(H)];p=[bit(1)]+[bit(2+i) for i in range(H)];hist=np.zeros_like(s)
    for o in plan:
        if o[0]=='gate':i,j=o[1:];x[i]=x[i]^x[j];p[j]=p[j]^p[i]
        elif o[0]=='turn':i=o[1];x[i],p[i]=p[i],x[i]
        elif o[0]=='three':i,j,k=o[1:];a,b,c=x[i],x[j],x[k];p[i]=p[i]^(b&c);p[j]=p[j]^(a&c);p[k]=p[k]^(a&b)
        else:i=o[1];hist|=x[i].astype(np.int64)<<t;p[i]=bit(2+H+t);t+=1
    c=np.bincount(hist*4+(s&3),minlength=4*2**T).reshape(-1,4);return c.max(1).sum()/2**nb
def rnd(H,T,cub):
    P=[];C=H+1
    for t in range(T):
        for _ in range(R.randrange(1,5)):
            r=R.random();i,j,k=R.sample(range(C),3)
            P.append(('gate',i,j) if r<.35 else ('turn',i) if r<.7 or not cub else ('three',i,j,k))
        P.append(('show',R.randrange(C)))
    return P
def shrink(P,H,v):
    ch=True
    while ch:
        ch=False
        for i in range(len(P)):
            Q=P[:i]+P[i+1:]
            if run(Q,H)>=v-1e-9:P=Q;ch=True;break
    return P
t0=time.process_time();best=None;n=hits=0
while time.process_time()-t0<9:
    H=R.choice((2,3));P=rnd(H,R.choice((4,5,6)),True);n+=1;v=run(P,H)
    if v>.5+1e-9:
        hits+=1;Q=shrink(P,H,v)
        if best is None or (-v,len(Q))<(-best[0],len(best[2])):best=(v,H,Q)
print('plans',n,'above 1/2:',hits,'; best, shortened:',best)
if best:
    print('   recomputed',run(best[2],best[1]),'; same plan without its three-cell gates',run([o for o in best[2] if o[0]!='three'],best[1]))
t0=time.process_time();n=0;m=0
while time.process_time()-t0<3.5:n+=1;m=max(m,run(rnd(3,6,False),3))
print('CONTROL two-cell gates only, 3 helpers, 6 shows:',n,'plans, max',m)
