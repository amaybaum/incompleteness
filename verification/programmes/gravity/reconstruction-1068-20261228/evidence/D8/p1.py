import sympy as sp
r,th,m,L,a,b=sp.symbols('r theta m Lambda alpha b',positive=True)
A=1-2*m/r-L*r**2/3
g=sp.diag(1/A,r**2,r**2*sp.sin(th)**2);x=[r,th,sp.Symbol('p')];gi=g.inv();N=sp.sqrt(A)
G=[[[sum(gi[i,l]*(sp.diff(g[l,j],x[k])+sp.diff(g[l,k],x[j])-sp.diff(g[j,k],x[l])) for l in range(3))/2 for k in range(3)] for j in range(3)] for i in range(3)]
def Ric(j,k):return sum(sp.diff(G[i][j][k],x[i])-sp.diff(G[i][j][i],x[k])+sum(G[i][i][l]*G[l][j][k]-G[i][k][l]*G[l][j][i] for l in range(3)) for i in range(3))
R=sp.simplify(sum(gi[i,i]*Ric(i,i) for i in range(3)));print('R',R)
H=lambda i,j:sp.diff(N,x[i],x[j])-sum(G[l][i][j]*sp.diff(N,x[l]) for l in range(3))
lap=sum(gi[i,i]*H(i,i) for i in range(3))
f=lambda R:b*R+a*R**2
for Lam in (0,-b/(2*a)):
    # static equation of sqrt(g) N f(R): f' (N Ric - DDN + g lap N) - f g N/2 ; R const
    fp=b+2*a*R
    print('Lambda',Lam,'f(R)=',sp.simplify(f(R).subs(L,Lam)),"f'(R)=",sp.simplify(fp.subs(L,Lam)),[sp.simplify((fp*(N*Ric(i,i)-H(i,i)+g[i,i]*lap)-f(R)*g[i,i]*N/2).subs(L,Lam)) for i in range(3)])
