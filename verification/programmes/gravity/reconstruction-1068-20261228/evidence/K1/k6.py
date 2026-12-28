import numpy as np
# smooth motion (body spread over ~3 cells with a smooth spline, unit total) against whole-cell steps
c=6**-.5
def B3(u): u=abs(u); return np.where(u<1,2/3-u*u+u**3/2,np.where(u<2,(2-u)**3/6,0))
def run(N,X,T,h,smooth):
    a=np.zeros((N,)*3); b=a.copy(); J=[]; o=N//2; s=slice(o-h,o+h+1); g=np.arange(N)-o; w0=B3(g.astype(float))
    for t in range(T):
        L=-6*b
        for ax in (0,1,2): L+=np.roll(b,1,ax)+np.roll(b,-1,ax)
        n=2*b-a+L/6
        if smooth: n+=B3(g-X(t))[:,None,None]*w0[None,:,None]*w0[None,None,:]
        else: n[o+int(np.floor(X(t)+.5)),o,o]+=1
        J.append(-L[s,s,s].sum()/6); a,b=b,n
    return np.array(J)
for v in (0,.3,.5,.6):
    tc=74; X=lambda t:v*c*(t-tc)
    r=run(80,X,tc+3,5,True)[tc-2:tc+3].mean(); q=run(80,X,tc+3,5,False)[tc-6:tc+3]
    print('v/c',v,'smooth: %.3f  paper artanh(v)/v %.3f | whole-cell steps, 9 ticks: %.2f..%.2f'%(r,np.arctanh(v)/v if v else 1,q.min(),q.max()))
