# coordinator's own check of the three-cell and four-cell movers, whole numbers, unbounded lattice (step from g.py's definition)
from collections import defaultdict
def step(a,b):
    S=defaultdict(int)
    for (x,y,z),v in b.items():
        for d in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)): S[x+d[0],y+d[1],z+d[2]]+=v
    n={c:(S.get(c,0)+1)//3-a.get(c,0) for c in set(S)|set(a)}
    return b,{c:v for c,v in n.items() if v}
for name,a,b,dz in(("three-cell",{(0,0,0):-1,(0,0,2):1},{(0,0,1):-2},2),("four-cell",{(0,0,1):2,(0,0,3):2},{(0,0,0):1,(0,0,4):-1},-2)):
    A,B=a,b; mx=0
    for t in range(1,1001):
        a,b=step(a,b); mx=max(mx,len(b))
        if t%10==0:
            m=t//10*dz; sh=lambda p:{(x,y,z+m):v for (x,y,z),v in p.items()}
            assert a==sh(A) and b==sh(B),(name,t)
    print(name,"exact for 1000 ticks, at most",mx,"cells, distance",m)
