"""Two devices, raw rule in space, own start states.  Timetable: supply spacings 238 (questions), 240 (facts), 242 (plans) give cycles of 244."""
import itertools, numpy as np, sys
from sim import *
Q=12;H=60;B0=20
def sched(h,sp=(238,240,242),B0=B0):
    q=[];f=[];p=[]
    for j,(c,a,b,F) in enumerate(h):
        for d in (0,1):                                   # the two halves of a cycle
            base=B0+4*Q*d
            q+=[base+sp[0]*j+Q*(2*c+i) for i in (0,1)]; f+=[base+sp[1]*j+Q*a,base+sp[1]*j+Q*(2+b)]
            for g in (0,1):                               # plan signal for question g, half d: F or its opposite
                x0,x1=F[2*g]^d,F[2*g+1]^d; t=base+2*d+H+sp[2]*j+Q*2*g
                if x0 and x1: p.append(t)                 # meet the first of the pair
                elif x1: p.append(t+Q)                    # second, in step
                elif x0: p.append(t+Q+2)                  # second, late
    return q,f,p
def good(h,f,g,B0=B0):
    """own reading: device 1: slot names question and answer, twice; device 2: one act, its half names F(question,answer)"""
    if len(f)!=2*len(h) or len(g)!=len(h): return False
    for j,(c,a,b,F) in enumerate(h):
        v=(a,b)[c]; t=B0+244*j
        if f[2*j:2*j+2]!=[t+Q*(2*c+v)+1,t+4*Q+2+Q*(2*c+v)+1]: return False
        u=g[j]-t-H; half=0 if u<4*Q+1 else 1
        if half!=1-F[2*c+v] or not 0<=u-half*(4*Q+2)-2*c*Q<2*Q: return False
    return True
one=[(c,a,b,F) for c,a,b in itertools.product((0,1),repeat=3) for F in itertools.product((0,1),repeat=4)]
def batch(hs,T,sp=(238,240,242),**k):
    r=run(world(T,H,[sched(h,sp) for h in hs],**k),T,H,[(-1,1,0),(-3,1,H)])
    return sum(not good(h,ticks(r,0,i),ticks(r,1,i)) for i,h in enumerate(hs))
if __name__=='__main__':
    rng=np.random.default_rng(77); what=sys.argv[1]
    if what=='pairs':
        two=list(itertools.product(one,repeat=2)); n=int(sys.argv[2]); pick=two if n==0 else [two[i] for i in rng.permutation(len(two))[:n]]
        print('two cycles, raw rule:',len(pick),'histories, bad',sum(batch(pick[i:i+512],460) for i in range(0,len(pick),512)))
    if what=='rest':
        R=lambda n,N:[[one[i] for i in rng.integers(0,128,N)] for _ in range(n)]
        print('one cycle, all 128: bad',batch([[x] for x in one],215))
        print('four cycles, raw rule, 512 random histories: bad',batch(R(512,4),950))
        print('two cycles, random values outside 11x5 columns, 512 random histories: bad',batch(R(512,2),460,rod=(-7,3,-1,3),rng=rng))
        for sp in ((240,240,240),(238,240,240),(240,240,242)): print('supply spacings',sp,': bad',batch(R(512,2),470,sp=sp),'of 512')
