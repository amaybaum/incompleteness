"""which guide phases screen each column during a run"""
from base import *
z=np.arange(-150,151); r=np.array([1,0,-1,0])
def traj(pulses,oscs,t0,t1):
    f=lambda t: sum([pulse(z,t,c,s) if d=='R' else pulse(-z,t,c,s) for d,c,s in pulses]+[s*r[(t-w)%4]*(z==w) for w,s in oscs])
    a,b=f(t0-1),f(t0); T=[a,b]
    for t in range(t0+1,t1+1): a,b=step(a,b); T.append(b)
    return np.array(T),np.arange(t0-1,t1+1)
def screens(T,ts,ws):
    out={}
    for w in ws:
        d=T[:,w+150]
        ok=[g for g in (0,1,-1) if (abs(d+g*r[(ts-w)%4])<=1).all()]
        out[w]=ok
    return out
if __name__=="__main__":
    print('free',screens(*traj([('R',2,1)],[],-60,60),range(-6,7)))
    for c in (0,2):
      T,ts=traj([('R',c,1)],[(0,1)],-60,90)
      print(c,screens(T,ts,range(-8,9)))
    print('left free',screens(*traj([('L',2,1)],[],-60,60),range(-6,7)))
    T,ts=traj([('R',2,1)],[(0,1)],-60,90)
    for w in range(-8,5): print(w,[(int(t),int(v)) for t,v in zip(ts,T[:,w+150]) if v and -30<t<12])
    for C in range(0,12,2):
        T,ts=traj([('R',C,1),('L',0,1)],[],-60,90); print('head',C,screens(T,ts,range(-12,13)))
