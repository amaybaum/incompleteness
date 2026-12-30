from d1 import *
def one(D,pul,t1):
    osc=device(D); t=-30; a,b=field(osc,pul,t-1),field(osc,pul,t)
    while t<t1: a,b=step(a,b); t+=1
    return parse(z,a,b,t)
for D in (28,30,32): 
    for t1 in (60,150,230,260,300): print(D,t1,one(D,[('R',2,1)],t1))
