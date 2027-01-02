import numpy as np
from core import P,r4,R,Sim
w=np.arange(-220,221)
def ax(rest,tr,T):
    a=sum((s*r4(-1)*(w==x) for x,s in rest),0*w);b=sum((s*r4(0)*(w==x) for x,s in rest),0*w)
    for d,c in tr:a=a+P(c,d*w,-1);b=b+P(c,d*w,0)
    for _ in range(T): n=np.zeros_like(b);n[1:-1]=R(b[:-2]+b[2:])[...]-a[1:-1];a,b=b,n
    return a,b
def two():
    tr=[(1,106),(-1,112)]; out=[]
    for x in(0,4,8):
        a,b=ax([(x,1)],tr,320); i=np.abs(w)<=36; out.append((a[i].any(),[int(z) for z in w[i][b[i]!=0]]))
    n=[ax([(x,1)],[],320)[1] for x in(0,4)]
    return out[0]==out[1]==(False,[0]) and out[2]==(False,[4]) and n[1][w==4][0]==1
def local():
    import loc
    p0,p1=P(60,loc.zz,-1),P(60,loc.zz,0); ref=loc.run(p0,p1,240)
    d=[loc.difflist(ref,loc.run(p0,p1,240,[(0,0,0,1,v)])) for v in(1,-1)]
    return d[0]==[(0,0,0,-3,1)] and len(d[1])>300
