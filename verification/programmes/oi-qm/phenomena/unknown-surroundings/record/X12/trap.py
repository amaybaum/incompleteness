"""One wrong cell in the ring of a 3x4 stripes rod inside diagonal layers (or in stripes everywhere): does it stay, and does a signal in the inner column pass it?
Own numpy program, raw rule."""
import numpy as np, itertools
N=12; HZ=120
x,y,z=np.indices((N,N,2*HZ),sparse=True); X,Y,Zz=x-5,y-5,z-HZ
rod=(abs(X)<=1)&(Y>=-1)&(Y<=2)&np.ones((1,1,2*HZ),bool)
def bg(kind,s):
    a=(s//2+X+Y)%2*np.ones((1,1,2*HZ),int); return a if kind==0 else np.where(rod,a,(s//2+(X+Y+Zz)//2)%2)
def run(kind,m0,m1,T):
    A=[bg(kind,0),bg(kind,1)]
    for s,l in((0,m0),(1,m1)):
        for (i,j,k) in l: A[s][i+5,j+5,k+HZ]^=1
    P,C=[a.astype(np.uint8) for a in A]; out=[]
    for t in range(2,T):
        S=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); P,C=C,P^((S>=2)&(S<=4)); out.append(C^bg(kind,t).astype(np.uint8))
    return out
if __name__=='__main__':
    ring=[(i,j) for i in(-1,0,1) for j in(-1,0,1,2) if not(i==0 and j in(0,1))]
    for kind in(1,0):
        print('kind',kind)
        print(' background alone exact:',max(o.sum() for o in run(kind,[],[],60))==0)
        for c in ring:
            res=[]
            for s,k in itertools.product((0,1),range(4)):
                m=[(c[0],c[1],k)]; o=run(kind,m if s==0 else [],m if s else [],80)
                w=np.argwhere(o[-1]); r=max(abs(w[:,2]-HZ).max(),0) if len(w) else -1; r1=np.argwhere(o[-2]); r=max(r,abs(r1[:,2]-HZ).max() if len(r1) else -1)
                # signal upwards in column (0,0), starts at height -20-p (both parities)
                ps=[]
                for p in(0,1):
                    h=-20-p; q=run(kind,([] if s else m)+[(0,0,h)],([] if not s else m)+[(0,0,h+1)],80)
                    d=q[70]; e=run(kind,[(0,0,h)],[(0,0,h+1)],80)[70]; f=o[70]          # expected: e xor f
                    ps.append('same' if (d==(e^f)).all() else 'pass' if (d[5,5,HZ+30:]==e[5,5,HZ+30:]).all() and e[5,5,HZ+30:].any() else 'LOST')
                res.append((r,)+tuple(ps))
            print(' ring column',c,'reach after 80 ticks / signal of parity 0,1:',res)
