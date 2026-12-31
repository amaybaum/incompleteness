from field import *
import field as F
from two import TA,TB,TU
def cmpr(cu,cd,d,W=40,t0=-20,T=45):
    H=field(cu,cd,d,range(t0,t0+T),160)
    Z=range(-W-T-2,W+T+3)
    o={z:H[0][z] for z in Z};n={z:H[1][z] for z in Z}
    diff=[]
    for t in range(2,T):
        m={z:o[z]^(n[z-1]+n[z+1]>n[z]) for z in n if z-1 in n and z+1 in n}
        o,n=n,m
        diff+=[(t+t0,z,H[t][z],m[z]) for z in range(-W,W+1) if H[t][z]!=m[z]]
    return diff
for un,u in TU.items():
  F.T=u
  for dn,d in(('A',TA),('B',TB)):
    print(un,dn,[cmpr([0],[3*k],d) for k in(-5,-4,-1,0,1,2,5)])
