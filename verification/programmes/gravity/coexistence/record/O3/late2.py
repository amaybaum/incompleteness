from late import *
# (1) all four present, one arm late/early by s: is the output (0,-1) on ray -12 right, and are finally all marks free movers?
def full(s_max=20):
    r={}
    for late in range(4):
        for s in range(-s_max,s_max+1,2):
            w=gate((1,1,1,1),late,s,T=80);f=free(w);r['abcd'[late],s]=(w.has((0,-1),-12),len(f),all(q[1]!='?' for q in f))
    return r
# (2) copy gate (one right mover, two left helpers): signal late by s -> copies late by s?
def copyg(s_max=20): return {s:(lambda w:(w.has((0,1),-12-s),w.has((0,-1),-12-s),len(w.marks())))(gate((1,0,1,1),0,s,T=80)) for s in range(-s_max,s_max+1,2)}
# (3) one flip in front of a mover on its own line: how late afterwards
def onearm():
    o=set()
    for t in range(0,12):
        for z in range(-20,30):
            if (z+t)%2:continue
            w=W(12,12,4,(6,6,120));w.mover((0,0),0,1);w.run(t);w.flip((0,0,z));w.run(70-t)
            o.add(tuple(sorted(q[2] for q in free(w) if q[1]=='R' )) and next((-q[2] for q in sorted(free(w),key=lambda q:-q[2]) if q[1]=='R' and q[2]<=0 and q[2]>=-2),'gone'))
    return o
if __name__=='__main__':
    r=full();print('one arm shifted, majority of the other three: output wrong at',[k for k,v in r.items() if not v[0]],'marks',sorted({v[1:] for v in r.values()}))
    print('copy gate',copyg());print('delays by one own-column flip',onearm())
    # (4) three voters in prisms with pitch 5, inputs prepared separately; all single flips in a box
    from collections import Counter
    c=Counter()
    for inp in ((1,1,1,1),(1,1,0,1),(1,0,0,1),(0,0,0,1)):
        b0=W(20,12,4,(3,6,100));m=10
        for v in range(3):
            for i,((x,y),d) in enumerate([((1,0),1),((-1,0),1),((0,1),-1),((0,-1),-1)]):
                if inp[i]: b0.mover((x+5*v,y),-d*m,d)
        exp=sum(inp[:3])>=2
        for t in range(0,20):
            b=b0.copy().run(t)
            for x in range(-2,13):
                for y in range(-3,4):
                    for z in range(-24,25):
                        if (x+y+z+t)%2:continue
                        w=b.copy();w.flip((x,y,z));w.run(60-t);c[sum(w.has((5*v,-1),-12)!=exp for v in range(3))]+=1
    print('three voters: number of wrong outputs per flip',c)
