import numpy as np
def axes(L,sh=0.5): 
    k=2*np.pi*(np.arange(L)+sh)/L; return np.meshgrid(k,k,k,indexing='ij')
def Mq(q,L,sh=0.5,quant=False):
    K=axes(L,sh); a=[2*np.sin(k/2) for k in K]; b=[2*np.sin((k+p)/2) for k,p in zip(K,q)]
    s=sum(x*x for x in a); t=sum(x*x for x in b); V=[x*y for x,y in zip(a,b)]
    G=1/(s*t); return np.eye(3)/3-np.array([[np.mean(V[i]*V[j]*G) for j in range(3)] for i in range(3)])
# (4) control: 8^3 torus, direct ln det; zero mode removed; response formula with sh=0 on the torus
L=8;N=L**3;idx=np.arange(N).reshape(L,L,L);rng=np.random.default_rng(0)
def lndet(u):   # u[i] arrays (link from x to x+i)
    Kk=np.zeros((N,N))
    for i in range(3):
        j=np.roll(idx,-1,i).ravel();x=idx.ravel();w=np.exp(u[i]).ravel()
        np.add.at(Kk,(x,x),w);np.add.at(Kk,(j,j),w);np.add.at(Kk,(x,j),-w);np.add.at(Kk,(j,x),-w)
    return np.linalg.slogdet(Kk+np.ones((N,N))/N)[1]
z=np.arange(L)[None,None,:]*np.ones((L,L,1));q=2*np.pi/L;c=np.array([.7,-.4,.9])
def prof(e): return [e*c[0]*np.cos(q*z),e*c[1]*np.cos(q*z),e*c[2]*np.cos(q*(z+.5))]
h=.05;d2=(lndet(prof(h))+lndet(prof(-h))-2*lndet(prof(0)))/h**2
def Mt():
    k=2*np.pi*np.arange(L)/L;K=np.meshgrid(k,k,k,indexing='ij');a=[2*np.sin(x/2) for x in K];b=[2*np.sin((K[0])/2),2*np.sin(K[1]/2),2*np.sin((K[2]+q)/2)]
    s=sum(x*x for x in a);t=sum(x*x for x in b);G=np.where((s>1e-12)&(t>1e-12),1/np.maximum(s*t,1e-30),0)
    f=np.where(s>1e-12,1/np.maximum(s,1e-30),0)
    return np.diag([np.mean(x*x*f) for x in a])-np.array([[np.mean(a[i]*b[i]*a[j]*b[j]*G) for j in range(3)] for i in range(3)])
print("control lndet: direct %.6f formula %.6f"%(d2/N,0.5*c@Mt()@c))   # <cos^2>=1/2
# (1)
L=120;M0=Mq((0,0,0),L);print("M0 diag %.6f off %.6f row sum %.1e; shear stiffness m=%.6f"%(M0[0,0],M0[0,1],M0[0].sum(),M0[0,0]-M0[0,1]))
# (2) q along axis 3, fit c2 q^2 + c3 |q|^3 + c4 q^4
n=np.array([2,3,4,6,8,10]);qs=2*np.pi*n/L
D=np.array([Mq((0,0,p),L)-M0 for p in qs]);A=np.vstack([qs**2,qs**3,qs**4,qs**5]).T
b=np.linalg.lstsq(A/qs[:,None]**2,(D.reshape(len(qs),9))/qs[:,None]**2,rcond=None)[0]
B=b[0].reshape(3,3);C=b[1].reshape(3,3)
print("b11 %.5f b22 %.5f b33 %.5f b12 %.5f b13 %.5f; sum %.5f (exact 0.12637)"%(B[0,0],B[1,1],B[2,2],B[0,1],B[0,2],B.sum()));print("|q|^3 part",np.round(C,4).tolist())
P=np.array([[0,.25,.25],[.25,0,.25],[.25,.25,.5]]);al=(B*P).sum()/(P*P).sum();print("best curvature multiple %.5f, misfit |B-aP|/|B| %.3f; eig B"%(al,np.linalg.norm(B-al*P)/np.linalg.norm(B)),np.round(np.linalg.eigvalsh(B),4))
for nm,v in (("(1,-1,0)",[1,-1,0]),("(1,1,-2)",[1,1,-2])):
    v=np.array(v)/np.linalg.norm(v);print(nm,"stiffness %.4f gradient %.4f range %.3f cells"%(v@M0@v,v@B@v,np.sqrt(abs(v@B@v/(v@M0@v)))))
# (6) zero-point variant
K=axes(L);e=[4*np.sin(k/2)**2 for k in K];s=sum(e);u=np.array([1,-1,0])/2**.5
su=sum(x*y for x,y in zip(u,e));su2=sum(x*x*y for x,y in zip(u,e))
print("Q: e0=%.5f slope in ln(w/rho) %.5f shear second derivative %.5f (units hbar*sqrt(w/rho) per cell)"%(np.mean(np.sqrt(s))/2,np.mean(np.sqrt(s))/4,np.mean(su2/(2*np.sqrt(s))-su**2/(4*s**1.5))/2))
print("classical: isothermal vs sudden-uniform shear stiffness (F or E = T/2*m*|u|^2/2):",np.round(1/3-(1/3-(M0[0,0]-M0[0,1])),5),np.round(1/3-(1/3-(M0[0,0]-M0[0,1]))/2,5))
