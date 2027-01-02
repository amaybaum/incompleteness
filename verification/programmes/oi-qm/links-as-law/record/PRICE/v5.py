import random,copy
from v4 import *
print('pairs start 6 places farther apart, carriers with them:',*S('psi',T=80,early=True))
random.seed(5)
bad={}
def rnd(n):
    g=W(n)
    for _ in range(15): 
        if n>1: g.add(*random.sample(range(n),2))
        g.turn(random.randrange(n),0,0);
        if random.random()<.5: g.shift(random.randrange(n))
    g.x=[random.randrange(2) for _ in range(n)];return g
for _ in range(6000):
    n=random.randrange(1,5);g=rnd(n);k=(g.key(),tuple(g.x));o=random.choice(['add','turn','shift4','shift+-'])
    a=random.randrange(n)
    if o=='add':
        if n<2: continue
        b=random.choice([i for i in range(n) if i!=a]);g.add(a,b);g.add(a,b);ok=(g.key(),tuple(g.x))==k
    elif o=='turn':
        t,m=random.randrange(2),random.randrange(2);q=g.turn(a,t,m);q=g.turn(a,*q);ok=(g.key(),tuple(g.x))==k and q==(t,m)
    else: [g.shift(a) for _ in range(4)];ok=(g.key(),tuple(g.x))==k
    bad.setdefault(o[:5],[0,0]);bad[o[:5]][0]+=1;bad[o[:5]][1]+=not ok
print('contact and its inverse [tests, failures]',bad)
