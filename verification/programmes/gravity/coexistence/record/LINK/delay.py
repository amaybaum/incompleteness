"""Does the two-tick DELAY of one whole incoming ray leave companions that travel with the first voter's answer? (the owner's fault model, in my own raw-rule program)"""
from dbg import *
import itertools
from dbg import c as c0
from collections import Counter
def heads(in1,late,T):
    s1=[(1,0,1,0,T0),(-1,0,1,0,T0),(0,1,-1,0,T0),(0,-1,-1,0,T0)]
    a,b=bg(0),bg(1)
    for i,(X,Y,d,h,t) in enumerate(s1):
        if i==3 or in1>>i&1:
            t+=2*(i==late); a[X+c,Y+c,z0+h-d*t]^=1; b[X+c,Y+c,z0+h-d*(t-1)]^=1
    for t in range(2,T+1): a,b=b,step(a,b,t)
    A,B=a!=bg(T-1),b!=bg(T)
    up={(int(x-c),int(y-c),int(z-z0-T)) for x,y,z in np.argwhere(B) if A[x,y,z-1]}
    return up
n=0;out=Counter()
for in1 in range(8):
    for late in range(4):
        if late<3 and not in1>>late&1: continue
        n+=1; e1,e2=(heads(in1,late,T)-heads(in1,-1,T) for T in(30,40)); com=e1&e2
        out[tuple(sorted(com))]+=1
print(n,'delay cases; signals that travel upwards in addition to the undisturbed run (column x,y, distance behind tick):')
for k,v in out.most_common(): print(v,k)
print('number of upward signals: undisturbed -> delayed')
cc=Counter()
for in1 in range(8):
    for late in range(4):
        if late<3 and not in1>>late&1: continue
        u=heads(in1,-1,40);v=heads(in1,late,40); cc[len(v)-len(u)]+=1
        if len(v)>len(u): print('more:',in1,late,sorted(u),sorted(v))
print('change in number:',dict(cc))
import random
random.seed(1)
L=[list(map(int,l.split('<')[0].split())) for l in open('e24.txt') if '<-' in l]; f=Counter()
def flip(in1,fl,T):
    s1=[(1,0,1,0,T0),(-1,0,1,0,T0),(0,1,-1,0,T0),(0,-1,-1,0,T0)]
    a,b=bg(0),bg(1)
    for i,(X,Y,d,h,t) in enumerate(s1):
        if i==3 or in1>>i&1: a[X+c0,Y+c0,z0+h-d*t]^=1; b[X+c0,Y+c0,z0+h-d*(t-1)]^=1
    X,Y,Z,t0=fl
    if t0==1:b[X+c0,Y+c0,Z+z0]^=1
    for t in range(2,T+1):
        a,b=b,step(a,b,t)
        if t==t0:b[X+c0,Y+c0,Z+z0]^=1
    A,B=a!=bg(T-1),b!=bg(T)
    return sum(1 for x,y,z in np.argwhere(B) if A[x,y,z-1])

S=random.sample(L,60)
for v in S: f[flip(v[0],v[2:6],40)-len(heads0(v[0],40)) if False else flip(v[0],v[2:6],40)-flip(v[0],(9,9,40,99),40)]+=1
print('single flips that make the linked voters fail, change in number of upward signals (60 sampled):',dict(f))
