"""Park the answer, make room on the right and trigger a separate copy."""
from itertools import product

# right: cells 4 through 8, 1 denotes the initial residue at 4, 2 at 6
OPEN = [(1,0,2,0,0), (1,0,2,2,0), (-1,0,0,2,2), (-1,-1,0,0,2),
        (0,-1,-1,0,-2), (0,0,-1,0,-2), (0,0,1,0,2)]
CLOSE = [(0,0,1,0,2), (0,1,1,0,2), (1,1,0,0,-2), (1,0,0,-2,-2),
         (-1,0,-2,-2,0), (-1,0,-2,0,0), (1,0,2,0,0)]
ACT = [(1,1,0),(-1,-1,1),(1,0,-2),(-1,1,2),(1,-1,-1),(-1,0,0),(1,1,0)]

def program(a,d,m,f,e,b):
    rows={}
    for i in range(-1,25):
        r={}
        if i%2==0:
            r[-2]=-a*(-1)**(i//2)
            r[0]=d*(-1)**(i//2)
            r[2]=-f*(-1)**(i//2)
        else:
            r[1]=m*(-1)**((i-1)//2)
        if i<=0:
            right=OPEN[0]
        elif i<=6:
            right=OPEN[i]
        elif i>=18:
            right=CLOSE[i-18]
        else:
            right=[0,0,(-1)**((i-6)//2),0,2*(-1)**((i-6)//2)]
        for z,j in enumerate(right,4):
            if z%2==i%2:
                r[z]={0:0,1:e,-1:-e,2:-b,-2:b}[j]
        if 6<=i<=18:
            # The middle operation is in full steps (odd then even).
            x,y,z=ACT[(i-5)//2]
            if i%2==0:
                r[2]=y*f
            else:
                r[3]=z*f
        rows[i]=r
    return rows

def solve():
    laws={w:program(*w) for w in product((0,1),repeat=6)}
    h={-1:{},0:{},23:{},24:{}}
    for t in range(25):
        family=[r for w,r in laws.items() if t<=6 or w[2]==w[3]]
        def legal(z,v):
            r=(1+v)%3
            if t==24:
                return all((r+row[t].get(z-1,0)+row[t].get(z+1,0))//3==0
                           for row in family)
            return all((r+row[t].get(z-1,0)+row[t].get(z+1,0))//3 ==
                       row[t-1].get(z,0)+row[t+1].get(z,0)
                       for row in family)
        tab={0:(0,())}
        space=range(-8+t%2,13,2)
        for z in space:
            opts=range(-3,4) if -4<=z<=10 else [0]
            if t in (23,24) or (t==0 and z<6) or (t,z)==(7,3):
                opts=[0]
            nex={}
            for v in opts:
                if any(abs(v+row[t].get(z,0))>3 for row in family):
                    continue
                good=[(n+abs(v),seq+(v,)) for y,(n,seq) in tab.items() if legal(z-1,v+y)]
                if good:
                    nex[v]=min(good)
            if not nex:
                raise ValueError(t,z)
            tab=nex
        h[t]={z:v for z,v in zip(space,tab[0][1]) if v}
    drive={0:h[0]}
    for t in range(1,25):
        row=h[t-1]
        dx={z:h[t].get(z,0)+h[t-2].get(z,0)-(1+row.get(z-1,0)+row.get(z+1,0))//3
            for z in range(-12,13)}
        drive[t]={z:v for z,v in dx.items() if v}
    return drive,h

if __name__=='__main__':
    d,h=solve()
    for t in range(1,25):
        print(t,d[t],h[t])
