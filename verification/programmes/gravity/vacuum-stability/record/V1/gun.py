"""closed forms for the gun and the glider, compared with an independent dictionary simulator of the integer rule"""
from collections import defaultdict
NN=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def R(m): return (m+1)//3
def step(a,b,rnd=R):
    s=defaultdict(int)
    for (x,y,z),v in b.items():
        for i,j,k in NN: s[x+i,y+j,z+k]+=v
    o={}
    for r in set(s)|set(a):
        v=rnd(s.get(r,0))-a.get(r,0)
        if v: o[r]=v
    return o
KB={0:-1,1:-1,2:0,3:0,4:0,5:0,6:0,7:0,8:1,9:1}
TM={0:{1:-1,3:1},1:{2:-1},2:{0:-2},3:{1:-1},4:{2:-1,0:1},5:{3:-1,1:1},6:{2:1},7:{3:2},8:{1:1},9:{2:1,0:-1}}
def glider(t,shift=0):
    """single glider: +(1,1,1)/5 cells per tick"""
    m,s=divmod(t,10); k=KB[s]; o={}
    for a in(0,1):
        for b in(0,1):
            for c in(0,1):
                v=TM[s].get(a+b+c,0)
                if v: o[k+a+2*(m+shift),k+b+2*(m+shift),k+c+2*(m+shift)]=v
    return o
RING=[(x,y,z) for x in(1,-1) for y in(1,-1) for z in(1,-1) if not x==y==z]
if __name__=='__main__':
    a,b=glider(-3),glider(-2)
    for t in range(-1,60):
        a,b=b,step(a,b); assert b==glider(t),t
    print('glider ok')
    a,b={}, {r:-1 for r in RING}; H=[a,b]
    for t in range(2,240): H.append(step(H[-2],H[-1]))
    C={}
    for s in range(10):
        C[s]=H[s]
    for t in range(240):
        m,s=divmod(t,10); f=dict(C[s])
        for i in range(1,m+1):
            for (x,y,z),v in glider(s).items():
                for sg in(1,-1):
                    r=(sg*(x+2*i),sg*(y+2*i),sg*(z+2*i)); assert r not in f; f[r]=v
        assert f==H[t],t
    print('gun ok', [len(H[10*m+1]) for m in range(6)],[len(H[10*m]) for m in range(6)])
    for s in range(10): print(s, sorted((25*x+5*y+z,v) for (x,y,z),v in C[s].items()), max([max(map(abs,r)) for r in C[s]]or[0]))
