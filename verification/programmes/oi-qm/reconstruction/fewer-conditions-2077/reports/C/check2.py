# x/(d^2+2d) as explicit mixture of axis products, exact, random x with |coordinates|<=1
from fractions import Fraction as F
import random
random.seed(1)
def pr(d,i,j,s,t):
    v=[F(0)]*(2*d+d*d); v[i]+=s; v[d+j]+=t; v[2*d+d*i+j]+=s*t; return v
for d in (1,2,3,4):
    for _ in range(10):
        r=lambda:F(random.randint(-7,7),7)
        x=[r() for _ in range(2*d+d*d)]; D=d*d+2*d; W=[]
        for i in range(d):
            for s in(1,-1):
                for t in(1,-1):
                    W.append(((1+s*x[i])/4/D,pr(d,i,0,s,t))); W.append(((1+t*x[d+i])/4/D,pr(d,0,i,s,t)))
            for j in range(d):
                for s in(1,-1):
                    for t in(1,-1): W.append(((1+s*t*x[2*d+d*i+j])/4/D,pr(d,i,j,s,t)))
        assert all(w>=0 for w,_ in W) and sum(w for w,_ in W)==1
        assert [sum(w*v[k] for w,v in W) for k in range(len(x))]==[y/D for y in x]
print("inclusion with d^2+2d: ok for d=1..4, 10 random x each")
