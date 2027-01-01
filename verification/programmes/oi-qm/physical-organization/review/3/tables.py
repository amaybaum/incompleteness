"""Compute the four relevant uniform joint masses and recursion independently."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import product

digits=range(8)
def rnd(k):
    return (k+1)//3

def one():
    # Enumerate six face digits. The previous centre is forced by target i.
    good=Counter()
    for x,y,r,s,t,u in product(digits,repeat=6):
        z=r+s+t+u
        diff=rnd(z+x+(y^4))-rnd(z+y+(x^4))
        for i in (4,2):
            j=(i+diff)%8
            if j in (4,2):
                good[i,j]+=1
    return good,8**7

@cache
def variation(a,b):
    return Counter(rnd(b+x+y+z)-rnd(a+x+y+z) for x,y,z in product(digits, repeat=3))

def moving():
    # At the three negative axial neighbours, current Y minus current X
    # before modular reduction. Pairwise shared face diagonals are a,b,c.
    joint=Counter()
    for o,a,b,c in product(digits,repeat=4):
        x=(a+1)%8
        y=(b+1)%8
        effects=(variation(o+c+x,o+c+a),variation(o+c+b,o+c+y),variation(o+x+b,o+a+y))
        for delta in product(*effects):
            joint[delta,o]+=effects[0][delta[0]]*effects[1][delta[1]]*effects[2][delta[2]]
    assert sum(joint.values())==8**13
    # The six new X-neighbour digits are independent uniform by free previous digits.
    # The centre is forced by the first answer. Use that centre's conditional count.
    good=Counter()
    untouched=Counter(sum(v) for v in product(digits,repeat=3))
    for delta in set(d for d,_ in joint):
        for values in product(digits,repeat=3):
            h=sum(values)
            k=sum((i+d)%8 for i,d in zip(values,delta))
            for tail,num in untouched.items():
                p=rnd(tail+h)
                q=rnd(tail+k)
                for i in (3,4):
                    o=(p-i)%8
                    j=(q-o)%8
                    if j in (3,4):
                        good[i,j]+=num*joint[delta,o]
    return good,8**19

def integrate(hist):
    # Put density 32 on the top 1/32 and zero elsewhere.
    mass=F(1,32)
    score=F(0)
    for value in sorted(hist,reverse=True):
        take=min(hist[value],mass)
        score+=value*take
        mass-=take
    assert mass==0
    return 32*score

def recur(hist,beta):
    out=Counter()
    base=F(0)
    heights=[F(0),F(1,2)+beta,1-beta,F(1)]
    for t in sorted(hist):
        end=base+hist[t]
        for k in range(3):
            joint=max(F(0),min(end,heights[k+1])-max(base,heights[k]))
            for b in range(4):
                out[t+(b%(1<<k)).bit_count()]+=joint/4
        base=end
    assert sum(out.values())==1
    return out

for f,target,up in ((one,[21846,131072],(833336,753582)),
                    (moving,[1824789682839908,11332564482071920],(851297,767832))):
    data,N=f()
    print(f.__name__,sorted(data.items()),'denominator',N)
    assert sorted(data.values())==sorted(target*2)
    beta=F(sum(data.values()),N)
    histories=[]
    for v in data.values():
        c=F(v,N)
        histories.append({0:F(3,4)+c,1:F(1,4)-2*c,2:c})
    for n in range(1,5):
        value=sum(map(integrate,histories))/(8*n)
        print('n',n,'bound',value,'decimal',float(value))
        if n in (1,4):
            assert -((-10**6*value)//1)==up[int(n==4)]
        histories=[recur(h,beta) for h in histories]
