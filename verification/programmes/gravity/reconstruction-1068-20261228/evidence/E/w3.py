import sympy as sp, numpy as np, itertools
s2=sp.Rational(1,4);p1=(sp.Rational(4,3)*s2-s2**2)/2;p2=s2**2/12;p3=(s2**2-s2)/24
print("weights",p1,p2,p3)
x,y,z,e=sp.symbols('x y z e')
def D(c1,c2,c3):
    a=(c1,c2,c3); return p1*2*sum(1-c for c in a)+p3*2*sum(2-2*c*c for c in a)+p2*4*sum(1-a[i]*a[j] for i,j in((0,1),(0,2),(1,2)))
ser=lambda v:sum((-1)**j*(e*v)**(2*j)/sp.factorial(2*j) for j in range(5))
d=sp.expand(D(ser(x),ser(y),ser(z))); w2=sp.expand(2*d+d**2/3+sp.Rational(4,45)*d**3)
r=x**2+y**2+z**2
print("k2:",sp.factor(w2.coeff(e,2)),"| k4:",sp.factor(w2.coeff(e,4)),"| k6:",sp.factor(w2.coeff(e,6)))
g=np.cos(np.linspace(0,np.pi,81)); A,B,C=np.meshgrid(g,g,g); v=sp.lambdify((x,y,z),D(x,y,z))(A,B,C)
print("D range",v.min(),v.max(),"(stable needs 0..2)")
# D is a multi-quadratic in cosines; min only at origin?
print("points with D<1e-9:",int((v<1e-9).sum()))
# front of nearest-neighbour law: one-cell kick along axis
L=25;u0=np.zeros((L,)*3);u1=u0.copy();u1[12,12,12]=1
for t in range(1,9):
    nb=sum(np.roll(u1,q,a) for q in(1,-1) for a in range(3)); u0,u1=u1,nb/3-u0
print("kick after 8 ticks at 8 cells on axis",u1[20,12,12],3.0**-8,"beyond",abs(u1[21:,12,12]).max(),"c*8=",8/3**.5)
