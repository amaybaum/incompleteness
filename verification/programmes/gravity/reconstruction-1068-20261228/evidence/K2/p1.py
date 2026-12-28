import numpy as np
def ops(o):
    R=lambda f,s:np.roll(f,-s,-1)
    if o==2: return (lambda f:R(f,1)-f),(lambda f:(R(f,1)+f)/2),(lambda f:f-R(f,-1)),(lambda f:(f+R(f,-1))/2)
    D=lambda f:9/8*(R(f,1)-f)-(R(f,2)-R(f,-1))/24;M=lambda f:9/16*(R(f,1)+f)-(R(f,2)+R(f,-1))/16
    return D,M,(lambda f:R(D(f),-1)),(lambda f:R(M(f),-1))
def C(u,o,v2):
    D,M,Db,Mb=ops(o);A,B,x,P1,P3,px=np.moveaxis(u,-2,0)
    sA,sB=np.sqrt(A),np.sqrt(B);q=A*sB
    r=D(A)/(2*np.sqrt(M(A)*M(B)))
    H=(.5*P3**2*B**2-P1*A*P3*B)/q+4*sA*Db(r)+2*Mb(np.sqrt(M(B))*r*r)+px**2/(2*q)+v2*.5*Mb(M(A)/np.sqrt(M(B))*D(x)**2)
    J=M(P1)*D(A)+M(P3)*D(B)-2*D(P3*B)+M(px)*D(x)
    return H,J
def test(N,o,v2,amp,g0=0.):
    rg=np.random.default_rng(3);z=2*np.pi*np.arange(N)/N;k=2*np.pi/N
    f=lambda:sum(rg.normal()*np.cos(m*z+rg.uniform(0,6.28)) for m in(1,2))*amp
    u=np.array([1+f(),1+f(),f(),k*f(),k*f(),k*f()])
    e=1e-30;E=np.eye(6*N).reshape(6*N,6,N)*1j*e
    g=(C(u+E,o,v2)[0].sum(-1).imag/e).reshape(6,N)
    fl=np.concatenate([g[3:],-g[:3]])
    D,M,Db,Mb=ops(o);fl[3]+=g0*Db(D(u[2]**2))
    H,J=C(u,o,v2);dH,dJ=[c.imag/e for c in C(u+1j*e*fl,o,v2)]
    D,M,Db,Mb=ops(o);S=abs(D(H)).max()
    return [min(abs(dH-s*Db(J/M(u[1]))).max() for s in(1,-1))/S,abs(dJ).max()/S]
# K2: M0's stress (D19 R0) is the minimal one plus G=-(1/4)(d_i d_j - delta Lap)x^2 (c=1). Planar: extra force (1/4)(x^2)_zz on P1.
# Prediction: with G both defects stop falling (ratio 1); without G ratio 4.
for g0 in(0.,.25,-.25):
    r=np.array([test(N,2,1,.05,g0) for N in(16,32,64,128)]);print("G coefficient",g0,"defects at 128",r[-1].round(4),"ratios H",np.round(r[:-1,0]/r[1:,0],2),"H_z",np.round(r[:-1,1]/r[1:,1],2))
