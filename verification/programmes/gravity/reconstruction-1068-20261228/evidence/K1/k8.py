import numpy as np,sys
# Escape world: kept N AND kept sum of psi. Massless two-part walk + nonlinear phase step acting only on neighbour DIFFERENCES.
rng=np.random.default_rng(11);N=512;R=48;th=np.pi/4;cc,ss=np.cos(th),np.sin(th)
def lin(p):
    a,b=cc*p[0]-ss*p[1],ss*p[0]+cc*p[1]; a=np.roll(a,1,-1); a,b=cc*a+ss*b,-ss*a+cc*b; return np.stack([a,np.roll(b,-1,-1)])
def bond(p,g,o):
    q=np.roll(p,-o,-1) if o else p.copy(); d=(q[...,0::2]-q[...,1::2])/2**.5
    d=d*(np.exp(-1j*g*(d.real**2+d.imag**2).sum(0))-1)/2**.5
    q[...,0::2]+=d; q[...,1::2]-=d; return np.roll(q,o,-1) if o else q
def tick(p,g,kind):
    p=lin(p)
    if kind=='diff': return bond(bond(p,g,0),g,1)
    return p*np.exp(-1j*g*(p.real**2+p.imag**2).sum(0))
def white(): return (rng.normal(size=(2,R,N))+1j*rng.normal(size=(2,R,N)))/2**.5
J=np.array([4,8,16,32]);k=2*np.pi*J/N
def bands(q):
    C=lambda t:np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
    U=np.diag([1,np.exp(1j*q)])@C(-th)@np.diag([np.exp(-1j*q),1])@C(th); w,v=np.linalg.eig(U); o=np.argsort(np.angle(w)); return -np.angle(w[o[0]]),v[:,o[0]]
B=[bands(q) for q in k]
def proj(p):
    f=np.fft.fft(p,axis=-1); f=np.stack([f[...,J],np.conj(f[...,-J])*0+f[...,-J]]) if 0 else f[...,J]
    return np.stack([np.conj(B[i][1])@f[:,:,i]/N**.5 for i in range(len(J))])
def run(g,kind,BL,T):
    p=white();s0=p.sum(-1);A=np.zeros((BL,len(J),T+1),complex)
    for b in range(BL):
        a0=proj(p)
        for t in range(T+1):
            A[b,:,t]=(proj(p)*np.conj(a0)).mean(1); p=tick(p,g,kind)
    def fit(A):
        o=[]
        for i in range(len(J)):
            c=A[:,i].mean(0); ts=np.arange(T+1); amp=abs(c); m=(ts>=2)&(amp>.15); 
            if m.sum()<4: o+=[np.nan,np.nan];continue
            ph=np.unwrap(np.angle(c*np.exp(1j*B[i][0]*ts))); o+=[(B[i][0]-np.polyfit(ts[m],ph[m],1)[0])/k[i],-np.polyfit(ts[m],np.log(amp[m]),1)[0]]
        return np.array(o)
    f=fit(A);jk=np.array([fit(np.delete(A,range(j,BL,6),0)) for j in range(6)]);e=np.sqrt(5/6*((jk-jk.mean(0))**2).sum(0))
    print(kind,'g',g,'max change of sum/sqrt(N) %.1e'%(abs(p.sum(-1)-s0).max()/N**.5),'<|psi|^2> %.3f'%(abs(p)**2).mean())
    for i in range(len(J)): print('   k %.3f free speed %.4f | speed %.4f +- %.4f | fading per tick %.5f +- %.5f, /k^2 %.3f, fading/(ck) %.3f'%(k[i],B[i][0]/k[i],f[2*i],e[2*i],f[2*i+1],e[2*i+1],f[2*i+1]/k[i]**2,f[2*i+1]/(cc*k[i])),flush=True)
for g,kd,BL in ((.3,'diff',30),(1.5,'diff',30),(.3,'phase',12)): run(g,kd,BL,60)
# selection: coloured start
q=2*np.pi*np.fft.fftfreq(N)
for g in (1.5,):
    p=np.fft.ifft(np.fft.fft(white())*np.sqrt(1+.8*np.cos(q)));o=[]
    for t in range(301):
        if t in (0,5,20,100,300): 
            n=(abs(np.fft.fft(p))**2).mean((0,1))/N; o.append((t,'c1 %.3f'%((np.conj(p)*np.roll(p,-1,-1)).real.mean()/(abs(p)**2).mean()),'n(k<.4) %.2f n(k>2.7) %.2f'%(n[(abs(q)<.4)&(q!=0)].mean(),n[abs(q)>2.7].mean())))
        p=tick(p,g,'diff')
    print('selection g',g,o)
