import numpy as np
from r import *
L=4096;i=np.arange(L)
def proj(x,y,k,w,t):  # amplitude of right-moving wave a: x_t=Re a e^{i(kx-wt)}
    X=2*(x*np.exp(-1j*k*i)).mean();Y=2*(y*np.exp(-1j*k*i)).mean()
    return (Y-X*np.exp(-1j*w))/(np.exp(1j*w)-np.exp(-1j*w))*np.exp(1j*w*t)
print("identity",end=" ")
r=np.random.default_rng(0);x=r.integers(-50,50,L);y=r.integers(-50,50,L);ok=True
for F in(R1,R2):
    for t in range(50):
        z,_=F(x,y);res=3*(z+y)-S(x);ok&=E3(z,x)-E3(x,y)==(res*(z-y)).sum();x,y=z,x
print(ok)
for m in(127,63,31,15):
    k=2*np.pi*m/L;w=np.arccos((4+2*np.cos(k))/6);Tp=2*np.pi/w
    print("m",m,"lam",round(L/m,1),"period",round(Tp,1),"A=1/(2w):",round(.5/w,1),"lam^2/4pi^2",round(1/k**2,1))
    for A in(.5,1,2,5,10,30,100,300,1000,3000):
        f=A*np.cos(k*i);g=A*np.cos(k*i+w);out=[]
        for nm,F in(("R1",R1),("R2",R2))+((("U",U),) if A==30 else ()):
            x,y=(f,g) if nm=="U" else (np.rint(f).astype(np.int64),np.rint(g).astype(np.int64))
            e0=E3(x,y)/3/L;a0=proj(x,y,k,w,0);t=0;ln=[]
            for n in(1,5):
                while t<round(n*Tp):x,y=F(x,y);t+=1
                ln.append("%.2f"%abs(proj(x,y,k,w,t)/A-1) if nm!="U" else "%.0e"%abs(proj(x,y,k,w,t)/A-1))
            out.append(f"{nm} dO {ln} e0 {e0:.3g} e5 {E3(x,y)/3/L:.3g}")
        print("  A",A,"Aw %.2f Ak2 %.2f |"%(A*w,A*k*k)," | ".join(out))
m=63;k=2*np.pi*m/L;w=np.arccos((4+2*np.cos(k))/6)
for A in(10,100,1000):
    for nm,F in(("R1",R1),("R2",R2),("U",U)):
        x=A*np.cos(k*i);y=A*np.cos(k*i+w)
        if nm!="U":x=np.rint(x).astype(np.int64);y=np.rint(y).astype(np.int64)
        ts=[];es=[]
        for t in range(1,4001):
            x,y=F(x,y)
            if t%100==0 and t>=1000:ts.append(t);es.append(E3(x,y)/3/L)
        print("heat",A,nm,"rate",np.polyfit(ts,es,1)[0],"e(4000)",es[-1],"O",abs(proj(x,y,k,w,4000)/A))
