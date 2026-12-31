# second program: confirm C++ examples at spacing 12, and the narrow class "one starting mark of one of the seven signals is flipped"
import sys, itertools
from world import *
def runw(sig,flips,T):
    a,b=bg(0),bg(1)
    for X,Y,d,h,t in sig: a[X+c,Y+c,z0+h-d*t]^=1; b[X+c,Y+c,z0+h-d*(t-1)]^=1
    for X,Y,Z,t in flips:
        if t==0:a[X+c,Y+c,Z+z0]^=1
        if t==1:b[X+c,Y+c,Z+z0]^=1
    for t in range(2,T+1):
        a,b=b,step(a,b,t)
        for X,Y,Z,tt in flips:
            if tt==t:b[X+c,Y+c,Z+z0]^=1
    A,B=a!=bg(T-1),b!=bg(T)
    return lambda X,Y,h:any(B[X+c,Y+c,z0+h-e] and A[X+c,Y+c,z0+h-1-e] for e in(0,2))
def S(d,in1,in2):
    T2=T0+2+d
    s1=[(1,0,1,0,T0),(-1,0,1,0,T0),(0,1,-1,0,T0),(0,-1,-1,0,T0)]; s2=[(0,-3,1,d,T2),(1,-2,-1,d,T2),(-1,-2,-1,d,T2)]
    return [s for i,s in enumerate(s1) if i==3 or in1>>i&1],[s for i,s in enumerate(s2) if i==2 or in2>>i&1],T2,s1+s2
def test(d,in1,in2,fl):
    a,b,T2,_=S(d,in1,in2); w=bin(in1).count('1')>=2; e=w+bin(in2).count('1')>=2
    f=runw(a,fl,T2)(0,-1,d)==w; s=runw(a+b,fl,T2+9)(-1,-2,d+7)==e
    ctl=runw(([(0,-1,1,d,T2)] if w else [])+b,fl,T2+9)(-1,-2,d+7)==e
    return f,s,ctl
if __name__=='__main__':
    m=sys.argv[1]
    if m=='ex':
        for l in []:
            v=list(map(int,l.split('<')[0].split())); print('spacing 12 example',v[:6],'first right, linked right, fed clean right =',test(12,v[0],v[1],[tuple(v[2:6])]),' without the error',test(12,v[0],v[1],[]))
    else:
        d=int(m)
        for in2 in(1,2):
            n=f=x=0
            for in1 in range(8):
                for q in S(d,in1,in2)[3]:
                    for t in(0,1):
                        r=test(d,in1,in2,[(q[0],q[1],q[3]-q[2]*(q[4]-t),t)]); n+=1; f+=not r[0]; x+=r[0] and not r[1]
            print('spacing',d,'second inputs',in2,'cases',n,'first wrong',f,'first right, second wrong',x,flush=True)
