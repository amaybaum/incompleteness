# density dependence of the response, wavelength 32, integers (no wrap)
from fit import *; import time
w0=np.arccos((np.cos(2*np.pi/32)+2)/3)
for bg,f in(('iid',None),('file','bg4_32m1.txt')):
  for eps,ns in((1,150),(.3,400),(.1,900),(.03,900)):
    t0=time.time();d=run((32,)*3,0,bg,1,eps,(1,0,0),56,1,'d',2,ns,f)
    b=fit(d,w0)
    print(bg,'eps=%.2f'%eps,'w/w0=%.3f damp=%.4f A=%.2f B=%.2f chi2=%.1f/%d'%(b[1:5]+(b[0],b[5])),'secs %.0f'%(time.time()-t0),' '.join('%d:%.2f+-%.2f(%.2f)'%(r[0],r[2],r[3],r[1]) for r in d[::4]),flush=True)
