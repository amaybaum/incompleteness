# own check: independent on/off modes near "all active", exact integers; fixed-cut control
from math import comb,log
for N,q in((60,2),(60,6)):
    w=[comb(N,k)*q**(N-k) for k in range(N+1)]
    print(N,q,'first off raises weight:',w[1]>w[0],'max at off fraction',max(range(N+1),key=lambda k:w[k])/N,'expected 1/(1+q)=',round(1/(1+q),3))
# curvature F by finite differences, high precision
from mpmath import mp,mpf,findroot,pi
mp.dps=60
def A(M):
    r=findroot(lambda r:r-r**3-2*M,1-M); return 4*pi*r*r
h=mpf(10)**-15; b=-(A(h)-A(-h))/(2*h); c=(A(h)-2*A(0)+A(-h))/h**2
print('beta/eta (8pi)=',b/pi,' curvature/ beta =',c/b,'(expected -2, GR family +1)')
