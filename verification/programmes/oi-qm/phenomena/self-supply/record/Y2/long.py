from gate import *
"""long random words through one gate; exact firing law; 256 random words each"""
rng=np.random.default_rng(11)
for L,per in((60,4),(60,3),(40,6)):
    n=256; a=[int.from_bytes(rng.integers(0,256,32,dtype=np.uint8).tobytes(),'little') for _ in range(L)]; A=[arr(v,n) for v in a]; full=(1<<n)-1; W=({},{}); first=10
    for j in range(L):
        m=first+j*per; mover(W,(1,0),-m,1,a[j]); mover(W,(0,1),m,-1,full); mover(W,(0,-1),m,-1,full)
    want={}
    for j in range(L):
        tick=first+j*per+1+2*sum((A[i].astype(int) for i in range(j) if (j-i)*per%2==0),np.zeros(n,int))
        for i in np.nonzero(A[j])[0]: want.setdefault(int(tick[i]),set()).add(int(i))
    T=max(want)+20; bad=0
    for t in range(T):
        W=mstep(*W); v=arr(W[1].get((0,0,0),0),n) if (0,0,0) in W[1] else np.zeros(n); bad+=set(np.nonzero(v)[0].tolist())!=want.get(t+2,set())
    print('uses',L,'period',per,'ticks',T,'ticks at which the firing differs from the law:',bad,'marks within 12 at the end:',sum(1 for s in(0,1) for r in W[s] if abs(r[2])<=12),'columns',len({r[:2] for s in(0,1) for r in W[s]}),flush=True)
