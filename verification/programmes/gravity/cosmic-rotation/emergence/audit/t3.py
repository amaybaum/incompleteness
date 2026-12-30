from t1 import *
# finite transverse extent: only sites with |x|,|y|<=K carry the pattern.  sheet: only x+y==0 or whole plane pattern
def patch(d,N,K,sheet):
    x,y=np.meshgrid(np.arange(N)-N//2,np.arange(N)-N//2,indexing='ij')
    m=((-1)**(y%2))*((x+y==0) if sheet else ((x+y)%4==0))*(abs(x)<=K)*(abs(y)<=K)
    return 3+m[:,:,None]*d[None,None,:]
h=330;w=np.arange(-h,h)
for sheet in (True,False):
  for K in (4,8,16,32,48):
    N=2*K+24; out=[]
    for bit in (1,0):
        a,b=init([bit],w,-1),init([bit],w,0)
        s=Sim(8,patch(a,N,K,sheet),patch(b,N,K,sheet),0)
        # time at which centre line first deviates from 1D
        first=None
        for t in range(1,661):
            a,b=b,step1(a,b); s.to(t)
            if first is None and (s.b[N//2,N//2]!=3+b).any(): first=t; wh=np.argwhere(s.b[N//2,N//2]!=3+b)[0,0]-h
        out.append((first,wh if first else None,int(s.b[N//2,N//2,h+72]),3+int(b[h+72])))
    print('sheet' if sheet else 'plane','K',K,out,flush=True)
