from fit import *
import sys
W=1.5163860591
def f(tag,d,w0,tm=None):
    b=fit(d,w0,tm);print(tag,'w/w0=%.3f damp=%.4f A=%.2f B=%.2f chi2=%.1f/%d'%(b[1:5]+(b[0],b[5])),flush=True)
print('# heating of the unwrapped random background: rms^2 slope against W/27=%.4f'%(W/27))
for A in(1,2,4):
    d=run((64,)*3,0,'iid',A,1,(1,0,0),400,1,'d',50,2);print(A,((d[-1,7]**2-d[1,7]**2)/(d[-1,0]-d[1,0])).round(4))
print('# fixed q=12, growing wavelength, code vacuum')
for lam,ns in((12,200),(24,60),(36,40),(48,30),(72,20),(96,20)):
    w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);T=int(2*np.pi/w0)+2
    d=run((lam,36,36),12,'code',0,1,(1,0,0),T,1,'d',1,ns);h=int(np.pi/w0)
    print(lam,'half period %d: %.2f+-%.2f  full period %d: %.2f+-%.2f'%(h,d[h,2],d[h,3],2*h,d[2*h,2],d[2*h,3]),flush=True)
print('# per-run noise of the mode in a box lambda^3 at one full period, amplitude 1 (code vacuum, integers)')
for lam,ns in((24,200),(36,80),(48,60),(72,24)):
    w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);T=int(2*np.pi/w0)
    d=run((lam,)*3,0,'code',0,1,(1,0,0),T,1,'d',T,ns);print(lam,'%.3f'%(d[-1,3]*np.sqrt(ns)),flush=True)
print('# other directions, code vacuum q=32, 96^3')
for m in((2,1,0),(2,2,1),(3,1,0)):
    w0=np.arccos(sum(np.cos(2*np.pi*x/96) for x in m)/3); f(str(m),run((96,)*3,32,'code',0,1,m,100,1,'d',3,6),w0)
