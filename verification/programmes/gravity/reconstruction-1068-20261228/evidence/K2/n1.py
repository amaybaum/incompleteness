"""K2 on D17. Predictions before running.
A whole ticks: x'=2x-xb-(1/rho)Kx keeps form with det = det(K)det(1-K/(4rho))/det(rho): site weights DO get gradient energy, positive (B(q) falls with q).
B at OI's value w/rho=1/3 a slowly varying w/rho (mean kept) gives growing waves: max eig of K/rho > 4.
C link weights from site scale lam by geometric/arithmetic/harmonic mean: gradient coefficient .0316, .0524, .0108 (times T|grad ln lam|^2).
D the 46% misfit goes to 0 under u -> u + q^2 c u, multiple 0.0632."""
import numpy as np
L=8;N=L**3;ix=np.arange(N).reshape(L,L,L);z=np.arange(L);q=2*np.pi/L
def Kmat(link):
    K=np.zeros((N,N))
    for i in range(3):
        a=ix.ravel();b=np.roll(ix,-1,i).ravel();w=link(i).ravel();np.add.at(K,(a,a),w);np.add.at(K,(b,b),w);np.add.at(K,(a,b),-w);np.add.at(K,(b,a),-w)
    return K
one=np.ones((L,L,L));J=np.ones((N,N))/N;ld=lambda M:np.linalg.slogdet(M)[1]
# A
rng=np.random.default_rng(0)
w0=.25;K=Kmat(lambda i:w0*one);rho=np.exp(.05*rng.standard_normal(N));Ri=np.diag(1/rho);U=np.block([[np.eye(N)-Ri @ K,Ri],[-K,np.eye(N)]]) # (x,p)->x+R(p-Kx), p-Kx
H=np.block([[K,-K @ Ri/2],[-Ri @ K/2,Ri]]);print("A form kept, error",abs(U.T @ H @ U-H).max())
print("  det formula",ld(H+np.block([[J,0*J],[0*J,0*J]])),ld(K+J)-np.log(rho).sum()+ld(np.eye(N)-Ri @ K/4))
def B(q,w,M=96):
    k=2*np.pi*(np.arange(M)+.5)/M;a,b,c=np.meshgrid(k,k,k,indexing='ij',sparse=True);s=lambda c:1-w/4*(6-2*np.cos(a)-2*np.cos(b)-2*np.cos(c));return np.mean(1/(s(c)*s(c+q)))
for w in(.1,.25,.3):
    b0=B(0,w);g=[(b0-B(2*np.pi*m/96,w))/(2*np.pi*m/96)**2 for m in(1,2,3)];print("  w/rho",w,"F2 = T[-%.3f + %.4f q^2]|r_q|^2 (order-0 extra, gradient)"%((b0)/4,g[0]/4),np.round(np.array(g)/4,4))
# direct check of w=.25 at q=2pi/8
f=lambda e:ld(np.diag(np.exp(e*np.cos(q*z)[None,None,:]*one).ravel())-K/4)
h=.02;d2=(f(h)+f(-h)-2*f(0))/h**2/N
k=2*np.pi*np.arange(L)/L;a,b,c=np.meshgrid(k,k,k,indexing='ij');s=lambda c:1-w0/4*(6-2*np.cos(a)-2*np.cos(b)-2*np.cos(c))
print("  direct",d2,"formula",.5*(np.mean(1/s(c))-np.mean(1/(s(c)*s(c+q)))))
# B
for am in(0,.05,.2):
    lam=np.exp(am*np.cos(q*z))[None,None,:]*one;r=(1/lam).ravel();KK=Kmat(lambda i:one/3);S=np.diag(r**-.5) @ KK @ np.diag(r**-.5);print("B amplitude",am,"max eig of K/rho",round(np.linalg.eigvalsh(S)[-1],4))
# C  long box along z by transverse Fourier
M=32;Q=2*np.pi/M;zz=np.arange(M);kt=2*np.pi*(np.arange(24)+.5)/24
def F(am,mean):
    l=np.exp(am*np.cos(Q*zz));n=np.roll(l,-1);W={'geo':np.sqrt(l*n),'ari':(l+n)/2,'har':2*l*n/(l+n)}[mean];t=0
    A0=np.diag(W+np.roll(W,1));i=np.arange(M);A0[i,(i+1)%M]-=W;A0[(i+1)%M,i]-=W
    e=[(x,y) for x in kt for y in kt];mats=np.array([A0+np.diag(l*(4-2*np.cos(x)-2*np.cos(y))) for x,y in e]);return .5*(np.linalg.slogdet(mats)[1].mean()-np.log(l).sum())/M
for m in('geo','ari','har'):print("C",m,round((F(.1,m)+F(-.1,m)-2*F(0,m))/2/.01/(Q*Q/2)/ (1) ,4),"predicted",{'geo':.0316,'ari':.0524,'har':.0108}[m])
# D
G=.252731;M0=G*(np.eye(3)-1/3);b=np.array([[.0097,.0037,.0183],[.0037,.0097,.0183],[.0183,.0183,.0267]]);P=np.array([[0,.25,.25],[.25,0,.25],[.25,.25,.5]])
A=np.array([(E.T @ M0+M0 @ E).ravel() for E in np.eye(9).reshape(9,3,3)]).T
al=b.sum()/2;c,res,_,_=np.linalg.lstsq(A,(al*P-b).ravel(),rcond=None);print("D multiple",al,"misfit after redefinition",np.linalg.norm(b.ravel()+A @ c-al*P.ravel())/np.linalg.norm(b),"largest coefficient",abs(c).max())
k=np.random.default_rng(1).standard_normal((400000,3));n2=k**2/(k**2).sum(1)[:,None];print("ball cut-off stiffness",(np.eye(3)/3-n2.T @ n2/len(k))[0,0]-(np.eye(3)/3-n2.T @ n2/len(k))[0,1])
