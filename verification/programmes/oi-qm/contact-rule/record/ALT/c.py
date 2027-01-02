# seven-cell sifting: strength out as a function of r, for law-independent (y-free) strings; and strong cell / k-part cells
import itertools, sympy as sp
r=sp.symbols('r')
rows=[0b1010101,0b0110011,0b0001111]
code=[0]
for g in rows: code+= [c^g for c in code]
L=0b1111111
def en(ax,az): # sum over y-free strings X(a)Z(b): disjoint supports; count overlapping separately
    s=0; ov=0
    for c in code:
        for d in code:
            a=c^ax; b=d^az
            if a&b: ov+=1
            else: s+=r**(bin(a|b).count('1'))
    return sp.expand(s),ov
N,_=en(0,0); X,_=en(L,0); Z,_=en(0,L); Y,oy=en(L,L)
print("norm",N,"| x",X,"| p",Z,"| y",Y,"(all",oy,"y-strings overlap)")
f=sp.factor(X/N); print("f(r)-r =",sp.factor(sp.together(X/N-r)))
g=sp.lambdify(r,X/N)
for r0 in (sp.Rational(51,100),sp.Rational(3,5),sp.Rational(49,100)):
    v=float(r0); it=0
    while abs(v-2**-.5)>1e-6 and v>1e-3 and it<200: v=float(g(v)); it+=1
    print("start",r0,"->",round(v,6),"after",it,"siftings")
# k quantum parts per cell: X=x..x, P=p..p, Y=y..y ; sign of X*P versus Y squared across two cells
I=sp.eye(2); x=sp.Matrix([[1,0],[0,-1]]); p=sp.Matrix([[0,1],[1,0]]); y=sp.Matrix([[0,-sp.I],[sp.I,0]])
from sympy.physics.quantum import TensorProduct as K
import functools
for k in (1,2,3):
    X=functools.reduce(K,[x]*k);Pp=functools.reduce(K,[p]*k);Y=functools.reduce(K,[y]*k)
    com=(X*Pp-Pp*X).is_zero_matrix
    s=[q for q in (1,-1) if sp.simplify(K(X,X)*K(Pp,Pp)-q*K(Y,Y)).is_zero_matrix]
    print("k",k,"x,p known together:",com,"; sign in xx*pp = sign*yy:",s)
