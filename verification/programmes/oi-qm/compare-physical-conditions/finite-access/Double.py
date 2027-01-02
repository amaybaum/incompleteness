"""Dense q=3 reproduction and one-site witness. Background sliced to a box
with an exact halo. Each outside site has at most one in-box neighbour."""
import itertools
from fractions import Fraction as F

strip='... .-. +++ -.. .-. +-+ ..+ -+. -.- ... .+. -+- -.- ...'.split()
def start(a,b,p):
    # index with x first to distinguish independent implementation
    u={(x,y):1 for x in range(3) for y in range(35)}
    v=u.copy()
    for bit,side in ((a,0),(b,1)):
        for x in range(3):
            for y in range(17):
                j=34-y if side else y
                # radius-one displacements of the original code
                if y<3:
                    d=[[-1,-1,-1],[-bit,1-2*bit,-bit],[-1,1,1]][y][x]
                else:
                    d='-.+'.index(strip[y-3][x])-1
                (u if (x+j)%2==0 else v)[x,j]+=d
    u[1,17]=2
    v[2,17]=1+p
    return u,v

def step(u,v):
    w={}
    for x,y in u:
        n=2+sum(v.get(j,1) for j in ((x-1,y),(x+1,y),(x,y-1),(x,y+1)))
        w[x,y]=((n+1)//3-u[x,y])%3
    return v,w

def measure():
    answers={}
    baseline={}
    for a,b,p in itertools.product(range(2),repeat=3):
        init=start(a,b,p)
        u,v=init
        for t in range(1,44):
            u,v=step(u,v)
            if t==12:
                assert (v[1,1+1],v[1,32])==(2-2*a,2-2*b)
            if t==24:
                assert all(h[x,y]==k[x,y] for h,k in zip((u,v),init)
                           for x,y in u if y<3 or y>31)
                assert (v[1,14],v[1,20])==(2-a,2-b)
            if t==27:
                bit=2-v[1,17]
                assert bit==((a|b) if p else (a&b))
                answers[a,b,p]=2*bit-1
            if p==0 and a<=b:
                if t==28:
                    assert v[1,18]==(1,0,2)[a+b]
                    altered=v.copy()
                    altered[1,18]=(0,2,1)[a+b]
                    assert step(u,altered)[1][1,19]!=step(u,v)[1][1,19]
                if t==34:
                    assert v[1,20]==a+b
                    signals=set()
                    for alt in range(3):
                        changed=v.copy()
                        changed[1,20]=alt
                        _,later=step(u,changed)
                        signals.add(tuple(later[site] for site in [(0,20),(2,20),(1,19),(1,21)]))
                    assert len(signals)==3
                if t==36:
                    assert v[0,17]==v[2,17]==(1,2,0)[a+b]
            if t==28:
                baseline[a,b,p]=[v[0,17],v[2,17],v[1,16],v[1,18]]
    print('t28',baseline)
    s=lambda a,b,p:answers[a,b,p]
    pair=s(1,1,1)+s(1,1,0)+s(0,1,1)-s(0,1,0)
    assert pair-s(0,0,1)==5
    assert pair-sum(F(s(a,b,1),4) for a,b in itertools.product(range(2),repeat=2))==F(7,2)
    for i in range(3):
        for j in range(3):
            dot=F(1) if i==j else -F(1,2)
            for r in range(13):
                visibility=F(r,12)
                p=(1-visibility)/3+visibility*(i==j)
                response=(1+min(2*visibility,1)*dot)/3
                if i==j: assert p-response==max(F(0),(2*visibility-1)/3)
                else: assert response-p==max(F(0),(2*visibility-1)/6)
    print("I3 AND/OR = 5, uniform two-bit control = 7/2. Trine fit 117 entries")
    return answers

if __name__=='__main__':
    print(measure())
