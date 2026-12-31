from fractions import Fraction as F
from math import log,exp
# (1) ladder with one rung per step, one 5-cycle; two-step flows
w=[1,2,3,2,2]; n=5
def fl(k): 
    d={}
    for t in range(n):
        p=(w[t],w[(t+k)%n]); d[p]=d.get(p,0)+1
    return {p:d.get(p,0) for p in((1,2),(2,1),(2,3),(3,2),(1,3),(3,1))}
print("one step",fl(1)); print("two steps",fl(2))
# (2) thermal one-step ratio with a fixed prior, although no product weight is kept
mu={1:F(1,4),2:F(1,2),3:F(1,4)}
phi={('D',1):('U',3),('U',2):('D',1),('U',3):('U',2),('D',2):('D',2),('D',3):('D',3),('U',1):('U',1)}
up=sum(mu[h] for (v,h),y in phi.items() if v=='D' and y[0]=='U'); dn=sum(mu[h] for (v,h),y in phi.items() if v=='U' and y[0]=='D')
print("bijection",len(set(phi.values()))==6,"ratio",up/dn,"odds needed for kept product:",{(x,y):mu[y[1]]/mu[x[1]] for x,y in phi.items() if x!=y})
# (3) horizon takes share 1-d, interior in equilibrium takes d: total slope. concave s_B,s_D
sB=lambda E:2*E-E*E/200; sD=lambda u:20*u**.5
def tot(E):
    best=max(range(0,int(E*1000)),key=lambda k:sB(E-k/1000)+sD(k/1000)); return best/1000
E=50.; h=1.; u0,u1=tot(E),tot(E+h)
S=lambda E,u:sB(E-u)+sD(u)
print("interior share",round(u1-u0,3),"total slope",round(S(E+h,u1)-S(E,u0),4),"horizon slope s_B'",round(2-(E+h/2-(u0+u1)/2)/100,4))
