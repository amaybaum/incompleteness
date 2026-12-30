import numpy as np, sys, itertools
from core import *
def pul(w,t,c): return P(c,w,t)
L=24; Z=140; zz=np.arange(Z)-Z//2
xx,yy=np.meshgrid(np.arange(L),np.arange(L),indexing='ij')
line=((xx+yy)%L==0)*(1-2*(yy%2))
def sheet(d): return (line[:,:,None]*d[None,None,:]).astype(np.int32)
def run(d0,d1,T,err=None,q=8,c=3):
    a=sheet(d0)+c; b=sheet(d1)+c
    if err:
        for (s,x,y,z,v) in err: (a if s==0 else b)[x%L,y%L,z+Z//2]+=v
    a%=q;b%=q
    s=Sim(q,a,b,0); s.to(T); return s.a,s.b
def difflist(A,B,lim=6):
    D=[]; 
    for k in (0,1):
        d=(B[k]-A[k]+4)%8-4
        for i in np.argwhere(d)[:200]: D.append((k,int((i[0]+L//2)%L-L//2),int((i[1]+L//2)%L-L//2),int(i[2]-Z//2),int(d[tuple(i)])))
    return D
if __name__=="__main__":
    # pulse alone, error in its path: outcome 0 same place, trace
    T=240
    c=60; p0,p1=pul(zz,-1,c),pul(zz,0,c)
    ref=run(p0,p1,T)
    out={}
    for x,y in [(0,0),(1,0),(0,-1),(1,1),(2,0),(1,-2),(3,0),(2,1)]:
      for s in (0,1):
        for v in (1,-1):
          for z in (0,1,2):
            r=run(p0,p1,T,[(s,x,y,z,v)]); D=difflist(ref,r)
            ini=(s,x,y,z,v)
            r0=run(0*p0,0*p1,T,[ini]); D0=difflist(run(0*p0,0*p1,T),r0)
            cls='same' if D==D0 else ('n=%d %s'%(len(D),D if len(D)<9 else ''))
            print(ini,cls)
