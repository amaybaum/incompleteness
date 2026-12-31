# extra right-moving signals that an error leaves close to the output of the first voter (no second voter present)
from world import *
def heads(in1,fl,T):
    s1=[(1,0,1,0,T0),(-1,0,1,0,T0),(0,1,-1,0,T0),(0,-1,-1,0,T0)]
    a,b=bg(0),bg(1)
    for i,(X,Y,d,h,t) in enumerate(s1):
        if i==3 or in1>>i&1: a[X+c,Y+c,z0+h-d*t]^=1; b[X+c,Y+c,z0+h-d*(t-1)]^=1
    X,Y,Z,t0=fl
    if t0==1:b[X+c,Y+c,Z+z0]^=1
    for t in range(2,T+1):
        a,b=b,step(a,b,t)
        if t==t0:b[X+c,Y+c,Z+z0]^=1
    A,B=a!=bg(T-1),b!=bg(T)
    return {(int(X-c),int(Y-c),int(Z-z0-T)) for X,Y,Z in np.argwhere(B) if A[X,Y,Z-1]}
def companions(in1,fl):
    e1,e2=(heads(in1,fl,T)-heads(in1,(9,9,40,99),T) for T in(30,40))
    return {m for m in e1&e2 if -4<=m[1]<=0 and abs(m[0])<=2 and -26<=m[2]<=-2}
