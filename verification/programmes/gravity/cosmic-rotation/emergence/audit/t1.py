from core import *
import time
# kernel check
rng=np.random.default_rng(1)
a,b=(rng.integers(0,8,(6,5,7)) for _ in 'ab')
s=Sim(8,a,b,0).to(9); 
for _ in range(9): a,b=b,numpy_step(8,a,b)
assert (s.a==a).all() and (s.b==b).all()
# 1. scattering identity
w=np.arange(-80,81)
def corr(w,t):
    if t<=-12: return r4(t)*(w==0)
    if t>=-6: return r4(t)*(w==-4)
    d={-11:{-1:1},-10:{-2:1,0:-1},-9:{-3:1,-1:-1},-8:{-4:1,-2:-1},-7:{-3:-1}}[t]
    return sum(v*(w==k) for k,v in d.items())
A=P(2,w,-40)+corr(w,-40);B=P(2,w,-39)+corr(w,-39)
for t in range(-39,80):
    A,B=B,step1(A,B); assert (B==P(2,w,t+1)+corr(w,t+1)).all(),t
print('scatter ok')
T=1628
def init(bits,w,t,extra=0):
    d=r4(t)*(abs(w)==72)+P(0,w,t)
    for i,x in enumerate(bits): d=d+P(i*T+(310 if x else 514),w,t)+P(i*T+310,-w,t)
    return d
def field(d,nx=4,ny=4):
    x,y=np.meshgrid(np.arange(nx),np.arange(ny),indexing='ij')
    m=((-1)**y)*((x+y)%4==0)
    return 3+m[:,:,None]*d[None,None,:]
if __name__=='__main__':
    # full 3D, 4 rounds
    bits=[1,0,0,1]; n=len(bits)
    half=(n*T+600)//3+60; w=np.arange(-half,half)
    s=Sim(8,field(init(bits,w,-1)),field(init(bits,w,0)),0)
    o=half; t0=time.time()
    for i,bb in enumerate(bits):
        s.to(i*T+660); print(i,bb,s.b[0,0,o+72])
        s.to((i+1)*T); c=slice(o-90,o+91)
        t=(i+1)*T
        if i<n-1: assert (s.b[:,:,c]==field(init(bits,w,0))[:,:,c]).all() and (s.a[:,:,c]==field(init(bits,w,-1))[:,:,c]).all()
    print('3D rounds',n,time.time()-t0)
