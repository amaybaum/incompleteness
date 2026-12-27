# joint control: B's register with prices taken from A's exact SdS relation. c=G=1
import math
N=200000; q=3; sig=math.log(q); eps2=1.0
A0=N*eps2; R=math.sqrt(A0/(4*math.pi)); eta=sig/eps2; beta=8*math.pi*eta*R
def M(n): r=math.sqrt(n*eps2/(4*math.pi)); return r/2*(1-r*r/R/R)   # mass whose horizon has n modes
F=lambda n: -M(n)                                               # hidden energy, zero at de Sitter
def run(name,E,lnW):
    print(name)
    for i in (1,2,20,200,2000):
        e=E(N)-E(N-i); l=lnW(N-i)-lnW(N)
        print(" i",i,"e*beta/sig %.6f"%(e*beta/sig),"lnP %.6f"%l,"(lnP+beta e)/(beta e^2/R) =",("%.4f"%((l+beta*e)/(beta*e*e/R)) if e else "no exchange"))
run("F: exact SdS prices -> expect -1 (A), GR says +0.5",F,lambda n:n*sig)
run("L: E=R(n)            -> expect +0.5",lambda n:math.sqrt(n*eps2/(4*math.pi)),lambda n:n*sig)
run("control fixed cut (count reads cut only): lnP must be 0",F,lambda n:N*sig)
run("control wrong sign (negative modes, E=-F): lnP vs -beta e must fail",lambda n:-F(n),lambda n:n*sig)
# moving cut with k states per cell of volume eps^3: slope factor
for k in (1,2):
    i=20; r=lambda n:math.sqrt(n/(4*math.pi)); dV=4*math.pi/3*(r(N)**3-r(N-i)**3)
    e=F(N)-F(N-i); print("moving cut k",k,"-dlnP/(beta e)=",(i*sig-math.log(k)*dV)/(beta*e)," formula 1-fR/(2 sig eps)=",1-math.log(k)*R/(2*sig))
print("static-clock price of one mode *beta/sig -> 1 ; both horizons, same eta: beta_E/tau_K")
rb,rc=1.0,3.0; D=rb*rb+rb*rc+rc*rc; MM=rb*rc*(rb+rc)/2/D
for h in(rb,rc):
    kap=abs(2*MM/h**2-2*h/D)/2; print(" h",h,"kappa",kap,"hbar=tau/beta_E=",(2*math.pi/kap)/(8*math.pi*eta/kap),"1/(4eta)",1/(4*eta))
