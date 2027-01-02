import numpy as np
rng=np.random.default_rng(4)
def step(a,d,tb=True):
    A=a.sum(1,keepdims=True);op=[c^1 for c in range(2*d)];r=a[:,op];b=np.where(A%d==0,A//d-r,a)
    if tb:
        s=(np.abs(a).sum(1,keepdims=True)==1);b=np.where(s,r,b)
    for c in range(2*d):b[:,c]=np.roll(b[:,c],1-2*(c%2),c//2+1)
    return b
def snd(d,shape,k,var,T,n,tb=True,B=None,marks=12):
    G=np.indices(shape);ph=2*np.pi*sum(k[j]*G[j]/shape[j] for j in range(d));K=2*np.pi*np.sqrt(sum((k[j]/shape[j])**2 for j in range(d)))
    B=B or .5*var**.5
    a=np.rint(var**.5*rng.standard_normal((n,2*d)+shape)+B*np.cos(ph)).astype(np.int16);o=[];sing=(np.abs(a).sum(1)==1).mean()
    for t in range(T+1):
        o.append(float((a.sum(1)*np.cos(ph)).mean()*2/(2*d*B)));a=step(a,d,tb)
    o=np.array(o)/o[0];G0=sing/d*4/(4*a.var()) if tb else 0
    # damped cosine fit
    t=np.arange(T+1);best=(9e9,)
    for g in np.linspace(0,.08,41):
        for c in np.linspace(.0,.9,46):
            Q=np.c_[np.exp(-g*t)*np.cos(c*K*t),np.exp(-g*t)*(np.sin(c*K*t)/(c*K) if c>0 else t)];x,*_=np.linalg.lstsq(Q,o,rcond=None);e=((Q@x-o)**2).sum()
            if e<best[0]:best=(e,g,c)
    print('d',d,'wavelength %.0f'%(2*np.pi/K),'k',k,'var',var,'TB' if tb else 'N ','singles %.4f'%sing,'fit speed %.2f decay/tick %.3f'%(best[2],best[1]),'telegraph: J-loss %.4f speed %.2f'%(G0,np.sqrt(max(0,1/d-(G0/2/K)**2))),'| amp at',[int(x) for x in t[::T//6]],o[::T//6].round(2),flush=True)
snd(2,(64,64),(1,0),1,180,30);snd(2,(64,64),(1,0),4,180,20);snd(2,(64,64),(1,1),1,130,30)
snd(2,(256,16),(1,0),1,720,30);snd(2,(256,16),(1,0),1,720,20,False);snd(2,(256,16),(1,0),4,720,20)
snd(3,(48,12,12),(1,0,0),1,160,12);snd(3,(24,24,24),(1,1,1),1,60,12)
