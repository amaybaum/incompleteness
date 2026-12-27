# Exact integer checks for stage 2. Quaternion units as real 4x4 matrices (left multiplication).
import numpy as np, itertools
from fractions import Fraction as F
I=np.eye(2,dtype=int); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); e=np.array([[0,-1],[1,0]])
qi=np.kron(I,e); qj=np.kron(e,Z); qk=qi@qj; q1=np.eye(4,dtype=int)
assert all((q@q==-q1).all() for q in(qi,qj,qk)) and (qi@qj==-qj@qi).all()
def K(*a):
    r=np.eye(1,dtype=int)
    for b in a: r=np.kron(r,b)
    return r
# A. d=3: sigma = X, Z, Y=-e*i (complex unit = qi). law j on cells 1,2 = turn-over of both balls
S={'1':K(I,I,q1),'x1':K(X,I,q1),'z1':K(Z,I,q1),'y1':K(-e,I,qi),'x2':K(I,X,q1),'z2':K(I,Z,q1),'y2':K(I,-e,qi)}
J=K(I,I,qj); conj=lambda m:J@m@J.T
print("A law j on the pair:",{a:('+' if (conj(m)==m).all() else '-' if (conj(m)==-m).all() else '?') for a,m in S.items()})
# in Sp(4): e^{j t}; at 45 degrees R=(1+j)/sqrt2 the number y1 is carried into the hidden e1*k
H=K(-e,I,qi); R=K(I,I,q1+qj); print("  half way y1 ->",'hidden e1 k' if (abs(R@H@R.T)==2*abs(K(e,I,qk))).all() else '?')
# Bell13 x 0_2 as numbers xx=1,zz=1,yy=-1 (1,3); after the law y1,y2 change sign: yy=+1
pr=lambda x,y,z:F(1-x-y-z,4)   # singlet probability
print("  singlet on 13: before",pr(1,-1,1)," after the law on 12:",pr(1,1,1))
# B. d=2 worlds: real matrices x private units per pair. aux = K12 x K13 x K23, each H acting on R^4
dim=4**3
def un(p,q):
    a=[q1,q1,q1]; a[p]=q; return K(*a)
U=[[un(p,q) for q in(qi,qj,qk)] for p in range(3)]
prs=[(0,1),(0,2),(1,2)]
print("B units of different pairs commute, tr(J12 J13)=0:",all((a@b==b@a).all() and np.trace(a@b)==0 for a in U[0] for b in U[1]))
print("  square -1, skew:",all((a@a==-np.eye(dim,dtype=int)).all() and (a.T==-a).all() for u in U for a in u))
# numbers = (real 3-cell string, aux word). independence of ignoring: pair-12 number e1 x J12 against pair-13 numbers
def tr3(s,a,t,b):  # trace of (s x a)(t x b), product of cell traces and aux trace
    r=np.trace(a@b)
    for x,y in zip(s,t): r*=np.trace(x@y)
    return r
one=np.eye(dim,dtype=int); L=[I,X,Z,e]
r=[((e,I,c),U[0][a]) for a in range(3) for c in(I,X,Z)]
w13=[((s,I,t),one) for s in L for t in L]+[((s,I,t),u) for s in L for t in L for u in U[1]]
print("  hidden numbers of r12 x c3 seen by pair 13:",sum(tr3(s,a,t,b)!=0 for s,a in r for t,b in w13))
# generators: antisym x 1, sym x J (pair 12). closure on numbers sym x 1 + antisym x J: count
sy=[K(a,b) for a,b in itertools.product(L,repeat=2) if (a is e)==(b is e)]; an=[K(a,b) for a,b in itertools.product(L,repeat=2) if (a is e)!=(b is e)]
print("  pair numbers R,C,H:",[len(sy)+n*len(an) for n in(0,1,3)]," law dimensions:",[len(an)+n*len(sy) for n in(0,1,3)])
