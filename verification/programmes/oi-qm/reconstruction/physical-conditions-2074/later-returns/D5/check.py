import math
from fractions import Fraction as F
# 1 failure world x(u)=1-8(u-1/2)^2, u=e^{-rt}, u(T)=1/2, s=T : exact optimum
x=lambda u:1-8*(u-F(1,2))**2
print("1 x at 0,T,inf",x(F(1)),x(F(1,2)),x(F(0)),"max(x+x_s) at u=3/5:",x(F(3,5))+x(F(3,10)),"grid max",max(x(F(k,1000))+x(F(k,2000)) for k in range(1001)),"max|x-x_s|",float(max(abs(x(F(k,1000))-x(F(k,2000))) for k in range(1001))))
# 2 sharp curvature constant, e=0, contrast up to T=1, half-turn time > 1: sup of delta''(1)/2 with 0<=delta<=2
best={}
for w10 in range(0,63):            # w = w10/20 (<=pi) ; w<0 encoded separately for real rates
  for g10 in range(0,120):
    w=w10/20+1e-6; g=g10/20
    d=lambda t:1-math.exp(-g*(t-1))*(math.cos(w*(t-1))+g/w*math.sin(w*(t-1)))
    vals=[d(k/40) for k in range(0,41)]+[d(1+k*math.pi/w/20) for k in range(0,41)]
    if min(vals)<-1e-9: continue
    M=max(vals); k=(g*g+w*w)/M
    if k>best.get('c',(0,))[0]: best['c']=(k,w,g)
for a in range(1,80):
  for b in range(a+1,120,3):
    A,B=a/20,b/20
    d=lambda t:1-(B*math.exp(-A*(t-1))-A*math.exp(-B*(t-1)))/(B-A)
    vals=[d(k/40) for k in range(41)]+[1]
    if min(vals)<-1e-9: continue
    k=A*B/max(vals)
    if k>best.get('r',(0,))[0]: best['r']=(k,A,B)
print("2 numeric sup of delta''/2:",best,"kappa ~",math.sqrt(best['c'][0]))
# 3 parameters
def chain(e,m,g,s,T,eps,dl,V):
    rho=(1-e)**(2/m); eta=1-rho; kap=(eta+e)/(1+rho); z=kap+max(1/rho-1,1-(1-e)*rho**.25)
    ok=g>e+(math.sqrt(e)+91*s/(T-s))**2
    dd=dl+10*eta; S=2*math.sqrt((1-2*eps)**2+max(0,rho*V-math.sqrt(2*dd))**2)-4*z
    damp=-math.log(1-e)/(math.pi*m); n=math.pi/math.atan(damp)
    return dict(turn_proved=ok,eta=round(eta,6),damping_ratio=round(damp,7),n_min=int(n),zeta=round(z,4),CHSH=round(S,3))
print("3",chain(.01,100,.55,.5,100,.01,.01,.95)); print("  ",chain(.02,100,.5,.5,100,.02,.02,.90)); print("  ",chain(.03,60,.5,.5,60,.03,.03,.85)); print("  ",chain(.05,60,.5,.5,60,.05,.05,.8))
