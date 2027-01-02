"""general small 3-D exact runner. cells: dict (x,y)->guide s over w-range ; pulses on columns"""
import numpy as np
from base import pulse
r=np.array([1,0,-1,0])
class Box:
    def __init__(s,x0,x1,y0,y1,w0,w1): s.o=(x0,y0,w0); s.sh=(x1-x0+1,y1-y0+1,w1-w0+1); s.w=np.arange(w0,w1+1)
    def field(s,osc,pul,t):
        """osc: list (x,y,wlo,whi,s,ph): s*r(t-w-ph); pul: (x,y,'R'/'L',lag,sign)"""
        v=np.zeros(s.sh,int)
        for x,y,a,b,sg,ph in osc: v[x-s.o[0],y-s.o[1]]+=sg*r[(t-s.w-ph)%4]*((s.w>=a)&(s.w<=b))
        for x,y,d,c,sg in pul: v[x-s.o[0],y-s.o[1]]+=pulse(s.w if d=='R' else -s.w,t,c,sg)
        return v
def step3(a,b):
    m=np.zeros_like(b)
    for ax in range(3):
        m+=np.roll(b,1,ax)+np.roll(b,-1,ax)
    return b,(m+1)//3-a
def rest(bx,a,b,t): 
    out=[]
    for i,j,k in np.argwhere((a!=0)|(b!=0)): out.append((int(i)+bx.o[0],int(j)+bx.o[1],int(k)+bx.o[2],int(a[i,j,k]),int(b[i,j,k])))
    return out
def findlag(bx,a,b,t,x,y,guess=range(-60,200)):
    A=a[x-bx.o[0],y-bx.o[1]];B=b[x-bx.o[0],y-bx.o[1]]; res=[]
    for c in guess:
        for sg in (1,-1):
            pa,pb=pulse(bx.w,t-1,c,sg),pulse(bx.w,t,c,sg)
            if pa.any() and pb.any() and np.array_equal(A,pa) and np.array_equal(B,pb): res.append(('R',c,sg))
            pa,pb=pulse(-bx.w,t-1,c,sg),pulse(-bx.w,t,c,sg)
            if pa.any() and pb.any() and np.array_equal(A,pa) and np.array_equal(B,pb): res.append(('L',c,sg))
    return res
