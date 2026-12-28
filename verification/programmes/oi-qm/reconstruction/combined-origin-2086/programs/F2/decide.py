from fractions import Fraction as F
from itertools import product
from math import atan2,pi
# quantum control: sum_x |x>|f(x)>, integer amplitudes. Cells c2,c1,t ; f = AND
amp={(x,y,x&y):1 for x in(0,1) for y in(0,1)}
s=[(x,y) for (x,y,t) in amp if t==0]; n=len(s)
rho=[[F(sum(1 for z in(0,1) if (z,i) in s and (z,j) in s),n) for j in(0,1)] for i in(0,1)]
print('c1 given t yes: (P,Q)-point',2*rho[0][1],rho[0][0]-rho[1][1],' = (2n+a)/3; event a\',a\' has weight',int((1,1) in s))
for sg in(1,-1): # c2 asked P
    v=[sum((sg if z else 1) for z in(0,1) if (z,i) in s) for i in(0,1)]; N=v[0]**2+v[1]**2
    print(' c2 answers P=',sg,'chance',F(N,2*n),'c1 at (P,Q)=',(F(2*v[0]*v[1],N),F(v[0]**2-v[1]**2,N)))
# toy: conditions sigma=n(x)mu+a(x)nu with e=1/2: mu=(1/2)a, nu = (3/4) sigma2 - mu ; coordinates (P,Q), chance N=3/4
sig2=(F(2,3),F(1,3)); m=F(3,4)-F(1,2); nu=[(F(3,4)*c-F(1,2)*a)/m for c,a in zip(sig2,(0,1))]
print('edge [n,a] would need the partner state (P,Q)=',tuple(map(str,nu)))
# counting: m fair cells, f(x)=[x<k], all answer P=+ : amplitudes (2^m-k,k)
for m in range(1,13):
    M=2**m; ang=[2*atan2(k,M-k) for k in range(M+1)]; gap=max(b-a for a,b in zip(ang,ang[1:]))
    pr=min(F((M-k)**2+k*k,M*M) for k in range(M+1))
    if m in(1,2,3,6,12): print('m',m,'largest gap*2^m',round(gap*M,4),'smallest chance',pr)
