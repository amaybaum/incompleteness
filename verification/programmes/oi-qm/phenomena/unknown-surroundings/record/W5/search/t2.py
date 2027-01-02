import sys
from desc import *
def full(up,dn,Tm,verbose=0):
    H=raw(up,dn,Tm,Tm+90);c,d=clk(up),cld(dn,0);bad=[];ty=set()
    for t in range(1,Tm):
        for z in range(-Tm-40,Tm+41):
            q=descr(c,d,t,z)
            q=[r for r in q if not(r[0] in 'DC' and r[4] and 0)]
            sig=any(t-z==p and t<=(p+1)//2+k for k,p in enumerate(up)) or any(t+z==p and t<=p//2+k for k,p in enumerate(dn))
            if len(q)>1: bad.append(('multi',t,z,q))
            elif q:
                if q[0][4]!=bool(H[t][z]): bad.append(('val',t,z,q,H[t][z]))
            elif sig!=bool(H[t][z]): bad.append(('vac',t,z,H[t][z]))
    return bad
r=random.Random(1)
for sp in (4,):
    for n in range(60):
        def w(a):
            o=[];x=a
            while x<50:
                x+=2*r.randrange(0,4) if n%3 else 0;o.append(x);x+=sp
            return o
        up,dn=w(5),w(4)
        if n==0: dn=[]
        if n==1: up=[]
        b=full(up,dn,60); tot=globals().get("tot",0)+len(b)
for w in ([],[9]),([5],[4]),([5],[8]),([9],[8]),([7],[4]):
    b=full(*w,40); print(w,len(b),b[:3])
print("spacing>=4, 60 pairs of words, faults",tot)
