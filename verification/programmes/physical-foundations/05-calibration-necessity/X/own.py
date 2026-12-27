# D1: horizon entropy b0*E - q*E^2, other hidden part S(E)=c*ln E in equilibrium: total slope equals the horizon's slope at the actual split
import sympy as s
e,E,b0,q,c,x=s.symbols('e E b0 q c x',positive=True)
F=b0*(E-x)-q*(E-x)**2+c*s.log(x)                      # x = energy of the other part
dx=s.symbols('dx')                                     # response of x to E at the maximum
Fx=s.diff(F,x); xE=-s.diff(Fx,E)/s.diff(Fx,x)          # implicit derivative
k=1-xE; total=s.diff(F,E)+Fx*xE
bH=s.diff(b0*(E-x)-q*(E-x)**2,E); bD=s.diff(c*s.log(x),x)
sol=s.solve(Fx,c)[0]                                   # equilibrium
print('k*bH + (1-k)*bD - bH =',s.simplify((k*bH+(1-k)*bD-bH).subs(c,sol)))
print('total slope - bH     =',s.simplify((total-bH).subs(c,sol)))
# control: other part with no entropy gives k only
print('control, no entropy elsewhere: k*bH - bH = 0 ?',s.simplify(k*bH-bH)==0)
# D5: two horizons, l=0 for n=0
a1,a2,w,w2,n,O1,O2,e1,e2,l2=s.symbols('a1 a2 w w2 n O1 O2 e1 e2 l2')
r=s.solve([e1-a1*w,e1-a2*w,e2-O1*l2-a1*(w2-n*O1),e2-O2*l2-a2*(w2-n*O2)],[a2,e1,e2,l2],dict=True); print(r)
