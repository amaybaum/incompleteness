# certificate search: tau, l0, l1 with 1-u0-v1 + tau[(u0v1+v0u1) - a u0u1 - c v0v1] + l0(a u0^2+c v0^2-2u0v0) + l1(a u1^2+c v1^2-2u1v1) >= 0 on |u|+|v|<=1 (b=1)
import numpy as np
from scipy.optimize import linprog
g=np.linspace(-1,1,21); pts=np.array([(u,v) for u in g for v in g if abs(u)+abs(v)<=1+1e-9]); n=len(pts)
I,J=[x.ravel() for x in np.meshgrid(range(n),range(n))]; u0,v0,u1,v1=pts[I,0],pts[I,1],pts[J,0],pts[J,1]
for a,c in [(0,0),(0,.5),(0,1),(0,2),(0,5),(.5,.5),(.5,1),(.5,1.5),(.9,.9),(.25,2),(.25,3),(1,.9),(.1,8)]:
    G=np.stack([u0*v1+v0*u1-a*u0*u1-c*v0*v1, a*u0**2+c*v0**2-2*u0*v0, a*u1**2+c*v1**2-2*u1*v1],1)
    # minimise t : max total 1+t with -(G x) - t <= 1-u0-v1
    r=linprog([0,0,0,1],A_ub=np.hstack([-G,-np.ones((len(G),1))]),b_ub=1-u0-v1,bounds=[(None,None)]*3+[(0,None)],method='highs')
    lo=[];hi=[]
    for k in range(3):
        for s,L in ((1,lo),(-1,hi)):
            q=linprog([s*(i==k) for i in range(3)],A_ub=-G,b_ub=1-u0-v1+1e-7,bounds=[(-50,50)]*3,method='highs'); L.append(round(float(s*q.fun),3) if q.status==0 else None)
    print("a,c",a,c,"excess",round(r.fun,5),"tau",lo[0],hi[0],"l0",lo[1],hi[1],"l1",lo[2],hi[2])
