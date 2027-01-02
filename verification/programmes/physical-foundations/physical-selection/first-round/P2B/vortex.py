import numpy as np,sys
from rules import *
def rwrap(d): return d-np.rint(d)
def relax(R,L,n=4000):
    # real field in units of q, square loop of side R in the plane between z=L/2-1 and L/2
    x=np.arange(L)-L/2+.5
    Xx,Yy,Zz=np.meshgrid(x,x,x,indexing='ij')
    # solid angle of rectangle seen from the site
    def corner(a,b): 
        d=np.sqrt((Xx-a)**2+(Yy-b)**2+Zz**2); return np.arctan((Xx-a)*(Yy-b)/(Zz*d))
    r=R/2
    Om=corner(-r,-r)-corner(r,-r)-corner(-r,r)+corner(r,r)
    u=Om/(4*np.pi)
    for _ in range(n):
        u=u+.12*sum(rwrap(np.roll(u,s,a)-u) for a in range(3) for s in (1,-1))
    return u
def vort(X,q):
    n=0;m=[]
    for a,b in ((0,1),(1,2),(0,2)):
        da=wrap(np.roll(X,-1,a)-X,q); db=wrap(np.roll(X,-1,b)-X,q)
        c=da+np.roll(db,-1,a)-np.roll(da,-1,b)-db
        w=np.abs(np.rint(c/q)).astype(int); n+=w.sum(); m.append(w)
    return n,m
if __name__=='__main__':
    L=32
    for R in (1,2,3,4,6,8):
        u=relax(R,L)
        q=100001; X=np.rint(u*q).astype(int)%q
        mx=max(np.abs(rwrap(np.roll(u,1,a)-u)).max() for a in range(3))
        print('R',R,'vorticity after relaxation',vort(X,q)[0],'expected',4*R,'largest link',round(mx,3))
