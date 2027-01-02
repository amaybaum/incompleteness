# repaired rod: active half E of the opponent's pattern plus the same half shifted by one along z. Own code.
import numpy as np, random
v=open('../V4/rod55.txt').read().split(); a=np.array(list(map(int,v[4:]))).reshape(4,5,5,4)  # t,x,y,z
def solves(P):   # P[t,x,y,z], empty outside
    Q=np.zeros((4,9,9,4),int); Q[:,2:7,2:7]=P
    for t in range(4):
        c=Q[t]; S=sum(np.roll(c,s,ax) for ax in range(3) for s in (1,-1))
        if not np.array_equal(Q[(t+1)%4],((S+1)//3-Q[t-1])%2): return False
    return True
T,X,Y,Z=np.indices(a.shape)
side=lambda P,t,z:P[t,1,2,z]+P[t,3,2,z]+P[t,2,1,z]+P[t,2,3,z]
act=[(z+t)%2 for t in range(4) for z in range(4) if side(a,t,z)==1]
assert len(set(act))==1
# cells beside the axis at (t,z) with x+y=5 (odd offset) have class x+y+z+t; the active class is that one
cl=(5+act[0])%2
E=a*((T+X+Y+Z)%2==cl); O=a-E
print('active half solves alone:',solves(E),' other half ones:',int(O.sum()))
P=E+np.roll(E,1,axis=3)
print('repaired pattern: values 0/1',P.max()<=1,' solves:',solves(P),' ones beside the line always',{int(side(P,t,z)) for t in range(4) for z in range(4)},' middle empty',P[:,2,2].sum()==0, 'ones per slice',[int(P[t].sum()) for t in range(4)])
Lz=400
def field(t):
    F=np.zeros((9,9,Lz),int); F[2:7,2:7]=np.tile(P[t%4],(1,1,Lz//4)); return F
def step(p,c): return c,((sum(np.roll(c,s,ax) for ax in range(3) for s in (1,-1))+1)//3-p)%2
if __name__=='__main__':
    rng=random.Random(5)
    for W in (1,3,6,12):
        last=[];mx=[]
        for trial in range(12):
            p,c=field(0),field(1)
            for z in range(200-W,200+W+1): p[4,4,z]^=rng.randint(0,1); c[4,4,z]^=rng.randint(0,1)
            l=0;m=0
            for t in range(1,170):
                d=c!=field(t); assert d.sum()==d[4,4].sum()
                m=max(m,int(d.sum()))
                if d[4,4,200-W:201+W].any(): l=t
                p,c=step(p,c)
            last.append(l);mx.append(m)
        print('blob half-width',W,': last tick with a changed cell in its own window',max(last),'  most changed cells',max(mx),'  rod cells touched: 0')
    good=max(last)<=60; print('all as expected' if good else 'FAILED')
