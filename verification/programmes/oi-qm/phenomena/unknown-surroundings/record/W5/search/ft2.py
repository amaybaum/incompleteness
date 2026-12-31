from field import *
import field as F
f=lambda H: 1 if H is None else int(bad(H,25)>0)
print('up',[f(field([k],[],lambda h:0,range(-20,30),90)) for k in range(6)])
for s1,s2 in ((1,2),(2,1)):
  for h0 in range(-3,4):
    for e in range(-3,4):
      TT=lambda h: -(s1*h) if h<=h0 else -(s2*(h-h0)+s1*h0+e)
      for k in range(3):
        if not f(field([],[k],TT,range(-20,30),90)): print('dn',s1,s2,h0,e,k,[TT(h) for h in range(-4,6)])
