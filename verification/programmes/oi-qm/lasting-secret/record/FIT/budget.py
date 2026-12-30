# Numbers for the budget. Inputs written in by hand: constants, OI's cell 2*l_p with one nat, rates.
from math import pi, log
c=2.998e8; hb=1.0546e-34; G=6.674e-11; lp2=hb*G/c**3; eps=2*lp2**.5; tick=eps/c
bit=1/log(2); yr=3.156e7
def area_digits(R): return 4*pi*R*R/eps**2*bit
def ml(M,t): return 2*M*c*c*t/(pi*hb)      # largest number of distinct steps, Margolus-Levitin
print("cell %.3g m, tick %.3g s"%(eps,tick))
LH=c/2.184e-18; LL=LH/0.685**.5; TH=LH/c
print("Hubble time %.3g s; digits: Hubble radius %.3g, later radius %.3g"%(TH,area_digits(LH),area_digits(LL)))
print("volume sites, Hubble radius %.3g (full ball), (L/cell)^3 %.3g"%(4/3*pi*(LH/eps)**3,(LH/eps)**3))
for n,R in(("1 m",1),("Earth",6.37e6),("light second",c)):
    print(n,"area digits %.3g, ball sites %.3g"%(area_digits(R),4/3*pi*(R/eps)**3))
print("OI own: 1e32 lab steps x 1e80 baryons = 1e112; implied step %.2g s"%(1e17/1e32))
for n,rate,T in(("person 1e15/s, 100 y",1e15,100*yr),("1e6 cells at 1e9/s, 100 y",1e15,100*yr),
  ("Avogadro 6e23 cells at 1e9/s, 100 y",6e32,100*yr),("1e80 particles at 1e15/s, 4.35e17 s",1e95,4.35e17)):
    print(n,"%.3g"%(rate*T))
for n,M,R,T in(("1 kg",1,1,100*yr),("70 kg",70,1,100*yr),("Earth",5.97e24,6.37e6,4.5e9*yr)):
    a=ml(M,T); d=area_digits(R)
    print(n,"max acts %.3g vs area digits %.3g; share %.3g; exhausted after %.3g years"%(a,d,a/d,T/yr*d/a))
Mc=c**3/(2*G*(1/TH)); a=ml(Mc,TH)
print("critical mass %.3g kg, max acts per Hubble time %.3g, digits/acts %.3f, pi^2/ln2=%.3f"%(Mc,a,area_digits(LH)/a,pi*pi*bit))
# control: one light crossing of radius R; claim acts/digits = (rs/R)/(pi^2/ln2)
for M,R in((1,1),(5.97e24,6.37e6),(2e30,7e8),(2e30,2*G*2e30/c**2)):
    rs=2*G*M/c**2; print("crossing",M,R,"%.4g %.4g"%(ml(M,R/c)/area_digits(R),rs/R/(pi*pi*bit)))
for n,d in(("1 m",1),("1200 km",1.2e6),("Earth-Moon",3.84e8)): 
    print(n,"window %.3g s; acts at 1e15/s %.3g; 6e32/s %.3g"%(d/c,1e15*d/c,6e32*d/c))
