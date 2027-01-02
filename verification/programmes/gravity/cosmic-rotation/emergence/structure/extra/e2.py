# lifetime against alphabet: envelope of the response at wavelength 64/128, three background types
from fit import *; import time
for bg,f,par in(('iid',None,1),('file','bg4_16m1.txt',0)):
  for q,T,lam in((8,40,32),(12,60,64),(16,100,64),(24,240,64),(32,420,128)):
    t0=time.time();L=(lam,32,32);w0=np.arccos((np.cos(2*np.pi/lam)+2)/3)
    d=run(L,q,bg,par,1,(1,0,0),T,1,'d',2,{32:120,64:60,128:24}[lam],f)
    dinf=run(L,0,bg,par,1,(1,0,0),T,1,'d',2,{32:120,64:60,128:24}[lam],f)
    # correlated (same seeds) comparison: first time |a_q-a_inf|>0.25 persistently, and rms
    dev=np.abs(d[:,2]-dinf[:,2]); amp=np.array([np.abs(d[max(0,i-int(np.pi/w0/2)):i+int(np.pi/w0/2)+1,2]).max() for i in range(len(d))])
    i=np.argmax(dev>0.25) if (dev>0.25).any() else -1; j=np.argmax(amp<0.5) if (amp<.5).any() else -1
    print(bg,'q=%d'%q,'t(dev>.25)=%d'%d[i,0],'t(envelope<.5)=%d'%d[j,0],'dev time/q^2=%.3f'%(d[i,0]/q**2),'rms d^2 then %.2f bg %.2f'%(d[i,6],d[i,7]),'secs %.0f'%(time.time()-t0),flush=True)
