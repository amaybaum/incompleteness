# Own test of the opposite-mover world (D8, P5). Any kinds; H = sum g_ab |R_a|^2 |L_b|^2 (opp) or n_a n_b (all) or same movers only (same).
# Response matrix Ghat(k,t) = <psi(t)psi0^+><psi0 psi0^+>^-1 ; fit  Z exp(-(Gam+i nu)t) [turn(M) shift(s k)]^t with complex M and s.
# s = 1 : speed^2 = M cot M, i.e. nothing but the mass changes the speed.
import numpy as np,sys,time
def step(p,m,g,mode):
    c=np.cos(m).astype('f4')[:,None,None];s=(-1j*np.sin(m)).astype('c8')[:,None,None]
    R,L=c*p[:,0]+s*p[:,1],s*p[:,0]+c*p[:,1]
    r,l=R.real**2+R.imag**2,L.real**2+L.imag**2
    if mode=='opp': a,b=l,r
    elif mode=='same': a,b=r,l
    else: a=b=r+l
    f=lambda x:np.exp(np.complex64(-1j)*np.tensordot(g,x,1).astype('f4'))
    if mode in('opp','same','all'): R=R*f(a);L=L*f(b)
    return np.stack([np.roll(R,1,-1),np.roll(L,-1,-1)],1)
def W(k,M,s):
    c,t=np.cos(M),-1j*np.sin(M);e=np.exp(-1j*s*k);f=np.exp(1j*s*k)
    return np.array([[e*c,e*t],[f*t,f*c]]).transpose(2,0,1)
