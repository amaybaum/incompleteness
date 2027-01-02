import sys,numpy as np
from math import *
def tw(files,modes,L,ev,tw_=None):
    md=np.loadtxt(modes,dtype=int,ndmin=2);R=[]
    for g in files:
        a=np.fromfile(g).reshape(-1,len(md),2);R.append(a[...,0]+1j*a[...,1])
    R=np.array(R)
    for m,v in enumerate(md):
        k=2*pi*v/L;K=sqrt((k**2).sum());w0=acos(np.cos(k).mean());r=[]
        for z in R[:,:,m]:
            t=np.arange(len(z))*ev;q=z*np.exp(1j*w0*t)/z[0];per=max(1,int(round(pi/w0/ev)))
            q=np.convolve(q,np.ones(per)/per,'valid');tt=t[:len(q)];
            l=np.log(np.abs(q));ph=np.unwrap(np.angle(q));T1=tt<(tw_ or 1e9)
            r.append((-np.polyfit(tt[T1],l[T1],1)[0],-np.polyfit(tt[T1],ph[T1],1)[0]))
        r=np.array(r);G,dw=r.mean(0);n=len(r);e=r.std(0,ddof=1)/sqrt(n) if n>1 else (0,0)
        print(v,'k %.3f w/w0-1 %.6f(%.6f) Gamma %.3e(%.1e) nu %.3e(%.0e)'%(K,dw/w0,e[1]/w0,G,e[0],2*G/K**2,2*e[0]/K**2))
if __name__=='__main__': tw(sys.argv[5:],sys.argv[1],int(sys.argv[2]),int(sys.argv[3]),float(sys.argv[4]))
