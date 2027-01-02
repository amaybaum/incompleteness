import numpy as np,sys
from r import *
def grid(L,d): return np.meshgrid(*[np.arange(L)]*d,indexing='ij')
r=np.random.default_rng(3)
def dith(f): return np.floor(f+r.random(f.shape)).astype(np.int64)
def amp(x,y,ph,w,t):
    X=2*(x*ph.conj()).mean();Y=2*(y*ph.conj()).mean()
    return (Y-X*np.exp(-1j*w))/(2j*np.sin(w))*np.exp(1j*w*t)
if 'a' in sys.argv[1]:
    L=48;g=grid(L,3);n=(2,1,1);k=[2*np.pi*a/L for a in n];w=np.arccos(sum(np.cos(a) for a in k)/3)
    p=sum(a*b for a,b in zip(k,g));ph=np.exp(1j*p);print("d3 w",w,"period",2*np.pi/w)
    for nm,F in(("R1",R1),("R2",R2)):
        for A in(10,100):
            x=dith(A*np.cos(p));y=dith(A*np.cos(p+w));V=L**3;ts=[];es=[];xs=[]
            for t in range(0,401):
                if t%25==0:
                    a=amp(x,y,ph,w,t);h=x-(a*np.exp(-1j*w*t)*ph).real
                    ts.append(t);es.append(E3(x,y)/3/V);xs.append(h.var())
                x,y=F(x,y)
            print(nm,A,"Aw %.2f"%(A*w),"e rate",np.polyfit(ts[4:],es[4:],1)[0],"var x rate",np.polyfit(ts[4:],xs[4:],1)[0],"e0,e400",es[0],es[-1],"O",abs(a/A))
if 'b' in sys.argv[1]:
    L=8192;i=np.arange(L)-L//2
    for nm,F in(("R1",R1),("R2",R2)):
        x=np.rint(100*np.exp(-i**2/3200)*np.cos(.2*i)).astype(np.int64);y=x.copy();E0=E3(x,y)/3;s2=2/27*(1 if nm=="R1" else 2);acc=0
        for t in range(1,4001):
            if t%10==1: act=((x|y)!=0).sum()
            acc+=act;x,y=F(x,y)
            if t in(50,200,500,1000,2000,4000):
                E=E3(x,y)/3;print("spark d1",nm,t,"E0",E0,"E",E,"active",act,"ratio",(E-E0)/(s2*acc))
    L=80;g=grid(L,3);R=sum((a-L//2)**2 for a in g);x=np.rint(100*np.exp(-R/32)*np.cos(.5*np.sqrt(R))).astype(np.int64);y=x.copy();E0=E3(x,y)/3;acc=0
    for t in range(1,61):
        act=((x|y)!=0).sum();acc+=act;x,y=R1(x,y)
        if t%10==0:print("spark d3",t,"E0",E0,"E",E3(x,y)/3,"active",act,"ratio",(E3(x,y)/3-E0)/(2/27*acc))
if 'c' in sys.argv[1]:
    L=24;g=grid(L,3);k=2*np.pi/24;w=np.arccos(np.cos(k));p=k*(g[0]+g[1]+g[2]);ph=np.exp(1j*p)
    for q in(32,64,128):
        c=lambda z:(z+q//2)%q-q//2
        x=c(dith(q/8*np.cos(p)));y=c(dith(q/8*np.cos(p+w)));T=int(1.2*q*q);last=0;log=[];st=max(1,q*q//400)
        for t in range(T+1):
            if t%st==0:
                O=abs(amp(x,y,ph,w,t))/(q/8)
                if O>.5:last=t
                if t%(st*40)==0:log.append((round(t/q/q,2),round(O,2),round(x.var()/(q*q/12),2)))
            x,y=R1(x,y);x=c(x)
        print("wrap q",q,"last O>1/2 at t/q^2",last/q/q,log)
