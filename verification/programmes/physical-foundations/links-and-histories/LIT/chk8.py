from itertools import product as P
b=(0,1)
ph={(0,0):1,(0,1):1j,(1,0):1j,(1,1):1}
def hh(q,r,a,c): return (-1)**(q*a^r*c)
def out(x,y,c0):
  o={}
  for q,r in P(b,b):
    r2=r^(x&y)
    z=sum(hh(q,r2,*m)*ph[m]*hh(*m,*c0) for m in P(b,b)) # /4
    o[q,r]=(z.real**2+z.imag**2)/16
  return o
for c0 in P(b,b):
  t={(x,y):out(x,y,c0) for x,y in P(b,b)}
  print(c0,"marginals",{(round(v[0,0]+v[0,1],9),round(v[0,0]+v[1,0],9)) for v in t.values()},"S",sum((-1)**(x&y)*sum((-1)**(q^r)*p for (q,r),p in v.items()) for (x,y),v in t.items()))
