# check of the 2sqrt2 step and its conditions: for given c and eps find if a silent joint distribution exists (interval test for g=mean st)
import math,random
def ok(c,e=0):           # c[i][b]; feasible g interval
    lo,hi=-1,1
    for b in(0,1):
        for d in(0,1):
            m=c[0][b]*c[0][d]; n=c[1][b]*c[1][d]
            # means may miss by e: shrink both towards 0 in the best way
            A=max(0,abs(m+n)-2*e); D=max(0,abs(m-n)-2*e)
            lo=max(lo,A-1); hi=min(hi,1-D)
    return lo<=hi+1e-12
random.seed(1)
for e in(0,.1,.25,.5):
    best=0
    for _ in range(300000):
        if random.random()<.5:
            x=random.random(); y=x if random.random()<.5 else random.random(); c=[[x,x],[y,-y]]
        else: c=[[random.uniform(-1,1)for _ in'ab']for _ in'ab']
        if ok(c,e): best=max(best,abs(c[0][0]+c[0][1]+c[1][0]-c[1][1]))
    print(e,best,math.sqrt(8+16*e))
