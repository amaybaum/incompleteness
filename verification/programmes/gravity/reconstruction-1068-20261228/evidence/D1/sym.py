import sympy as sp
t,x,y,k,s,b,m=sp.symbols('t x y k s b m'); X=(x,y)
f=sp.Function('f')(t,x,y); A=[sp.Function('A%d'%i)(t,x,y) for i in(1,2)]
q=[f]+A
D=lambda g,i: sp.diff(g,X[i])-A[i]*sp.diff(g,t)
F=D(A[1],0)-D(A[0],1)
L=sp.diff(f,t)**2/2-sum(D(f,i)**2 for i in(0,1))/2-m*f**2/2-f**4/4+s/(2*k)*sum(sp.diff(a,t)**2 for a in A)-b*F**2/2
def run(L):
    P=lambda g,z: sp.diff(L,sp.diff(g,z))
    EL=[sp.diff(L,g)-sum(sp.diff(P(g,z),z) for z in(t,x,y)) for g in q]
    # Noether density for t->t+chi(x): h - div Pi ; must have d/dt = combination of EL
    h=sum(P(g,t)*sp.diff(g,t) for g in q)-L
    G=h-sum(sp.diff(P(A[i],t),X[i]) for i in(0,1))
    comb=-sum(sp.diff(g,t)*e for g,e in zip(q,EL))+sum(sp.diff(EL[1+i],X[i]) for i in(0,1))
    return sp.expand(sp.expand((sp.diff(G,t)-comb).doit()))
print('d/dt(h-divPi) - combination of field equations =',run(L))
print('control (extra coupling A_1*f breaking clock shifts) zero?',run(L+A[0]*f)==0)
