import numpy as np
pi=np.pi
# hiding law: D = sum u/4 + sum u^2/32 - (1/48) sum_{i<j} u_i u_j with u=1-cos k (paper identity) 
r=np.random.default_rng(3); k=r.uniform(-pi,pi,(1000,3)); c=np.cos(k); u=1-c
pairs=[(0,1),(0,2),(1,2)]
D1=2*13/96*u.sum(1)+4/192*sum(1-c[:,i]*c[:,j] for i,j in pairs)-2/128*(1-np.cos(2*k)).sum(1)
D2=u.sum(1)/4+(u**2).sum(1)/32-sum(u[:,i]*u[:,j] for i,j in pairs)/48
print('identity err',abs(D1-D2).max())
# waves equally filled, two grids unlike the author's
for N in (90,150):
    q=2*pi*(np.arange(N)+.5)/N-pi; C,S=np.cos(q),np.sin(q)
    w=np.arccos((C[:,None,None]+C[None,:,None]+C[None,None,:])/3); s=3*np.sin(w); sx=[S[:,None,None],S[None,:,None],S[None,None,:]]
    a=[abs(sum(n[i]*sx[i] for i in range(3))/s).mean()/np.linalg.norm(n) for n in ((1,0,0),(1,1,0),(1,1,1))]; print('waves',N,a[1]/a[0],a[2]/a[0])
# plane kick, cubic law along axis: weight ahead of c t (smooth step in displacement velocity)
for t in (100,1000,10000):
    N=4*t+64; q=2*pi*np.fft.fftfreq(N); w=np.arccos((2+np.cos(q))/3); x=np.fft.ifft(np.cos(w*t)).real; pos=abs(np.fft.fftfreq(N)*N); c0=3**-.5
    print('t',t,'share of sum x^2 ahead of c t: %.4f'%((x[pos>c0*t]**2).sum()/(x**2).sum()),' ahead of 1.05 c t: %.2e'%((x[pos>1.05*c0*t]**2).sum()/(x**2).sum()))
