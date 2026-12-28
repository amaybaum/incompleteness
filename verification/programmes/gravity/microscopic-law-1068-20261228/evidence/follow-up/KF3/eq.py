import numpy as np
from math import *
a=np.fromfile('eq1').reshape(-1,2,4,2);D=a[...,0]+1j*a[...,1];D=D.reshape(len(D),2,4)
ev=4
def ac(z):
    n=len(z);F=np.fft.fft(z-0*z.mean(),2*n);c=np.fft.ifft(np.abs(F)**2)[:n].real/(n-np.arange(n));return c
def fit(C,w0,tm):
    t=np.arange(len(C))*ev;s=t<=tm;C=C[s]/C[0];t=t[s]
    def r(g,w):
        B=np.exp(-g*t)[:,None]*np.stack([np.cos(w*t),np.sin(w*t)],1);c=np.linalg.lstsq(B,C,rcond=None)[0];return ((C-B @ c)**2).sum()
    g,w=4e-4,w0*.994;dg,dw=3e-4,w0*.004
    for _ in range(14):
        G=g+dg*np.linspace(-1,1,5);W=w+dw*np.linspace(-1,1,5);M=[[r(x,y) for y in W] for x in G];i,j=np.unravel_index(np.argmin(M),(5,5));g,w=G[i],W[j];dg*=.6;dw*=.6
    return (0,g,w)
for nm,modes,w0 in(('wavelength 16',(0,1,2),acos((2+cos(pi/8))/3)),('wavelength 32',(3,),acos((2+cos(pi/16))/3))):
    for tm in(1000,2000):
        Cs=[[ac(D[h,c,m]) for c in(0,1) for m in modes] for h in(slice(0,len(D)//2),slice(len(D)//2,None))]
        g=[fit(np.mean(x,0),w0,tm) for x in Cs]; al=fit(np.mean([c[:2900] for c in Cs[0]+Cs[1]],0),w0,tm)
        print(nm,'window',tm,'Gamma %.2e (halves %.2e %.2e) w/w0 %.4f'%(al[1],g[0][1],g[1][1],al[2]/w0))
