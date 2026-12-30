import numpy as np
from core import *
L=12
def wire(t,z,p=None):
    k=(z-t); m=k%4
    pv=0 if p is None else p(k)
    return np.where(m>=2,1,(t+pv)%2)
def go(errs,T,Z=480,p=None,zc=120,rand=None):
    z=np.arange(Z); a=np.zeros((L,L,Z),np.int32); b=a.copy()
    a[0,0]=wire(-1,z,p); b[0,0]=wire(0,z,p)
    A=Sim(2,a,b,0); 
    for (s,x,y,w) in errs: (a if s==0 else b)[x%L,y%L,zc+w]^=1
    B=Sim(2,a,b,0); H=[]
    for t in range(1,T+1):
        A.to(t);B.to(t); d=np.argwhere(A.b!=B.b); H.append((t,len(d),(d[:,2].min()-zc,d[:,2].max()-zc) if len(d) else None, sorted({(int(i[0]),int(i[1])) for i in d})[:6]))
    return H
if __name__=="__main__":
    for xy in [(0,0),(1,0),(1,1),(2,0)]:
        for s in (0,1):
            for w in range(4):
                h=go([(s,*xy,w)],200); print(xy,s,w,[h[i] for i in (3,20,60,120,198,199)])
