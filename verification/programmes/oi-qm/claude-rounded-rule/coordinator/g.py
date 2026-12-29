from collections import defaultdict
def step(a,b):
    S=defaultdict(int)
    for (x,y,z),v in b.items():
        for d in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)): S[x+d[0],y+d[1],z+d[2]]+=v
    n={}
    for c in set(S)|set(a):
        v=(S.get(c,0)+1)//3-a.get(c,0)
        if v: n[c]=v
    return b,n
a={(1,0,0):-1,(0,1,0):-1,(0,0,1):-1}; b={(0,0,0):-2}
A,B=a,b
for t in range(1000):
    a,b=step(a,b)
    if (t+1)%5==0:
        s=(-1)**((t+1)//5);m=(t+1)//5
        sh=lambda p,k:{(x+k*m,y+k*m,z+k*m):s*v for (x,y,z),v in p.items()}
        r=([k for k in(1,-1) if a==sh(A,k) and b==sh(B,k)]); assert r==[-1]
