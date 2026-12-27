import sympy as sp, itertools
s2=sp.sqrt(2); L=sp.sqrt(2-s2); r=s2-1
x=sp.Matrix([1,0]);z=sp.Matrix([0,1]); c=[L*x,L*z]; d=[L*(x+z)/s2,L*(x-z)/s2]
sg={(0,0):1,(0,1):1,(1,0):1,(1,1):-1}
# world: P(a,b,h|u,y,w)=(1+b h r_yw + a u.(b c_y+h d_w))/8 ; nonneg for all unit u iff |b c+h d|<=1+b h r_yw
print("nonnegative for every direction of A:",all(sp.simplify((b*c[y]+h*d[w]).dot(b*c[y]+h*d[w])-(1+b*h*sg[y,w]*r)**2)<=0 for y in(0,1) for w in(0,1) for b in(1,-1) for h in(1,-1)))
print("marginals: sum over h or b removes the other party's setting (by form); A given (b,h) in unit ball: same condition")
S=lambda p,q:sp.sqrt(sp.simplify((p+q).dot(p+q)))+sp.sqrt(sp.simplify((p-q).dot(p-q)))
A,B=sp.simplify(S(*c)),sp.simplify(S(*d)); print("S_AB =",A,sp.N(A),"S_AE =",B,sp.N(B)," sum of squares",sp.simplify(A**2+B**2),sp.N(A**2+B**2))
