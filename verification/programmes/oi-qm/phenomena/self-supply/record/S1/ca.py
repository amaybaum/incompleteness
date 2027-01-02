# independent python marks-CA on stripes, sets of cells; also raw rule in ca_raw
from collections import defaultdict
def step(a,b):
    """a: set at t-1, b: set at t -> set at t+1"""
    n=defaultdict(int);k=defaultdict(int)
    for (x,y,z) in b:
        n[x,y,z+1]+=1;n[x,y,z-1]+=1
        for d in((1,0),(-1,0),(0,1),(0,-1)):k[x+d[0],y+d[1],z]+=1
    c=set(a)
    for r in set(n)|set(k):
        if n[r]>k[r] or k[r]>=n[r]+3: c^={r}
    return c
def show(b,t,cols,z0,z1):
    return ' '.join(''.join('#' if (x,y,z) in b else ('.' if (x+y+z+t)%2==0 else ' ') for z in range(z0,z1+1)) for x,y in cols)
if __name__=='__main__':
    import sys
    seeds={'A':([(0,0,2)],[(0,2,1),(1,1,3)]),"A'":([(0,0,0),(0,0,2),(0,2,0),(1,1,2)],[(0,0,1)])}
    for nm,(a,b) in seeds.items():
        a=set(a);b=set(b); A=[a,b]
        for i in range(60):A.append(step(A[-2],A[-1]))
        cols=sorted({c[:2] for s in A for c in s});print(nm,cols)
        for t in list(range(0,14))+list(range(40,53)):print('%3d'%t,show(A[t],t+0,cols,-9,11))
