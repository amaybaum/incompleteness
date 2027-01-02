from g3 import *
bx=Box(-7,9,-7,7,-40,60)
G=[(-1,1,-38,58,1,0),(1,-1,-38,58,1,0),(3,1,-38,58,1,0)]
for d in range(-24,25,4):
    f=lambda t: bx.field(G,[(0,0,'R',2,1),(2,0,'R',2+d,1)],t)
    t=-90 if d<=0 else -90
    a,b=f(t-1),f(t)
    while t<130: a,b=step3(a,b);t+=1
    ga,gb=bx.field(G,[],t-1),bx.field(G,[],t)
    print(d,findlag(bx,a,b,t,0,0),findlag(bx,a,b,t,2,0),abs(a).max(),abs(b).max(),len([1 for q in rest(bx,a-ga,b-gb,t) if (q[0],q[1]) not in ((0,0),(2,0))]))
