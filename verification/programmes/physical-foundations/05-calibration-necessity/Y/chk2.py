from fractions import Fraction as F
import math
# (1) uniform prior, bijection on 3x4 states: ladder thermal, not detailed balance
N=[[1,1,2],[2,1,1],[1,2,1]]          # N_ij = number of h with i->j, |H|=4
print("rows",[sum(r) for r in N],"cols",[sum(N[i][j] for i in range(3)) for j in range(3)],
 "up/down 12,23,13:",F(N[0][1],N[1][0]),F(N[1][2],N[2][1]),F(N[0][2],N[2][0]))
slots={j:[(j,h) for h in range(4)] for j in range(3)}; phi={}
for i in range(3):
    h=0
    for j in range(3):
        for _ in range(N[i][j]): phi[(i,h)]=slots[j].pop(); h+=1
print("bijection:",len(set(phi.values()))==12)
# (2) contracted sphere: links/links0, Euclidean area/area0, density ratio
for v in (0.1,0.2,0.4):
    c=math.sqrt(1-v*v); e=v
    A=(2*math.pi+math.pi*(c*c/e)*math.log((1+e)/(1-e)))/(4*math.pi)
    L=(1+2*c)/3
    print(v,"count-1",round(L-1,8),"area-1",round(A-1,8),"density-1",round(L/A-1,8),"over v^4",round((L/A-1)/v**4,4))
# (3) one background only: s' = 1+x^2(1-x^2)^2 (function of mass) equal at both horizons, not constant
from math import sqrt
for x in (0.1,0.3,0.5):
    m=x-x**3; y=(-x+sqrt(4-3*x*x))/2
    g=lambda z:1+(z-z**3)**2
    print("x_b",x,"x_c",round(y,6),"s'_b",round(g(x),8),"s'_c",round(g(y),8))
