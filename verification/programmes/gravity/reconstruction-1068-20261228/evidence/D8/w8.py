import numpy as np,sys
rng=np.random.default_rng(3);N=2048;R=8;th=0.;m=np.array([.1,.3]) if len(sys.argv)<6 else np.array(eval(sys.argv[5]));SC=len(sys.argv)>6
def coin(p,t): # p[...,kind,chir,R,N]
    c,s=np.cos(t)[:,None,None],np.sin(t)[:,None,None]
    a,b=p[:,0],p[:,1]
    return np.stack([c*a-s*b,s*a+c*b],1)
def tick(p,g,kap):
    p=coin(p,np.array([th,th]));p[:,0]=np.roll(p[:,0],1,-1)
    p=coin(p,-th+m);p[:,1]=np.roll(p[:,1],-1,-1)
    rho=(p.real**2+p.imag**2).sum(1,keepdims=True)
    if SC:
        sg=2*(np.conj(p[:,0])*p[:,1]).imag*g[:,None,None];c,s=np.cos(sg),np.sin(sg)
        p=np.stack([c*p[:,0]-s*p[:,1],s*p[:,0]+c*p[:,1]],1)
    else: p=p*np.exp(-1j*g[:,None,None,None]*(p.real**2+p.imag**2)[:,::-1])
    if kap:
        s=(np.conj(p[0])*p[1]).imag.sum(0);c,s=np.cos(kap*s),np.sin(kap*s)
        p=np.stack([c*p[0]-s*p[1],s*p[0]+c*p[1]])
    return p
def white(n):
    z=(rng.normal(size=(2,2,R,N))+1j*rng.normal(size=(2,2,R,N)))/np.sqrt(2)
    return z*np.sqrt(np.array(n))[:,None,None,None]
k=2*np.pi*np.fft.fftfreq(N)
# free walk matrices, convention psi_k=fft
def free(ma):
    C=lambda t:np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
    U=np.zeros((N,2,2),complex)
    for i,q in enumerate(k):
        U[i]=np.diag([1,np.exp(1j*q)])@C(-th+ma)@np.diag([np.exp(-1j*q),1])@C(th)
    return U
sel=np.where(abs(k)<.4)[0]
bands=[]
for a in range(2):
    w,v=np.linalg.eig(free(m[a])[sel]); om=-np.angle(w); o=np.argsort(-om,1)
    om=np.take_along_axis(om,o,1);v=np.take_along_axis(v,o[:,None,:],2);bands.append((om,v))
if sys.argv[1]=='a':
    for kap in (.5,0.):
        p=white((1.5,.5));out=[]
        for t in range(401):
            if t in(0,5,20,50,100,200,400):out.append((t,[round(float(x),3) for x in (abs(p)**2).sum(1).mean((1,2))/2]))
            p=tick(p,np.array([.5,.5]),kap)
        print('kap',kap,out,flush=True)
else:
    g=np.array(eval(sys.argv[2]));kap=float(sys.argv[3]);BL=int(sys.argv[4]);T=40;t0=8
    acc=np.zeros((BL,2,2,len(sel),T+1),complex)
    p=white((1,1))
    def proj(p):
        f=np.fft.fft(p,axis=-1)[...,sel]/np.sqrt(N) # kind,chir,R,k
        return [np.einsum('kcb,crk->brk',np.conj(bands[a][1]),f[a]) for a in range(2)]
    for b in range(BL):
        a0=proj(p)
        for t in range(T+1):
            at=proj(p) if t%4==0 else None
            if at:
                for a in range(2): acc[b,a,:,:,t]=(at[a]*np.conj(a0[a])).mean(1)
            p=tick(p,g,kap)
    ts=np.arange(0,T+1,4);A=acc[...,ts]
    def fit(A):
        res=[]
        for a in range(2):
            om=bands[a][0]; D=A[a]*np.exp(1j*om.T[...,None]*ts) # band,k,t demodulated
            # bins in k^2 (|k| even)
            K=abs(k[sel]);ed=np.sqrt(np.linspace(0,.16,6));q=[];y=[];gam=[]
            for i in range(5):
                s=(K>=ed[i])&(K<ed[i+1]);c=D[:,s].mean(1);j=ts>=t0
                ph=np.unwrap(np.angle(c),axis=1);sl=[-np.polyfit(ts[j],ph[b][j],1)[0] for b in(0,1)]
                gam.append(np.mean([-np.polyfit(ts[j],np.log(abs(c[b][j])),1)[0] for b in(0,1)]))
                OmF=((om[s,0]-om[s,1])/2).mean();d=(sl[0]-sl[1])/2
                q.append((K[s]**2).mean());y.append((OmF+d)**2-OmF**2)
            c=np.polyfit(q,y,1);res+=[c[0],c[1],gam[0],gam[-1]]
        return np.array(res)
    G=8;gr=np.array([A[i::G].mean(0) for i in range(G)]);full=fit(A.mean(0))
    jk=np.array([fit(np.delete(gr,i,0).mean(0)) for i in range(G)]);er=np.sqrt((G-1)/G*((jk-jk.mean(0))**2).sum(0))
    dd=jk[:,0]-jk[:,4];ed=np.sqrt((G-1)/G*((dd-dd.mean())**2).sum())
    print('g',g,'kap',kap);print(' dC2,dM2,damp(k~0),damp(k~.4) kind1',full[:4].round(4),'kind2',full[4:].round(4));print(' err',er.round(4))
    print(' dC2_1-dC2_2 = %.4f +- %.4f'%(full[0]-full[4],ed),' N/site',(abs(p)**2).sum((0,1)).mean()/4)
    one=np.array([A[:,a].mean(0)[:, :, 1] for a in(0,1)])
