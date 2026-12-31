from sympy import *
# 1. world E' : contact linear on V x V, cell shape arbitrary; coordinates (1,p,q,s), a=+p, w=+p on recorder
def V(p,q,s): return Matrix([1,p,q,s])
def g(x,y):
    a,a_=V(1,0,0),V(-1,0,0); ea=(x[0]+x[1])/2; en=(x[0]-x[1])/2; w=(y[0]+y[1])/2; wn=(y[0]-y[1])/2
    return w*x*a.T+wn*(ea*a*a_.T+en*a_*a.T)
x=Matrix(symbols('x0:4'));y=Matrix(symbols('y0:4')); G=g(x,y)
print("E' keeps e_a:",simplify((G[0,0]+G[1,0])-(x[0]+x[1])*y[0])==0)
print("start w':",g(V(1,0,0),V(-1,0,0))==V(1,0,0)*V(-1,0,0).T, g(V(-1,0,0),V(-1,0,0))==V(-1,0,0)*V(1,0,0).T)
print("start w leaves cell alone:",g(x,V(1,0,0))==x*V(1,0,0).T, " erased: g(x,q-dir)=",g(x,Matrix([0,0,1,0]))==zeros(4,4))
# 2. noisy contact: off-diagonal blocks times (1-e); would-be inverse on pure |+>|0>
e=symbols('e',positive=True)
# input |+>|0>: inverse of g_e = CNOT^-1 after dividing off-diagonal blocks; choose input so CNOT-frame state is |+>|0>
print("inverse eigenvalues:",(Matrix([[1,1/(1-e)],[1/(1-e),1]])/2).eigenvals())
# 3. weak contact, 120 degrees: overlap of recorder states
w=Rational(1,2)+sqrt(3)/2*I; ph=w**2
print("overlap^2:",simplify(abs(expand((1+ph)/2))**2), "one recorder right with", (1+sqrt(Rational(3,4)))/2, "three:", N((1+sqrt(1-Rational(1,64)))/2,6))
