from ca import *
import random
def fires(bits,Q,z0=-20):
    a,b=set([(0,0,0)]),set([(0,2,-1),(1,1,1)])
    for j,x in enumerate(bits):
        if x:b.add((2,2,z0-1-Q*j));a.add((2,2,z0-2-Q*j))
    T=20+Q*len(bits)+2*sum(bits)+30; out=[]
    for t in range(1,T):
        if (1,2,0) in b: out.append(t)
        a,b=b,step(a,b)
    bad=[r for r in b if r[:2] not in((0,0),(0,1),(0,2),(1,1),(2,2),(1,2))]
    ups=sorted(r[2] for r in b if r[:2]==(2,2) and r[2]>0);dn=[r[2] for r in b if r[:2]==(2,2) and r[2]<0]
    # expected fire time: arrival of j delayed by 2*#ones before
    exp=[];c=0
    for j,x in enumerate(bits):
        if x: exp.append(1+ (0-(z0-1-Q*j)) + 2*c +1); c+=1
    return out==exp, out[:3],exp[:3],len(ups),len(dn),len(bad)
if __name__=='__main__':
    for Q in(4,6,8,10,12):
        r=[]
        for s in range(6):
            rnd=random.Random(s);bits=[rnd.random()<.6 for _ in range(30)];x=fires(bits,Q);r.append((x[0],x[3]==sum(bits),x[4]==sum(bits),x[5]))
        print(Q,r,x[1:3])
