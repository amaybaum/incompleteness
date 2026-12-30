from fit import *; import time
for L,m,ns in((60,(1,0,0),30),(84,(1,1,0),12),(108,(1,1,1),7)):
  w0=np.arccos(sum(np.cos(2*np.pi*x/L) for x in m)/3)
  for q,T in((16,48),(32,120)):
    d=run((L,)*3,q,'code',0,1,m,T,1,'d',3,ns); b=fit(d,w0)
    print(m,'lam %.0f q=%d'%(L/np.sqrt(sum(m)),q),'w/w0=%.3f damp=%.4f A=%.2f B=%.2f chi2=%.1f/%d bg rms %.3f'%(b[1:5]+(b[0],b[5],d[0,7])),' '.join('%d:%.2f+-%.2f(%.2f)'%(r[0],r[2],r[3],r[1]) for r in d[::5]),flush=True)
w0=np.arccos((np.cos(2*np.pi/36)+2)/3)
for eps in(.3,.1,.03):
    d=run((36,)*3,0,'code',0,eps,(1,0,0),64,1,'d',2,400,);b=fit(d,w0)
    print('eps',eps,'w/w0=%.3f damp=%.4f A=%.2f B=%.2f chi2=%.1f/%d'%(b[1:5]+(b[0],b[5])),' '.join('%d:%.2f+-%.2f(%.2f)'%(r[0],r[2],r[3],r[1]) for r in d[::4]),flush=True)