def run(m,g,n,mode,T,N=2048,R=16,BL=8,t0=3,seed=1,km=.6,sec=9,late=True):
    m=np.array(m,float);K=len(m);g=np.array(g,'f4');g=np.diag(g) if g.ndim==1 else g;n=np.array(n,'f4')
    rng=np.random.default_rng(seed);k=2*np.pi*np.fft.fftfreq(N);sel=np.where(abs(k)<km)[0];ts=np.arange(t0,T+1,3)
    num=[];den=[];tt=time.process_time()
    while len(num)<BL and time.process_time()-tt<sec:
        z=rng.normal(size=(2,K,2,R,N)).astype('f4');p=(z[0]+1j*z[1])*np.sqrt(n/2)[:,None,None,None];p=p.astype('c8')
        F=lambda p:np.fft.fft(p,axis=-1)[...,sel]
        a0=F(p);den.append(np.einsum('aurk,avrk->akuv',a0,a0.conj()));o=[]
        for t in range(1,T+1):
            p=step(p,m,g,mode)
            if t in ts:o.append(np.einsum('aurk,avrk->akuv',F(p),a0.conj()))
        num.append(np.array(o))
    num=np.array(num);den=np.array(den);B=len(num)
    def band(ix,a,tl,kmax=.4):   # D8-type estimator: phase slope of the free bands
        G=num[ix][:,:,a].sum(0)@np.linalg.inv(den[ix][:,a].sum(0));kk=k[sel];w,v=np.linalg.eig(W(kk,m[a],1));om=-np.angle(w);o=np.argsort(-om,1)
        om=np.take_along_axis(om,o,1);v=np.take_along_axis(v,o[:,None,:],2);c=np.einsum('kub,tkuv,kvb->tkb',v.conj(),G,v)*np.exp(1j*om[None]*ts[:,None,None])
        q=(ts>=tl[0])&(ts<=tl[1]);X=[];Y=[];ed=np.sqrt(np.linspace(0,kmax**2,6))
        for i in range(5):
            S=(abs(kk)>=ed[i])&(abs(kk)<ed[i+1]);ph=np.unwrap(np.angle(c[:,S].mean(1)),axis=0)[q];sl=-np.polyfit(ts[q],ph,1)[0];O=om[S,0].mean()
            X.append((kk[S]**2).mean());Y.append((O+(sl[0]-sl[1])/2)**2-O**2)
        return np.polyfit(X,Y,1)
    def binfit(ix,a,tl):
        D=np.linalg.inv(den[ix][:,a].sum(0));q=(ts>=tl[0])&(ts<=tl[1]);tq=ts[q];G=num[ix][:,q,a].sum(0)@D;out=[]
        kk=k[sel];ed=np.sqrt(np.linspace(0,.36,6))
        for i in range(5):
            S=(abs(kk)>=ed[i])&(abs(kk)<ed[i+1]);x=np.array([m[a],0,0,float((g[a]*n).sum())*(2 if mode=='all' else 1),0,0])
            def mod(x):
                U=W(kk[S],x[0]+1j*x[1],1);return np.array([np.exp(x[4]+1j*x[5]-(x[2]+1j*x[3])*t)*np.linalg.matrix_power(U,int(t)) for t in tq])
            for _ in range(15):
                f=mod(x);J=np.array([(mod(x+h)-f).ravel()/1e-4 for h in np.eye(6)*1e-4]);r=(G[:,S]-f).ravel()
                J=np.hstack([J.real,J.imag]).T;dx=np.linalg.lstsq(J,np.hstack([r.real,r.imag]),rcond=None)[0];x=x+np.clip(dx,-.05,.05)
                if abs(dx).max()<1e-6:break
            Om=np.arccos(np.cos(x[0])*np.cos(kk[S]));out.append([(kk[S]**2).mean(),(Om**2-np.arccos(np.cos(m[a])*np.cos(kk[S]))**2).mean(),x[2]])
        o=np.array(out);return np.append(np.polyfit(o[:,0],o[:,1],1),[o[0,2],o[4,2]])
    def fit(ix,a,x=None):
        D=np.linalg.inv(den[ix][:,a].sum(0));G=num[ix][:,:,a].sum(0)@D  # t,k,2,2
        def mod(x):
            U=W(k[sel],x[0]+1j*x[1],x[2]+1j*x[3]);P=np.linalg.matrix_power
            return np.array([np.exp(x[6]+1j*x[7]-(x[4]+1j*x[5])*t)*P(U,int(t)) for t in ts])
        if x is None:x=np.array([m[a],0,1,0,0,float((g[a]*n).sum())*(2 if mode=='all' else 1),0,0])
        for _ in range(12):
            f=mod(x);J=np.array([(mod(x+h)-f).ravel()/1e-4 for h in np.eye(8)*1e-4]);r=(G-f).ravel()
            J=np.hstack([J.real,J.imag]).T;dx=np.linalg.lstsq(J,np.hstack([r.real,r.imag]),rcond=None)[0]
            x=x+np.clip(dx,-.1,.1)
            if abs(dx).max()<1e-7:break
        return x,np.sqrt((abs(G-mod(x))**2).mean()),np.sqrt((abs(G)**2).mean())
    print(f"mode={mode} n={n.tolist()} g={g.tolist()} T={T} blocks={B}")
    for a in range(K):
        x,res,sz=fit(np.arange(B),a);J=np.array([fit(np.delete(np.arange(B),i),a,x)[0] for i in range(B)]);e=np.sqrt((B-1)*J.var(0))
        c2=x[2]**2*x[0]/np.tan(x[0])
        print(f"  m={m[a]}: s-1={x[2]-1:+.5f}+-{e[2]:.5f}  Im s={x[3]:+.4f}  M={x[0]:.4f}+-{e[0]:.4f} ImM={x[1]:+.4f}  fade={x[4]:.4f} (ln|1+ign|={sum(np.log(1+(g[a]*n)**2))/2:.4f})  c2={c2:.4f}  misfit={res/sz:.3f}")
        for tl in ((3,18),(6,39),(6,30)):
            if tl[1]>T: continue
            G8=np.array_split(np.arange(B),min(B,8));x=band(np.arange(B),a,tl);J=np.array([band(np.setdiff1d(np.arange(B),i),a,tl) for i in G8]);e=np.sqrt((len(G8)-1)*J.var(0))
            print(f"     bands, t={tl[0]}..{tl[1]}: shift of c2 {x[0]:+.4f}+-{e[0]:.4f} of M2 {x[1]:+.4f}")
        for tl in ((t0,ts[-1]),)+(((T//2,ts[-1]),) if late else ()):
            G8=np.array_split(np.arange(B),min(B,6));x=binfit(np.arange(B),a,tl);J=np.array([binfit(np.setdiff1d(np.arange(B),i),a,tl) for i in G8]);e=np.sqrt((len(G8)-1)*J.var(0))
            print(f"     bins, t={tl[0]}..{tl[1]}: shift of c2 {x[0]:+.4f}+-{e[0]:.4f}  of M2 {x[1]:+.4f}+-{e[1]:.4f}  fade {x[2]:.4f} {x[3]:.4f}")
    print(f"  {time.process_time()-tt:.1f}s",flush=True)
if __name__=='__main__':
    for x in eval(sys.argv[1]):run(**x)
