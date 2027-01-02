from field import *
import field as F
from two import TA,TB,TU
F.T=TU['U1'];d=TB
def fld(c,dd,t): return field([c],[dd],d,[t],160)[0]
def run(k,t0=-24,T=60):
    H=field([0],[3*k],d,[t0,t0+1],160);Z=range(-110,111)
    o={z:H[0][z] for z in Z};n={z:H[1][z] for z in Z}
    for t in range(2,T):
        m={z:o[z]^(n[z-1]+n[z+1]>n[z]) for z in n if z-1 in n and z+1 in n}; o,n=n,m
    return n,t0+T-1
for k in(-5,-3,-1,0,1,2,5):
    n,t=run(k)
    s=[(sum(n[z]!=fld(a,b,t)[z] for z in range(-45,46)),a,b-3*k,) for a in range(-7,8) for b in range(3*k-7,3*k+8)]
    s.sort();print(k,s[:4], 'offs', sorted((sum(n[z]!=fld(a,b,t)[z+sh] for z in range(-44,45)),a,b-3*k,sh) for a in range(-7,8) for b in range(3*k-7,3*k+8) for sh in(-1,1))[:3])
