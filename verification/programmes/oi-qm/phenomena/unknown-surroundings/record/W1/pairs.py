# wrong-cell law on stripes; what two far-apart movers do when they meet, and what a mover does to an endless stream beside it
import numpy as np
def step(o,n):
    P=np.pad(n,1); p=P[1:-1,1:-1,2:]+P[1:-1,1:-1,:-2]; a=P[2:,1:-1,1:-1]+P[:-2,1:-1,1:-1]+P[1:-1,2:,1:-1]+P[1:-1,:-2,1:-1]
    return o^((p>a)|(a>=p+3))
def go(marks,T,sh,zc):   # marks: (slice,x,y,z)
    s=[np.zeros(sh+(2*zc+1,),int) for _ in(0,1)]
    for i,x,y,z in marks: s[i][x,y,z+zc]^=1
    o,n=s
    for t in range(2,T+1): o,n=n,step(o,n)
    return o,n
def up(x,y,z): return [(0,x,y,z),(1,x,y,z+1)]
def dn(x,y,z): return [(0,x,y,z),(1,x,y,z-1)]
if __name__=="__main__":
    res={}
    for name,off in(('same column',(0,0)),('side by side',(1,0)),('diagonal',(1,1)),('two apart',(2,0))):
        for d in range(12,16):
            o,n=go(up(1,1,-10)+dn(1+off[0],1+off[1],-10+d+10),60,(5,5),90); o2,n2=go(up(1,1,-10)+dn(1+off[0],1+off[1],-10+d+10),90,(5,5),120)
            print(name,'gap',d+10,'wrong cells (two slices) after 60, 90 ticks',o.sum()+n.sum(),o2.sum()+n2.sum())
