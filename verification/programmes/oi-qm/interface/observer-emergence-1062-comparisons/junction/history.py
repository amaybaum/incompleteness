from devices import *
from collections import defaultdict
def test(t):
    outcomes=[]
    for x,i in product(range(7),range(25)):
        traces=[]
        for seq in product(bits,repeat=2):
            H=run(seq,pair,t)
            s=invert(H[-1],x,i,7)
            trace=[s[-7:]]
            for _ in range(t,7):
                s=tick(s)
                trace.append(s[-7:])
            traces.append((tuple(v[-7:] for v in H[:-1])+tuple(trace),s))
        last=len({z[0][-1] for z in traces})
        full=len({z[0] for z in traces})
        outcomes.append((last,full))
    print(t,sum(v==4 for v,h in outcomes),sum(h==4 for v,h in outcomes),min(h for v,h in outcomes))
print('tick / distinguishable at 7 / by history / minimum distinct histories')
for t in range(8):test(t)
# A shared physical failure inside the receiver erases the second message
# forever. The second bit cannot reach x>=0 before tick 7.
for x in (0,1):
    for y,z in [(0,2),(1,3),(2,0),(3,1)]:
        T={}
        for b,c in product(bits,repeat=2):
            s=run((b,c),pair,1)[1]
            assert s[x-7]>>(5*y+z)&1
            v=invert(s,x,5*y+z,7)
            trace=[v[-7:]]
            for t in range(2,6):
                v=tick(v)
                trace.append(v[-7:])
            assert v[-8]==0 and trace==T.setdefault(b,trace)
print('All eight single deletions at tick 1 leave a permanent blank at x=-1 by tick 5.')
print('PASS')
