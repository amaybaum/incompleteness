import numpy as np,time
rng=np.random.default_rng(2)
# order of slots: +x,-x,+y,-y ; arrays [...,4,X,Y]
def step(a):
    S=a.sum(-3,keepdims=True);b=S//2-a[...,[1,0,3,2],:,:];o=np.where(S%2==0,b,a)
    r=np.empty_like(o)
    r[...,0,:,:]=np.roll(o[...,0,:,:],1,-2);r[...,1,:,:]=np.roll(o[...,1,:,:],-1,-2)
    r[...,2,:,:]=np.roll(o[...,2,:,:],1,-1);r[...,3,:,:]=np.roll(o[...,3,:,:],-1,-1);return r
# conservation incl. per-line momentum
a=rng.integers(-5,6,(4,10,12));b=a
for _ in range(500):b=step(b)
print('energy,S same',(a**2).sum()==(b**2).sum(),a.sum()==b.sum(),'row mom same',np.array_equal((a[0]-a[1]).sum(0),(b[0]-b[1]).sum(0)),'col',np.array_equal((a[2]-a[3]).sum(1),(b[2]-b[3]).sum(1)))
# literal W6: one unit of m on each cell of a square
def ringtest():
    L=60;c=30
    for m in(1,2,3,4):
        a=np.zeros((4,L,L),int)
        # cells A=(c,c): incoming +x:m,+y:-m ; B=(c-1,c-1): incoming -x:-m? choose from backward solution
        a[0,c,c]=m;a[2,c,c]=-m;a[1,c-1,c-1]=m;a[3,c-1,c-1]=-m
        s=a.copy();b=a
        for _ in range(2):b=step(b)
        per=np.array_equal(b,s)
        res=[]
        for ph in(0,1):
          for u in(1,-1,2):
            a=s.copy();a[1,c+6+ph,c]+=u;b=a
            for _ in range(20):b=step(b)
            ringleft=(b[:,c-1:c+1,c-1:c+1]**2).sum();un=b[1,c+6+ph-20,c]
            res.append((ph,u,int(ringleft),int(un)))
        # one unit per cell literally
        a=np.zeros((4,L,L),int);a[0,c-1,c-1]=m;a[2,c,c-1]=-m;a[1,c,c]=m;a[3,c-1,c]=-m;b=a
        for _ in range(20):b=step(b)
        print('m',m,'period2',per,'E',int((s**2).sum()),'(phase,unit,ring energy left,unit out)',res,'| one per cell: left',int((b[:,c-1:c+1,c-1:c+1]**2).sum()))
ringtest()
# ring lifetime in background
for rho in(.001,.01):
    n=300;L=40;T=int(1.5/rho/2.5) if rho<.005 else 100
    a=(rng.random((n,4,L,L))<rho)*rng.choice([-1,1],(n,4,L,L));c=20
    a[:,:,c-1:c+1,c-1:c+1]=0
    a[:,0,c,c]=1;a[:,2,c,c]=-1;a[:,1,c-1,c-1]=1;a[:,3,c-1,c-1]=-1
    s0=np.array([(b:=0)])
    alive=np.ones(n,bool);surv=[]
    for t in range(T):
        a=step(a).astype(int)
        if t%2: alive&=(a[:,0,c,c]==1)&(a[:,2,c,c]==-1)&(a[:,1,c-1,c-1]==1)&(a[:,3,c-1,c-1]==-1)
        surv.append(alive.mean())
    print('rho',rho,'survival at rho*t=.1,.2,.4',[(round(x/rho),float(surv[int(x/rho)-1])) for x in(.1,.2,.4)],'exp(-4 rho t)',np.exp(-4*np.array([.1,.2,.4])).round(3))
