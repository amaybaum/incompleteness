import sympy as sp
a=sp.symbols('a0:8',real=True); fk,fl,gk,gl=[a[2*i]+sp.I*a[2*i+1] for i in range(4)]
s,t,z=sp.symbols('s t z',positive=True)   # s,t = field scales; z=e^{i theta}; mean over theta = coefficient z^0
c=sp.conjugate
I=lambda f,g:(s*f+t*z*g)*(s*c(f)+t/z*c(g))
def st(e): return sp.expand(sp.expand(e).coeff(z,0).coeff(s,2).coeff(t,2))
W=st(I(fk,gk)*I(fl,gl)); A,B=fk*gl,fl*gk
print("k!=l part equals exchange formula with v=+1:",sp.expand(W-(A*c(A)+B*c(B)+A*c(B)+B*c(A)))==0)
print("k=l: half the factorial moment equals 2|f_k g_k|^2:",sp.expand(st(I(fk,gk)**2)/2-2*fk*c(fk)*gk*c(gk))==0)
# rank: junction images of f v g have rank<=2; a one-each-for-certain Bell pair has rank 4
M=sp.zeros(4); M[0,3]=M[3,0]=M[1,2]=M[2,1]=1; print("rank of a certain Bell pair",M.rank())
h=sp.symbols('h'); print("efficiency threshold v=1, all runs scored:",sp.nsimplify(4/(3+sp.sqrt(2))),sp.N(4/(3+sp.sqrt(2)),4))
