import sympy as sp
th,ph=sp.symbols('theta phi',real=True)
v=[sp.sin(th)*sp.cos(ph),sp.sin(th)*sp.sin(ph),sp.cos(th)]
av=lambda f: sp.integrate(sp.integrate(sp.expand(f*sp.sin(th)),(ph,0,2*sp.pi)),(th,0,sp.pi))/(4*sp.pi)
m1=[av(x) for x in v]; m2=sp.Matrix(3,3,lambda i,j:av(v[i]*v[j]))
print("mean",m1,"second moment",m2.tolist())
# Husimi density on (a,b): 1+r.a+s.b+a^T t b (times uniform) => E[a]=m2 r, E[a_i b_j]=(m2 t m2)_ij
I=sp.I; X=sp.Matrix([[0,1],[1,0]]);Y=sp.Matrix([[0,-I],[I,0]]);Z=sp.Matrix([[1,0],[0,-1]]);S=[X,Y,Z];E=sp.eye(2)
def K(a,b): return sp.Matrix(sp.kronecker_product(a,b))
def bloch(p): 
    e=lambda O: sp.simplify((p.H*O*p)[0])
    return [e(K(s,E)) for s in S],[e(K(E,s)) for s in S],sp.Matrix(3,3,lambda i,j:e(K(S[i],S[j])))
CN=sp.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
p0=sp.Matrix([1,0,1,0])/sp.sqrt(2)
P=(sp.eye(4)-CN)/2  # projector; U_t=1+(e^{it}-1)P continuous, U_pi=CNOT
for t in(0,sp.pi/2,sp.pi):
    U=sp.eye(4)+(sp.exp(I*t)-1)*P; r,s,T=bloch(U*p0)
    A=m2*sp.Matrix(r);C=m2*T*m2
    TT=(C.T*C); ev=sorted([sp.nsimplify(x) for x,k in TT.eigenvals().items() for _ in range(k)],key=lambda x:-sp.N(x))
    print("t=",t,"E[a]=",list(A),"corr=",C.tolist(),"max CHSH=",sp.simplify(2*sp.sqrt(ev[0]+ev[1])))
