"""two streams with independent arrival times (even ticks, gaps >= 4 inside each lane): does the contact fire exactly when two signals
have the same nominal arrival tick, delayed by 2 per earlier meeting?  A stream on the 2-tick lattice = a word at Q = 2."""
import random, itertools
from lanes import fires, expect
r=random.Random(2)
def stream(n,g,p):
    w=[0]*n;i=0
    while i<n:
        if r.random()<p: w[i]=1;i+=g
        else: i+=1
    return w
if __name__=='__main__':
    ex=[w for w in itertools.product((0,1),repeat=9) if not any(w[i]&w[i+1] for i in range(8))]
    bad=sum((lambda f:f[0]!=expect(A,B,2,2) or not f[1])(fires(A,B,2,2)) for A in ex for B in ex)
    print('all pairs of streams of 9 places, gap >= 4 ticks:',len(ex)**2,'wrong',bad)
    for g in (1,2,3,5):
        bad=0
        for _ in range(60):
            A,B=stream(200,g,r.choice((.2,.6,1))),stream(200,g,r.choice((.2,.6,1)))
            for i in range(200):   # raise the number of meetings
                pass
            f=fires(A,B,2,2); bad+=f[0]!=expect(A,B,2,2) or not f[1]
        print('gap',2*g,'ticks, 60 random pairs of streams of 400 ticks, wrong',bad)
