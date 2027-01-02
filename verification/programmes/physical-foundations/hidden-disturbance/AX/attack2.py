# AX: independent checks of A1, stage 2 (joint, hand-over, sign). Own code.
import numpy as np
from math import pi
rng=np.random.default_rng(5); M=40000; sg=np.sign; U=lambda:rng.random(M)*2*pi
print('== A. sign of a full comparison ZZ, XX, YY: leaning starts at the old pole; twist in space = alpha, round the own pole = pole x alpha')
def triple(rule):
    z1,z2,x1,x2=[rng.choice((-1,1),M) for _ in range(4)]; k=U(); own1=k; own2=rule(k,x1,x2)
    y1=-z1*sg(np.sin(x1*own1)); y2=-z2*sg(np.sin(x2*own2)); v=x1*x2*y1*y2*z1*z2; return float((v<0).mean())
print('share of runs with the odd product: recoil of a product reading %.2f; exchange round own poles %.2f; ordinary gear or conserved turn about a fixed axis %.2f'%(triple(lambda k,a,b:k),triple(lambda k,a,b:-k),triple(lambda k,a,b:-k*a*b)))
def XX(a,b): return float((sg(np.cos(a+b))*sg(np.cos(a-b))).mean())
print('XX of a fresh X+X+ pair after ZZ: only recoil a: %.2f; only exchange b: %.2f; the reading recoils AND twist is exchanged, both unknown: %.2f'%(XX(U(),0),XX(0,U()),XX(U(),U())))
print('== B. joint law of stage 2, x = joint friction / bath friction; share with two partners 2x/(1+2x), with one x/(1+x)')
near=lambda k,f:np.round(f/pi)*pi if k=='X' else np.round(f/pi-.5)*pi+pi/2
def count(x,ks):
    p=[U(),U()]; p.append(-p[0]-p[1]); v=1
    for n,k in zip((2,1,0),ks):
        f=p.pop(0); r=near(k,f); v=v*sg(np.cos(r) if k=='X' else np.sin(r)); l=x/(1+n*x) if n else 0
        p=[q+l*(f-r) for q in p]
    return float(v.mean())*(1 if ks=='XXX' else -1)
def S(l):
    def C(x): d=(rng.random(M)-.5)*pi; return float(sg(np.cos(x+(1-l)*d)).mean())
    return 3*C(pi/4)-C(3*pi/4)
for x in (0,.25,.4142,.5,.6,.7072,1,3):
    l3,l2=2*x/(1+2*x),x/(1+x); print('x=%.3f shares %.3f, %.3f; lost together %.3f; XXX %.3f XYY %.3f YXY %.3f YYX %.3f; S of a joined pair %.2f (formula %.2f)'%(x,l3,l2,2-l3-l2,*[count(x,k) for k in ('XXX','XYY','YXY','YYX')],S(l2),min(4,2/(1-l2))))
print('== C. pull on a real top, partner with a leaning of length l: friction of its twist is l^2, so its share is J/(J+l^2)')
def real(J,l,dt=.01,T=22):
    f0=rng.random(2000)*2*pi; r=.01; s=np.stack([r*np.cos(f0),r*np.sin(f0),np.full(2000,(1-r*r)**.5)],1); f2=-f0.copy(); ph=f0.copy()
    for _ in range(int(T/dt)):
        rho2=s[:,0]**2+s[:,1]**2; lam=J/(J+l*l); tq=-s[:,0]*s[:,1]                      # torque of the pull x^2/2 on the azimuth
        dph=tq/(rho2+lam*l*l); th=s[:,2]*(s[:,0]**2)/np.sqrt(rho2)                        # rate of leaving the Z pole
        ph=ph+dt*dph; f2=f2-dt*lam*dph; t=np.arctan2(np.sqrt(rho2),s[:,2])+dt*th; s=np.stack([np.sin(t)*np.cos(ph),np.sin(t)*np.sin(ph),np.cos(t)],1)
    return float((abs(s[:,0])>.9).mean()),float(abs(np.sin(f2)).mean()),float((sg(np.cos(f2))==sg(s[:,0])).mean())
for J,l in ((1,.01),(.01,.01),(1e-4,.01),(1e-6,.01),(0,.01)): print('joint/bath %g, leaning %g: asked body settled %.3f; partner off its place by |sin| %.3f; X2=X1 in %.3f'%(J,l,*real(J,l)))
