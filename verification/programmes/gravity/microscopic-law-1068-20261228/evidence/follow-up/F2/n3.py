import numpy as np
def gl(n,a,b):
    x,w=np.polynomial.legendre.leggauss(n); return (b-a)/2*x+(a+b)/2,(b-a)/2*w
def F(d,T,nk,nth,kind):
    k,wk=gl(nk,0,1); 
    # angle on log-graded panels
    ed=np.concatenate([[0],np.pi*2.0**np.arange(-9,1)]); th=[];wt=[]
    for a,b in zip(ed[:-1],ed[1:]):
        x,w=gl(nth,a,b); th.append(x);wt.append(w)
    th=np.concatenate(th);wt=np.concatenate(wt)
    k1,k2,t=np.meshgrid(k,k,th,indexing='ij')
    W=wk[:,None,None]*wk[None,:,None]*wt[None,None,:]*(k1*k2)**(d-1)*np.sin(t)**(d-2)
    q=np.sqrt(np.maximum((k1-k2)**2+4*k1*k2*np.cos(t/2)**2,0)); ok=q<1
    s=k1+k2
    if kind=='free':   Om=4*k1*k2*np.sin(t/2)**2/(s+q)
    if kind=='concave':Om=4*k1*k2*np.sin(t/2)**2/(s+q)+0.2*(q**3-k1**3-k2**3)
    if kind=='sum':    Om=s+q
    return (W*ok*np.sinc(Om*T/2/np.pi)**2).sum()/(W*ok).sum()
Ts=np.array([100,300,1000,3000.])
for d in (2,3):
  for kind in ('free','concave','sum'):
    for nk,nth in ((60,24),(100,36)):
      f=np.array([F(d,T,nk,nth,kind) for T in Ts]); sl=np.diff(np.log(f))/np.diff(np.log(Ts))
      print(d,kind,nk,nth,f,'slopes',np.round(sl,3),flush=True)
