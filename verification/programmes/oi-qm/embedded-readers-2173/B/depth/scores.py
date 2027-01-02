"""Supplied raw source alternatives and complete finite scored attempts."""
from fractions import Fraction as Q
from itertools import product
import numpy as np
from variants import install, schedule, natural, expected, val, L, word
from material import step, guard


def reference():
    states=list(product(range(5),range(4),range(2),range(2),range(2)))
    u,v,b,c,d=np.array(states).T
    a=np.full((len(states),4,4,128),3,dtype=np.int16)
    x=a.copy()
    # Independent patches on the same channel, relative coordinates.
    x[:,1,0,0]=u
    x[:,3,0,0]=v
    x[:,0,1,0]=2
    x[:,1,0,20]=3+b
    x[:,3,0,20]=3+c
    x[:,0,1,20]=3+d
    x[:,0,3,20]=2
    y=step(a,x)
    guard(y)
    z,w=val(y,(0,0,0)),val(y,(0,0,20))
    assert np.all(z==1+(u+v)//3)
    assert np.all(w==3+b*c*d)
    print('source joint',[(i,j,int(np.sum((z==i)&(w==j))))
                            for i,j in product((1,2,3),(3,4))])
    return [Q(int(np.sum(z==3)),len(states)),Q(int(np.sum(w==4)),len(states))]


def probability(t,i,faults):
    fact={29:i%2,33:(i%2)^(i//2),41:i//2}[t]
    return sum(prob for wrong,pred,prob in faults
               if int(pred[3-i if wrong else i])==fact)


def trial(base,t):
    def read(s,e):
        return word((val(natural(base,t,delay=s,erase=e)[t+2],L)<4).astype(int))
    ideal=read(0,-1)
    slip=read(1,-1)
    assert read(-1,-1)==slip
    miss=[read(0,j) for j in range(len(schedule(t)))]
    print(t,'ideal',ideal,'slip',slip,'drop',','.join(miss))
    return ideal,slip,miss


def compare(scripts,r,kind):
    results=[]
    for t,(good,late,omit) in scripts.items():
        law=[]
        for flip,mass in ((False,1-r),(True,r)):
            choices={'on time':[good],
                     'always slip':[late],
                     'independent 1/8':[good]*7+[late],
                     'miss one':omit,
                     'slip on flip':[late if flip else good]}[kind]
            law.extend((flip,d,mass/len(choices)) for d in choices)
        assert sum(p for _,_,p in law)==1
        correct=[probability(t,i,law) for i in range(4)]
        results.append(sum(correct)/4)
        print(t,*map(str,correct))
    print(kind,r,*map(str,results),
          'squared length',sum((2*z-1)**2 for z in results))


if __name__=='__main__':
    r,s=reference()
    assert (r,s)==(Q(3,20),Q(1,8))
    h=install(52)
    scripts={t:trial(h,t) for t in expected}
    for name in ['on time','always slip','independent 1/8','miss one','slip on flip']:
        compare(scripts,r,name)
    compare(scripts,s,'on time')
