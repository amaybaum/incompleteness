from fractions import Fraction as F
# D1: two reservoirs, curved entropies, equal slopes at start; horizon share k
sB=lambda x:1.8*x-0.03*x*x; sD=lambda x:1.8*x-0.09*x*x   # change of entropy for change x of energy, both slope 1.8
for e in (1e-2,1e-3,1e-4):
    # maximise sB(-y)+sD(-(e-y)) over y
    y=e*0.09/(0.12); T=-(sB(-y)+sD(-(e-y)))/e
    print('total slope',T,'share k',y/e)
print('no entropy elsewhere, k=.75:',0.75*1.8)
# D5 exact: two horizons, own scales a1,a2; n=0 with l=0
O1,O2,w,wn,n=F(1,7),F(2,5),F(3),F(5),F(2)
a=F(11,4)
c1=a*(wn-n*O1);c2=a*(wn-n*O2)
l=(c1-c2)/(O2-O1);e=c1+O1*l
print(l==a*n,e==a*wn)
# D6: equator mean of K4, dN/N per delta
import math
m=sum(math.cos(t)**4+math.sin(t)**4-.6 for t in [2*math.pi*i/64 for i in range(64)])/64
print('dN/N',2*m)
