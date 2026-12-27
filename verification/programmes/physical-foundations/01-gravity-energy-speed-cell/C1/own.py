import numpy as np, time
pi=np.pi
def grid(Ns,Nt,xi):
    ks=2*pi*(np.arange(Ns//2)+.5)/Ns; kt=2*pi*(np.arange(Nt)+.5)/Nt
    return ks,kt
def run(Ns,Nt,xi):
    at=1/xi
    ks,kt=grid(Ns,Nt,xi)          # half-offset; a_s=1
    k1=ks[:,None,None];k2=ks[None,:,None];k3=ks[None,None,:]
    ac=np.zeros(8);V=xi           # zone avg * 1/(a_s^3 a_t)
    ws=[2*(1-np.cos(k)) for k in(k1,k2,k3)]; ss=[np.sin(k) for k in(k1,k2,k3)]; cs=[(1+np.cos(k))/2 for k in(k1,k2,k3)]
    A=ws[0]+ws[1]+ws[2];S2=ss[0]**2+ss[1]**2+ss[2]**2;C3=cs[0]+cs[1]+cs[2]
    for t in kt:
        wt=2*xi*xi*(1-np.cos(t));st=xi*np.sin(t);ct=(1+np.cos(t))/2
        W=A+wt; W2=W*W
        Xs=(A/3/W2).mean();Xt=(wt/W2).mean();G0=(1/W).mean()
        # direct (no integration by parts) scalar: rain_nu=2 W'^2/W^3
        Rs=(2*(4*S2/3)/(W2*W)).mean();Rt=(2*4*st*st/(W2*W)).mean()
        # fermion rainbow
        s2=S2+st*st
        fs=0
        for i in range(3): fs=fs+(2*ss[i]**2*(2*cs[i]-C3-ct)/(s2*W2)-ss[i]**2/(2*s2*W))
        ft=2*st*st*(ct-C3)/(s2*W2)-at*at*st*st/(2*s2*W)
        # scalar loop for photon
        pB=((16*ss[0]**2*ss[1]**2)/W2**2).mean();pE=((16*S2/3*st*st)/W2**2).mean()
        ac+=np.array([Xs,Xt,G0,Rs-Rt,(fs/3).mean()-np.mean(ft),pB-pE,0,0])
    ac*=V/len(kt); Xs,Xt,G0,dR,dF,dP=ac[:6]
    kc=-pi*(Xs*(1-3*at**2)+Xt*(1+at**2))
    kd=2*pi*(-(1-at**2)*G0/2-dR)               # half * 4 pi
    kf=4*pi*(-(1-at**2)*G0/2-dF)
    kp=pi*dP
    return kc,kd,kf,kp
def runx(Ns,Nt,xi):
    return run(Ns,Nt,xi)
print("xi=1 control",run(24,24,1.0))
for Ns,Nt in((14,24),(22,38),(30,52),(56,97)):
    print(Ns,Nt,Nt/Ns,run(Ns,Nt,3**.5))
print("ratio2",run(32,64,2.0)); print("ratio 1.5",run(32,48,1.5))
# real-time scalar at xi^2=3: -(2 pi/sqrt3)<1/sqrt(A(12-A))>
for N in(40,80,160):
    k=2*pi*(np.arange(N//2)+.5)/N;w=2*(1-np.cos(k));A=w[:,None,None]+w[None,:,None]+w[None,None,:]
    print("real time",N,-2*pi/3**.5*(1/np.sqrt(A*(12-A))).mean())
