import numpy as np
from r import *
r=np.random.default_rng(5)
def dith(f): return np.floor(f+r.random(f.shape)).astype(np.int64)
def amp(x,y,ph,w,t):
    X=2*(x*ph.conj()).mean();Y=2*(y*ph.conj()).mean()
    return (Y-X*np.exp(-1j*w))/(2j*np.sin(w))*np.exp(1j*w*t)
L=48;g=np.meshgrid(*[np.arange(L)]*3,indexing='ij');k=[2*np.pi*a/L for a in(2,1,1)];w=np.arccos(sum(np.cos(a) for a in k)/3);p=sum(a*b for a,b in zip(k,g));ph=np.exp(1j*p);ch=(-1)**(g[0]+g[1]+g[2])
for s in(0,1):
    x=dith(10*np.cos(p));y=dith(10*np.cos(p+w));ts=[];vs=[]
    for t in range(401):
        if t>=100 and t%20==0:
            h=x-(amp(x,y,ph,w,t)*np.exp(-1j*w*t)*ph).real;h=h-h.mean()-ch*(h*ch).mean();ts.append(t);vs.append(h.var())
        x,y=R1(x,y)
    print("T1 rate",np.polyfit(ts,vs,1)[0],"predicted",.758*2/27)
L=64;g=np.meshgrid(*[np.arange(L)]*3,indexing='ij');k=6*np.pi/64;w=np.arccos(np.cos(k));p=k*(g[0]+g[1]+g[2]);ph=np.exp(1j*p)
for q in(24,34,48):
    c=lambda z:(z+q//2)%q-q//2;o=[]
    for s in(0,1):
        x=c(dith(q/8*np.cos(p)));y=c(dith(q/8*np.cos(p+w)));last=None
        for t in range(int(.5*q*q)):
            if t%max(1,q*q//200)==0:
                if abs(amp(x,y,ph,w,t))/(q/8)<=.5:last=t;break
            x,y=R1(x,y);x=c(x)
        o.append(last and last/q/q)
    print("T2 q",q,o,flush=True)
L=4096;i=np.arange(L);k=2*np.pi*63/L;w=np.arccos((4+2*np.cos(k))/6);K=2*np.pi*np.fft.fftfreq(L);sy=(4+2*np.cos(K))/3
for nm,F in(("R1",R1),("R2",R2)):
    x=np.rint(300*np.cos(k*i)).astype(np.int64);y=np.rint(300*np.cos(k*i+w)).astype(np.int64)
    for t in range(2000):x,y=F(x,y)
    a=np.fft.fft(x);b=np.fft.fft(y);e=(abs(a)**2+abs(b)**2-sy*(a.conj()*b).real)/L/2000;e[[62,63,64,-62,-63,-64]]=np.nan
    for lo,hi in((.01,.05),(.05,.2),(.2,.8),(.8,3.15)):
        m=(abs(K)>lo)&(abs(K)<hi);print("T3",nm,lo,hi,np.nanmean(e[m]),"pred",2/27*(1 if nm=="R1" else (2-2*np.cos(K[m])).mean()))
