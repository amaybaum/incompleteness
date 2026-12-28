# Exact checks for TAGS.md, real quantum bits (integers and fractions only)
from fractions import Fraction as F
from itertools import product
I=[[1,0],[0,1]];X=[[0,1],[1,0]];Z=[[1,0],[0,-1]];J=[[0,-1],[1,0]]   # Y*Y = -J*J
def k(a,b): return [[a[i//2][j//2]*b[i%2][j%2] for j in range(4)] for i in range(4)]
def mul(a,b): return [[sum(a[i][l]*b[l][j] for l in range(4)) for j in range(4)] for i in range(4)]
def tr(a): return sum(a[i][i] for i in range(4))
B={p+q:k(P,Q) for (p,P),(q,Q) in product([('1',I),('X',X),('Z',Z)],repeat=2)}
B['H']=[[-x for x in r] for r in k(J,J)]                              # hidden number Y*Y
g=[[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]                          # record of z, start r=z, blank x
def img(m):
    r=mul(mul(g,m),g); return {n:F(tr(mul(r,b)),4) for n,b in B.items() if tr(mul(r,b))}
for n in B: print(n,'->',{a:str(c) for a,c in img(B[n]).items()},end='; ')
print()
def st(d): return [[sum(F(c)*B[n][i][j] for n,c in d.items())/4 for j in range(4)] for i in range(4)]
no=st({'11':1,'X1':-1,'1Z':-1,'XZ':1})                               # question: cell not x and recorder not r
phi=mul(mul(g,st({'11':1,'X1':1,'1Z':1,'XZ':1})),g)
h=F(tr(mul(phi,B['H'])))
def faded(l): return st({'11':1,**{n:F(tr(mul(phi,B[n]))) for n in B if n not in('11','H')},'H':l*h})
print("fully linked state: hidden number",h)
for l in (F(1),F(99,100),F(1,2),F(0)): print("fade",l,"chance after undoing:",tr(mul(mul(mul(g,faded(l)),g),no)))
# trade-off s_xx+s_zz <= 1+w on all four fully linked states, w = -<H>; equality shows it is best possible
for sx,sz in product((1,-1),repeat=2):
    w=sx*sz; print((sx,sz),"sum",sx+sz,"<= 1+w =",1+w, sx+sz<=1+w)
