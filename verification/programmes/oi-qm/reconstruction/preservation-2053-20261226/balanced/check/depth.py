"""Exact coordinator controls for the two additional conditions and common model."""
from fractions import Fraction as F
from itertools import product
def ldlt(G):
 a=[list(map(F,row)) for row in G]
 d=[]
 for i in range(len(a)):
    p=a[i][i]
    assert p>=0
    if p:
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):a[j][k]-=a[j][i]*a[i][k]/p
    else:assert all(x==0 for x in a[i][i:])
    d.append(p)
 return d
def check(W,C,alpha,beta,r):
 m,n=len(W),len(W[0])
 B=sum(alpha);assert B==sum(beta)
 cells=[(i,j) for i in range(m) for j in range(n) if W[i][j]]
 L=sum(abs(W[i][j]) for i,j in cells)
 D=[alpha[i]+sum(map(abs,W[i])) for i in range(m)]
 E=[beta[j]+sum(abs(W[i][j]) for i in range(m)) for j in range(n)]
 def gram(q,k,sign):
    i,j=q;l,h=k
    return F(i==l,D[i])+F(j==h,E[j])*(1 if not sign or W[i][j]*W[l][h]>0 else -1)
 # Rescale each vector by 1/sqrt(w), for rational arithmetic.
 G=[[(F(q==k,abs(W[q[0]][q[1]]))-gram(q,k,True)) for k in cells] for q in cells]
 piv=ldlt(G)
 joint=0
 for idx,(i,j) in enumerate(cells):
    w=W[i][j];s=1 if w>0 else -1
    for a in [-1,1]:
        b=s*a
        joint+=F(2*abs(w),L+B)*F(1,4)*(1+s*C[i][j])
        for pos,(l,h) in enumerate(cells):
            for aa in [-1,1]:
                bb=aa*(1 if W[l][h]>0 else -1)
                u=gram((i,j),(l,h),False)+a*aa*G[idx][pos]
                if idx==pos and a==aa:assert abs(w)*u==1
                elif not (i==l and a!=aa or j==h and b!=bb):assert u==0
 assert joint==r
 print('reference',m,n,'rank of residual',len(piv)-piv.count(0),'sum',joint)
R=range(5)
check([[2-5*(i==j) for j in R] for i in R],
      [[F(1-2*(i==j),2) for j in R] for i in R],[5]*5,[5]*5,F(33,32))
S=list(zip(*[(1,i,j) for i,j in product([-1,1],repeat=2)]))
check([[a*v for v in row] for a,row in zip([2,2,1],S)],
      [[a*v for v in row] for a,row in zip([F(2,3),F(2,3),F(2,5)],S)],
      [F(a,3) for a in [16,16,4]], [3]*4,F(121,120))
G=[[1,-F(1,10),-F(1,5)],[-F(1,10),1,-F(1,5)],[-F(1,5),-F(1,5),1]]
for v in [(-10,10,6),(10,-10,6),(10,10,-6)]:
 a=[F(i,15) for i in v]
 assert min(ldlt([r+[t] for r,t in zip(G,a)]+[a+[1]]))>0
# Hidden-preparation controls. Simple variance estimates without trigonometric evaluation.
for m in [5,8]:
 d=F(5,256); h=1+F(174,5*361); a=(m-1)*d; xi=F(1,1000)
 p=2*a*xi/((1-a*(1+xi))*(1-a))
 v=h*(1+1/(1-2*a))/2
 assert p<F(4,10000) and v<(F(1199,1000) if m==5 else F(1304,1000))
 if m==5:
    assert (v-1)*5<1
    assert (1+F(54,625))*25 < (F(1,2)-F(1,40))**2*121
 print('batch certificate',m,'raw corrected variance cap',v,'scaled error cap',p)
# Check unnormalised amplitude row update including 0 on an integer grid.
n=0
def row(a,b,c,d):return (a*a+b*b+c*c+d*d,a*a+b*b-c*c-d*d,2*(a*c+b*d),2*(a*d-b*c))
for a,b,c,d in product(range(-3,4),repeat=4):
 s,z,x,y=row(a,b,c,d)
 assert row(a+c,b+d,a-c,b-d)==(2*s,2*x,2*z,-2*y)
 assert row(a,b,-d,c)==(s,z,-y,x) and s*s==x*x+y*y+z*z
 n+=1
print('row controls',n)
# Exact witnesses for the limit on cross-row coherence and a sensitivity check.
def prob(p,g):return (1+sum(x*y for x,y in zip(p,g)))/2
for u,v in [(F(3,5),F(4,5)),(F(0),F(1)),(F(5,13),F(12,13))]:
 for a,b in [(F(8,17),F(15,17)),(F(0),F(0)),(F(12,13),F(5,13))]:
    e=F(0)
    for j,k in product([-1,1],repeat=2):
        p=(j*a,k*b)
        assert sum(prob(p,(s*u,t*v))/2 for s,t in product([-1,1],repeat=2))==1
        e+=prob(p,(-j*u,-k*v))/8
    assert 1-4*e==u*a+v*b
print('pair error controls pass')
