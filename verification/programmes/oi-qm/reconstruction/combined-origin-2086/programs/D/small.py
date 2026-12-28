import itertools
def step(a,b,d):
    out=set(a)
    for v in b:
        for k in range(d):
            for s in(1,-1):
                u=list(v);u[k]+=s;out^={tuple(u)}
    return out
# (i) T coins at the origin at times s+1..s+T: pulled-back pattern at distance < s depends on the two parities only
s,T=30,5; ok=True; near={}; diff=0
for w in itertools.product((0,1),repeat=T):
    X=[set(),set()]
    for k,c in enumerate(w):
        if c:
            t=s+1+k;a,b=set(),{(0,)}           # (x_{t-1},x_t) flip; backward = same rule with slices swapped
            p,q=b,a                            # p=x_t,q=x_{t-1}
            for _ in range(t): p,q=q,step(p,q,1)
            X[0]^=q;X[1]^=p                    # q=x_{-1}, p=x_0
    par=(sum(w[0::2])%2,sum(w[1::2])%2)
    n=tuple(frozenset(v for v in Z if abs(v[0])<s) for Z in X); ok&=near.setdefault(par,n)==n
    diff=max(diff,sum(1 for Z in X for v in Z if abs(v[0])>=s))
print('near block depends on parities only:',ok,'distinct patterns',len(set(near.values())),'max far flips',diff,'allowed',4*T)
# (ii) two dimensions, window [-1,1]^2: flip (1,0) at tick 0; optionally undo the flip at (1,1) at tick 1; what enters from outside at tick 2?
for undo in(0,1):
    a,b=set(),{(1,0)}
    a,b=b,step(a,b,2)
    if undo:b^={(1,1)}
    a,b=b,step(a,b,2)
    print('2D undo',undo,'outside neighbours of the window changed at tick 2:',sorted(v for v in b if max(map(abs,v))==2 and min(map(abs,v))<2))
# control: the same in one dimension, any undo inside: nothing ever comes back
import random
random.seed(1);bad=0
for _ in range(300):
    R=random.randint(1,3);a,b=set(),{(random.randint(-R,R),)}
    for t in range(12):
        n=step(a,b,1);a,b=b,n
        l=((R+1,) in b)^((R,) in a); r=((-R-1,) in b)^((-R,) in a); bad+=l+r
        b^={(i,) for i in range(-R,R+1) if random.random()<.5}
print('1D returned inputs in 300 random controls:',bad)
