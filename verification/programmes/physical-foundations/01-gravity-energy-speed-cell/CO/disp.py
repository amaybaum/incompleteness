# own check: equal steps, nearest neighbour: cosh E - 1 = sum(1-cos k); coefficient of k^3 term in units of (cell)^2, times 6 sigma
import math
def c(n,k=0.02):
    s=sum(1-math.cos(k*a) for a in n); E=math.acosh(1+s); return 6*(E*E/k**2-1)/k**2  # E^2=k^2(1+2c k^2..) here E^2 coefficient
for nm,n in (('axis',(1,0,0)),('face',(2**-.5,2**-.5,0)),('body',(3**-.5,)*3)):
    q=sum(a**4 for a in n); 
    def rec(k=0.02): s=sum(1-math.cos(k*a) for a in n)/3; w=math.acos(1-s); return 6*(3*w*w/k**2-1)/k**2
    print(nm,'equal steps',round(c(n),4),'-(1+q)/2 =',round(-(1+q)/2,4),'| recorded rule',round(rec(),4),'-(q-1/3)/2 =',round(-(q-1/3)/2,4))
