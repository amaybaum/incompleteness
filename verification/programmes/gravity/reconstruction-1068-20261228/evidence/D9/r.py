import numpy as np
def rr(u):  # u/3 rounded, odd (nearest)
    return (u+1)//3
def S(x): return sum(np.roll(x,s,a) for a in range(x.ndim) for s in(1,-1))+(6-2*x.ndim)*x
def R1(x,y): return (S(x)+1)//3-y,x
def R2(x,y):
    o=2*x-y
    for a in range(x.ndim):
        f=rr(np.roll(x,-1,a)-x); o=o+f-np.roll(f,1,a)
    return o,x
def U(x,y): return S(x)/3-y,x
def E3(x,y): return 3*(x*x+y*y).sum()-(x*S(y)).sum()   # 3E, exact for integers
