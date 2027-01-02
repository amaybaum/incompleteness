"""q=2 rod circuits in empty space. Independent of junction.cpp: works with raw neighbour counts on full boxes, no frozen cells.
One sublattice is simulated: the cells with (x+y+z+t) of fixed parity are the ones formed at tick t."""
import numpy as np
def val(t,n): return 0 if (t+n)%3==2 else 1
def evolve(G,par,T,rec=None):
    """G[lane,x,y,z] in {0,1}; cells of parity par hold slice 0, the others slice -1. Outside the box: 0 (box is padded by 2)."""
    I=np.indices(G.shape[1:]).sum(0)%2; m=[(I==0),(I==1)]
    for t in range(1,T+1):
        S=np.zeros_like(G)
        S[:,1:]+=G[:,:-1];S[:,:-1]+=G[:,1:];S[:,:,1:]+=G[:,:,:-1];S[:,:,:-1]+=G[:,:,1:];S[:,:,:,1:]+=G[:,:,:,:-1];S[:,:,:,:-1]+=G[:,:,:,1:]
        G=G^(((S+1)//3)%2*m[(par+t)%2]).astype(G.dtype)
        if rec: rec(t,G)
    return G
DIR={'-x':(-1,0,0),'+x':(1,0,0),'-y':(0,-1,0),'+y':(0,1,0),'-z':(0,0,-1),'+z':(0,0,1)}
class Gate:
    def __init__(s,line,ports,shape=(3,3,3)):
        w=line.split(); s.patch=np.array([int(c) for c in w[-1].split('=')[1]]).reshape(shape); s.ph=[int(c) for c in w[-2].split('=')[1]]; s.par=int(w[-3].split('=')[1]); s.ports=ports; s.table=w[2]
def lone(g,lens,nin=2,T=None,pad=6):
    """gate with straight arms of given lengths; returns arm phases (or -1 when not clean) for every input word"""
    A,B,C=g.patch.shape; lo=[0,0,0];hi=[A-1,B-1,C-1]
    for (p,d),n in zip(g.ports,lens):
        e=np.array(p)+np.array(DIR[d])*n
        for k in range(3): lo[k]=min(lo[k],e[k]);hi[k]=max(hi[k],e[k])
    o=np.array([pad-l for l in lo]); shape=[h-l+1+2*pad for h,l in zip(hi,lo)]
    par=(g.par+o.sum())%2; G=np.zeros((1<<nin,*shape),np.int8)
    G[:,o[0]:o[0]+A,o[1]:o[1]+B,o[2]:o[2]+C]=g.patch
    tp=[]
    for i,((p,d),n) in enumerate(zip(g.ports,lens)):
        v=np.array(DIR[d]); far=np.array(p)+v*n+o; tt=g.ph[i]+6
        if (far.sum()%2==par)!=(tt%2==0): tt+=3
        tp.append(tt)
        for dd in range(n):
            c=tuple(far-v*dd); cur=sum(c)%2==par; t=tt if cur else tt-1
            for w in range(1<<nin):
                a=i<nin and (w>>i)&1; G[(w,*c)]=1 if dd==0 else val(t,1 if a and dd<=(t+4)//3 else 0)
    if T is None: T=3*max(lens[:nin])+30
    ok=np.ones((1<<nin,len(lens),3),bool); hull=[True]
    idle=[True]
    def rec(t,G):
        if t%16==0: 
            b=G.copy(); b[:,2:-2,2:-2,2:-2]=0; hull[0]&=not b.any()
        for i,((p,d),n) in enumerate(zip(g.ports,lens)):
            v=np.array(DIR[d])
            js=range(4,n-1) if t<=T-6 else range(3,6)
            for j in js:
                c=tuple(np.array(p)+v*(j+1)+o)
                if sum(c)%2==(par+t)%2:
                    if t<=T-6: idle[0]&= G[(0,*c)]==val(t+tp[i],0)
                    else:
                        for m in range(3): ok[:,i,m]&=G[(slice(None),*c)]==val(t+tp[i],m)
    evolve(G,par,T,rec)
    out=[''.join(str(int(np.argmax(ok[w,i]))) if ok[w,i].any() else '?' for w in range(1<<nin)) for i in range(len(lens))]
    return out,bool(idle[0]),hull[0]
P1=[((0,1,1),'-x'),((1,1,0),'-z'),((2,1,1),'+x')]
P2=[((0,1,1),'-x'),((1,0,1),'-y'),((1,1,0),'-z')]
if __name__=="__main__":
    import sys,time
    want=sys.argv[1:] or ['0001','0111','0110','0100']
    for f,P in (('explore/j1.txt',P1),('explore/j2.txt',P2)):
        for line in open(f):
            w=line.split()
            if len(w)==7 and w[2] in want:
                g=Gate(line,P); a,i,h=lone(g,(12,12,12),T=66)
                res=[]
                if a[2]==w[2] and i:
                    for da,db in ((16,16),(16,18),(18,16),(16,20),(20,16),(16,17),(17,16)):
                        r,i2,h2=lone(g,(da,db,14)); res.append(r[2]+('' if i2 and h2 else '!'))
                print(f[-6:-4],w[2],a,i,h,res,line.split()[-3:],flush=True)
