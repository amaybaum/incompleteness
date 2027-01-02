"""Scalar formula on uncompressed signed integer arrays. Absolute raw digits."""
from itertools import product
import numpy as np
D=list(product(range(2),repeat=2))
Q=list(product(range(2),repeat=3))
L=128
O=(0,0,0)
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def move(x,y):
    return tuple(a+b for a,b in zip(x,y))
def run(modes,spares,previous,upto=43,pulse=True,detail=False,skip=()):
    rows=list(product(modes,spares,previous,D))
    n=len(rows)
    q=np.array([r[0] for r in rows])
    p=np.array([r[1] for r in rows])
    orig=np.array([r[-1] for r in rows])
    a=b=np.full((n,4,4,L),3,dtype=np.int16)
    changes={}
    def add(t,i,j,w,d):
        changes.setdefault(t,[]).append((i,j,w,d))
    def frame(t,z,P,x,y,which):
        def stripe(t,w,h):
            for j in range(4):
                add(t,P-j,j,w,h*(-1)**j)
        for h,bit in ((z-3,x),(z+3,y)):
            stripe(t-4,h-1,1)
            stripe(t-4,h+1,1)
            stripe(t-3,h,1-bit)
            if which is not None:
                stripe(t,h-1,1-2*which)
                stripe(t,h+1,2*which-1)
    if previous[0] is not None:
        prev=np.array([r[2] for r in rows])
        frame(-48,0,0,*prev.T)
    if pulse:
        if 'L' not in skip: frame(-46,-20,2,p[:,0],q[:,0],0)
        if 'R' not in skip: frame(-46,20,2,q[:,1],p[:,1],1)
        if 'J' not in skip: add(-8,1,3,0,1)
        if 'I' not in skip: add(-7,1,2,0,-1)
        frame(0,0,0,*orig.T,None)
    else:
        frame(0,0,0,*orig.T,q[:,0])
    trace,fields={},{}
    for t in range(-54,upto+1):
        total=sum(np.roll(b,j,k) for k in range(1,4) for j in (-1,1))
        v=(((total+1)//3)-a)%8
        for i,j,w,d in changes.get(t,()):
            v[:,i,j,w]=(v[:,i,j,w]+d)%8
        a,b=b,v
        assert (b[:,:,:,L//2-1:L//2+2]==3).all()
        if t>=-5:
            trace[t]=b[:,0,0,0].copy().reshape(len(modes),-1,4)
            if detail:fields[t]=b.copy()
    return trace,fields

def string(vals):
    return ''.join(map(str,vals))

def index(tr):
    for i,ab in enumerate(D):
        joint=[]; par=[]; visible=[]
        for t in range(4,44):
            table=tr[t][i]
            if not np.all(table==table[0]): continue
            y=table[0]
            if len(set(y))==4:joint.append((t,string(y)))
            if sum(((y==4)==[0,1,1,0])) in [0,1,3,4]:par.append((t,string(y)))
            if len(set(y))>1:visible.append((t,string(y)))
        print(ab,'joint',joint,'4 parity',par,'all',visible)

if __name__=='__main__':
    # Search screen 4..43, four program choices, all spares, no prefix.
    tr,_=run(D,D,[None])
    index(tr)
    tr,_=run(D,D,Q,16)
    for t,expected in [(4,'4433'),(6,'3232'),(10,'4232'),(12,'6453'),(16,'6442')]:
        assert all(string(x)==expected for x in tr[t][1])
        mirror=''.join(expected[j] for j in (0,2,1,3))
        assert all(string(x)==mirror for x in tr[t][2])
    print('128 histories per fixed setting',4*8*4)
    # Four prior standing preconditions, without setting-dependent control.
    for skip in ['L','R','I','J','LR','IJ','LRIJ']:
        v,_=run([(0,1)],[(0,0)],[None],16,skip=skip)
        print('omit',skip,[string(v[t][0,0]) for t in (4,6,10,12,16)])
    v,_=run([(0,1)],[(0,0)],[None],43,pulse=False)
    assert all(z[0,0,0]==z[0,0,1] and z[0,0,2]==z[0,0,3] for z in v.values())
    print('original U', [string(v[t][0,0]) for t in (4,6,10,12,16)])
    # Probe the 12 -> 13 effect with actual other neighbouring inputs.
    t=12
    v,h=run([(0,1)],D,[None],16,detail=True)
    n=(0,1,0)
    out=h[t+1][(slice(None),)+n]
    old=h[t-1][(slice(None),)+n]
    val=h[t][(slice(None),)+O]
    plus=sum(h[t][(slice(None),)+move(n,d)] for d in N)
    cut=(((plus-val+4)//3)-old)%8
    print('transverse true/ablated',string(out),string(cut))
    assert string(out[:4])=='3243' and string(cut[:4])=='2243'
    for t in range(-5,17):
        z=h[t].copy()
        for i in range(4):
            z[:,i,(2-i)%4,:]=3
        assert all(3*min(w,L-w)<=24+t for w in np.where(z!=3)[3])
    print('scores at original labels with one independent common flip')
    for t,positive in ((4,True),(6,False),(10,True),(16,True)):
        score=0
        for x,y in D:
            target=x if t==4 else y if t==6 else x^y
            for g,mass in [(0,17),(1,3)]:
                event=v[t][0,0,2*(x^g)+(y^g)]==(4 if t==16 else 3)
                score+=mass*int((event==positive)==target)
        print(t,score,'/ 80')
        assert score=={4:68,6:68,10:60,16:80}[t]
