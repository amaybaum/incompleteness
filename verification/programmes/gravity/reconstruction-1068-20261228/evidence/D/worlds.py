import numpy as np
pi=np.pi
def spread(a): a=np.array(a); return (a.max()-a.min())/(a.max()+a.min())
print('W1 Gaussian field: I per area for 100,110,111; ratios')
def W1(m,N):
    # graded grid u->k to resolve log at k=0: k=pi*(u-sin(2pi u)/(2pi))-type map on [0,2pi]
    u=(np.arange(N)+.5)/N; k=2*pi*(u-np.sin(2*pi*u)/(2*pi)); w=(1-np.cos(2*pi*u))/N
    K,Q=k[:,None],k[None,:]; W=w[:,None]*w[None,:]
    out=[]
    for a,t,d in [(6+m*m-2*np.cos(K)-2*np.cos(Q),1.+0*K*Q,1),(6+m*m-2*np.cos(Q),2*abs(np.cos(K/2))+0*Q,2**-.5),(6+m*m+0*K*Q,abs(1+np.exp(1j*K)+np.exp(1j*Q)),3**-.5)]:
        c=a/(2*np.maximum(t,1e-300)); e2=(c+np.sqrt(np.maximum(c*c-1,0)))**-2
        out.append(d*(W*-.5*np.log1p(-np.minimum(e2,1-1e-16))).sum())
    return np.array(out)
for m in (20,3,1,.3,.1,.03,0):
    for N in ((400,1600) if m==0 else (1200,)):
        o=W1(m,N); print(m,N,o,o/o[0])
o0=W1(0,1600)
for m in (.2,.1,.05): print('singular part: [I(m)-I(0)]/(m^2 ln m^2/16pi)',m,(W1(m,1600)-o0)/(m*m*np.log(m*m)/16/pi))
for m in (.2,.1): print(' two-scale coefficient of m^2 ln m^2 (x16pi):',m,16*pi*((W1(m,1600)-o0)/m**2-(W1(m/2,1600)-o0)/(m/2)**2)/np.log(4))
print('W2 walkers')
rng=np.random.default_rng(1)
dirs=np.vstack([[1,0,0],[1,1,0],[1,1,1],[1,.05,0],[1,.1,0],[1,.3,.1],[1,.5,0],[1,.5,.5],rng.normal(size=(12,3))]).astype(float); dirs/=np.linalg.norm(dirs,axis=1)[:,None]
for t in (4,16,64,256):
    N=64 if t<100 else 100
    k=2*pi*np.fft.fftfreq(N); c=np.cos(k)
    ph=(.5+(c[:,None,None]+c[None,:,None]+c[None,None,:])/6)**t
    p=np.fft.ifftn(ph).real; v=np.fft.fftfreq(N)*N
    f=lambda n: float((p*abs(n[0]*v[:,None,None]+n[1]*v[None,:,None]+n[2]*v[None,None,:])).sum())
    e=np.array([f(n) for n in dirs]); g=np.sqrt(2*t/6/pi)
    ep=.2/np.sqrt(t/6)/3; r=f(np.array([1,ep,0]))-f(np.array([1.,0,0]))
    print(t,'E/gauss 100,110,111',e[:3]/g,'spread',spread(e),'t*spread',t*spread(e),'| tilt %.4f cost/eps %.4f (1/pi=.3183); cost/(area prediction) %.2f'%(ep,r/ep,r/(e[0]*(np.sqrt(1+ep*ep)-1))))
print('W3 waves')
N=128; k=2*pi*(np.arange(N)+.5)/N-pi; c,s=np.cos(k),np.sin(k)
w=np.arccos((c[:,None,None]+c[None,:,None]+c[None,None,:])/3); sw=3*np.sin(w)
S=[s[:,None,None],s[None,:,None],s[None,None,:]]
V=[abs(sum(n[i]*S[i] for i in range(3))/sw/np.sqrt(sum(x*x for x in n))) for n in [(1,0,0),(1,1,0),(1,1,1)]]
for w0 in (np.inf,1,.5,.2,.1):
    W=np.exp(-w/w0) if w0<np.inf else 1+0*w
    a=[(W*x).sum()/W.sum()/2 for x in V]; print(w0,np.array(a),np.array(a)/a[0],'spread/w0^2',spread(a)/w0**2)
