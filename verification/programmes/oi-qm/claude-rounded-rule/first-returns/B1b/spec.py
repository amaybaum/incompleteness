import numpy as np
w0=2/27
def prof(f,L): 
  d=np.fromfile(f,dtype=np.int32).astype(float); T=len(d)//(3*L); return d[:3*L*T].reshape(T,3,L)
def an(f,L,name,edges):
  d=prof(f,L);T=d.shape[0];V=L**3
  F=np.fft.fft(d,axis=2)[:,:,:L//2+1]
  k=2*np.pi*np.arange(L//2+1)/L; w=np.arccos((np.cos(k)+2)/3)
  P=(abs(F)**2).mean(0)/(9*V)/w0          # equal-time power / (2/27)
  t=np.arange(T); res=np.zeros((3,L//2+1))
  for j in range(1,L//2+1):
    e=np.exp(1j*w[j]*t)
    for a in range(3):
      res[a,j]=(abs((F[:,a,j]*e).sum())**2+abs((F[:,a,j]*e.conj()).sum())**2)/2/T/(9*V)/w0
  print(name,'T',T,'k=0 power %.3g'%P[:,0].mean(),' wave mode kx=1: equal-time %.3g resonant %.3g'%(P[0,1],res[0,1]))
  for lo,hi in zip(edges[:-1],edges[1:]):
    s=slice(lo,hi);n=(min(hi,L//2+1)-lo)*3
    print('  n=%d..%d |k|^2=%.2e..%.2e equal-time %.4g  resonant %.4g +- %.2g'%(lo,hi-1,k[lo]**2,k[min(hi-1,L//2)]**2,P[:,s].mean(),res[:,s].mean(),res[:,s].mean()/np.sqrt(2*n)))
an('s0big.bin',256,'warm rounded L=256',[1,2,4,8,16,32,64,129])
for r,nm in ((0,'rounded'),(2,'iid'),(3,'links')): an('s%d.bin'%r,64,'warm %s L=64'%nm,[1,2,4,8,16,33])
for L in (64,256,1024):
  d=np.fromfile('c%d.bin'%L,dtype=np.int32).reshape(-1,L+2)[:,:L].astype(float); T0=2*np.pi/np.arccos((np.cos(2*np.pi/L)+2)/3)
  for a,b in ((0,T0/8),(T0/8,T0),(T0,4096)):
    F=np.fft.fft(d[int(a):int(b)],axis=1); P=(abs(F)**2).mean(0)/9/L/w0
    print('cold line L=%d B=2 ticks %d..%d: power of planar r per plane / (2/27), harmonics 0-8:'%(L,a,b),np.round(P[:9],2),' mean n=9..L/2 %.3f'%P[9:L//2].mean())
