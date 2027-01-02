from field import *
import field as F
TA=lambda h: -h if h<=1 else -(2*h-1)
TB=lambda h: -h if h<=1 else -(2*h-2)
TU={'U1':lambda h:2*h if h<=1 else h+1,'U2':lambda h:2*h if h<=0 else h+1}
r=random.Random(5)
f=lambda H: 1 if H is None else int(bad(H,25)>0)
for un,u in TU.items():
  F.T=u
  for dn,d in(('A',TA),('B',TB)):
    n=0;N=150
    for _ in range(N):
        p,q=r.choice([(1,1),(.5,.5),(.2,.8),(.9,.1)])
        cu=[3*k for k in range(-60,60) if r.random()<p];cd=[3*k for k in range(-60,60) if r.random()<q]
        # make origin sensible
        H=field(cu,cd,d,range(-15,16),160)
        try: n+=f(H)
        except KeyError: n+=1000
    print(un,dn,'bad',n,'of',N)
