# Theorem 2 re-checked in d=3 with a non-quadratic matter law and nonlinear A-kinetic term, on explicit polynomial histories (off shell). Control must fail.
import sympy as sp, random
random.seed(3)
t,x,y,z=V=sp.symbols('t x y z');X=V[1:]
def poly(): 
    mons=[1,t,x,y,z,t*x,t*y,t*z,t*t,x*y,y*z,x*z,x*x,t*t*x,t*x*y,t*y*z]
    return sum(sp.Rational(random.randint(-3,3),2)*m for m in mons)
f,g=poly(),poly();A=[poly() for _ in range(3)];q=[f,g]+A
# jets as symbols
n=len(q);Q=sp.symbols('q0:5');T=sp.symbols('t0:5');D=[[sp.Symbol(f'd{i}{j}') for j in range(3)] for i in range(n)]
Di=lambda i,j: D[i][j]-Q[2+j]*T[i]
X1=(T[0]**2-sum(Di(0,j)**2 for j in range(3)))/2; X2=(T[1]**2-sum(Di(1,j)**2 for j in range(3)))/2
F=lambda i,j: Di(2+j,i)-Di(2+i,j)
L0=X1+X1**2/3+X2*(1+Q[0]**2)-Q[0]**2*Q[1]**2+sp.Rational(3,2)*sum(T[2+i]**2 for i in range(3))+(T[2]*X2)/5-sum(F(i,j)**2 for i in range(3) for j in range(i))/4
def test(L):
    sub={**{Q[i]:q[i] for i in range(n)},**{T[i]:sp.diff(q[i],t) for i in range(n)},**{D[i][j]:sp.diff(q[i],X[j]) for i in range(n) for j in range(3)}}
    # substitute truncated Taylor histories around a point -> polynomials, differentiate, evaluate at a point
    S=lambda e: sp.expand(e.subs(sub,simultaneous=True)) 
    pt=dict(zip(V,(sp.Rational(1,2),sp.Rational(-1,3),sp.Rational(1,4),sp.Rational(2,5))))
    def d(e,*w):   # total derivative through the chain rule, evaluated numerically
        for v in w: e=sp.diff(e,v)
        return e
    def comp(e): return e.subs(sub,simultaneous=True)
    Pt=[comp(sp.diff(L,T[i])) for i in range(n)];Px=[[comp(sp.diff(L,D[i][j])) for j in range(3)] for i in range(n)]
    EL=[comp(sp.diff(L,Q[i]))-sp.diff(Pt[i],t)-sum(sp.diff(Px[i][j],X[j]) for j in range(3)) for i in range(n)]
    G=sum(Pt[i]*sp.diff(q[i],t) for i in range(n))-comp(L)-sum(sp.diff(Pt[2+i],X[i]) for i in range(3))
    r=sp.diff(G,t)+sum(sp.diff(q[i],t)*EL[i] for i in range(n))-sum(sp.diff(EL[2+i],X[i]) for i in range(3))
    return sp.nsimplify(r.subs(pt))
print("d=3 residue:",test(L0));print("control (+A_1 f):",test(L0+Q[2]*Q[0]))
