import sympy as sp, random
from fractions import Fraction as F
import itertools
random.seed(3)
def unit(m):  # rational point of the sphere
    t=[F(random.randint(-9,9),random.randint(1,7)) for _ in range(m-1)];s=sum(x*x for x in t)
    v=[2*x/(1+s) for x in t]+[(1-s)/(1+s)];random.shuffle(v);return v
for m in(3,4):
    d=m+1
    def iota(x,s): # x=(x_0..x_{m-1}); axis a=0, w=1 ; table[u][v] with index 0 = one
        T=[[F(0)]*d for _ in range(d)];T[0][0]=F(1);T[1][0]=x[0];T[0][1]=s*x[0];T[1][1]=F(s)
        for k in range(1,m):T[1+k][2]+=x[k]
        return T
    ev=lambda T,u,v:sum(([1]+u)[i]*T[i][j]*([1]+v)[j] for i in range(d) for j in range(d))
    low=min(ev(iota(unit(m),s),unit(m),unit(m)) for s in(1,-1) for _ in range(4000));assert low>=0
    # touching point: equality occurs, and a control 1% larger link is negative there
    # recovery law: read w (index 2) on recorder, half turn about a on "no"
    for s in(1,-1):
        x=unit(m);T=iota(x,s);out=[F(0)]*d
        for sg in(1,-1):
            c=[(T[i][0]+sg*T[i][2])/2 for i in range(d)]
            if sg<0:c=[c[0],c[1]]+[-z for z in c[2:]]
            out=[p+q for p,q in zip(out,c)]
        assert out==[1]+x
    # rank of g on V x V
    rows=[]
    for i in range(d):
        def lin(s):
            z=[F(0)]*m; Z=iota(z,s)
            if i==0:return Z
            z[i-1]=F(1);A=iota(z,s);return [[A[p][q]-Z[p][q] for q in range(d)] for p in range(d)]
        P,Q=lin(1),lin(-1)
        for j in range(d):
            cp=F(1,2) if j<2 else 0; cm=F(1,2)*(1 if j==0 else -1) if j<2 else 0
            rows.append([sp.Rational(str(cp*P[p][q]+cm*Q[p][q])) for p in range(d) for q in range(d)])
    print('A4 m',m,'min over 8000 exact product questions',float(low),'recovers x: ok','rank of g',sp.Matrix(rows).rank(),'of',d*d)
# A5 step 5: four copy maps L(e1),L(e2); T=1+L ; reading recorder e1 -> map of cell 1 ; copy to 2,3 read 1 -> pair 2-3
D=sp.diag(1,-1);O=sp.Matrix([[0,1],[1,0]]);J=sp.Matrix([[0,-1],[1,0]]);I=sp.eye(2);e=sp.Matrix([1,0])
for name,L in{'refl,+':(D,O),'refl,-':(D,-O),'rot,+':(I,J),'rot,-':(I,-J)}.items():
    pair=L[0].det(); cell=sp.Matrix.hstack(L[0]*e,L[1]*e).det()
    # L(e1)=sum_ij L0_ij e_i(1) e_j(2); then e_i(1)->L_i(1,3); read 1 along e1
    P=sp.zeros(2,2)
    for i in range(2):
        for j in range(2): P+=L[0][i,j]*I[:,j]*(L[i].T*e).T
    print(name,'pair type',pair,'cell-1 map after reading',cell,'pair 2-3 type',P.det(),'->','consistent' if cell==1 and P.det()==pair else 'excluded')
# A5 step 6: copy, then merge in x frame, accept r and r'
V=sp.Matrix([[1,0],[0,0],[0,0],[0,1]]);H=sp.Matrix([[1,1],[1,-1]])/sp.sqrt(2);K=sp.kronecker_product
X=sp.Matrix([[0,1],[1,0]]);Z=sp.diag(1,-1);CN=sp.diag(1,1,0,0)+sp.Matrix(4,4,lambda i,j:1 if(i,j)in((2,3),(3,2)) else 0)
Mr=(H*V.T*K(H,H)); Mp=(H*(K(I,X)*V).T*K(H,H))
for n,M in(('r',Mr),("r'",Mp)):
    tot=(K(I,M)*K(V,I)).applyfunc(sp.simplify)
    print('accept',n,'flip/sqrt2:',tot==(CN/sp.sqrt(2)) ,' after half turns on both:',(K(Z,Z)*tot)==(CN/sp.sqrt(2)))
