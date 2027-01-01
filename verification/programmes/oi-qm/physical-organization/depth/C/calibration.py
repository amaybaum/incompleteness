"""Independent batch propagation. The leading axis labels launches, never a physical neighbour."""
import numpy as np
from itertools import product
from collections import Counter
O=(0,0,0)
x=(1,0,0)
y=(-1,0,0)
z=(0,1,0)
sensor=(0,2,0)

def field(side,n,q):
    return np.full((n,side,side,side),3%q,dtype=np.int16)

def add(a,point,v,q):
    index=(slice(None),*point)
    a[index]=(a[index]+v)%q

def step(p,c,q):
    total=np.zeros_like(c)
    for axis in range(1,c.ndim):
        for direction in (-1,1):
            total+=np.roll(c,direction,axis)
    if q==8:
        total=(total+1)//3
    return c,(total-p)%q

def load(rows,q):
    # Begin on slices -4 and -3. Rows are aware,e,b,reserve.
    n=len(rows)
    a,e,b,r=rows.T
    p,c=field(16,n,q),field(16,n,q)
    add(p,(0,1,1),-1,q)
    add(p,(7,5,4),-a*b,q)
    add(p,sensor,-(1-a)*b,q)
    add(p,z,r,q)
    add(c,(0,3,0),1,q)
    add(c,(0,2,-1),a,q)
    add(c,(7,5,5),1-a,q)
    add(c,(7,5,3),1,q)
    add(c,z,-e,q)
    u,v=step(p,c,q)
    v,w=step(u,v,q)
    return v,w

def shot(p,c,q,pulse,tx):
    # Acquire by subtracting the bits, then two autonomous ticks before j.
    xx,yy,j=tx.T
    c=c.copy()
    add(c,x,-xx,q)
    add(c,y,-yy,q)
    for _ in range(2):
        p,c=step(p,c,q)
    add(c,x,pulse*(1-j),q)
    add(c,y,pulse*j,q)
    p,c=step(p,c,q)
    digit=c[:,0,0,0]
    goal=np.where(j,yy,xx)
    alphabet=np.array([4,2] if q==8 else [0,1])
    hit=(digit==alphabet[goal])
    invalid=~np.isin(digit,alphabet)
    return p,c,hit,invalid,digit

def groups(v,j,n):
    return np.stack([(v*(j==i)).reshape(n,-1).sum(axis=1) for i in (0,1)],axis=1)

D=np.array(list(product(range(2),repeat=3)))
R=np.array(list(product(range(2),repeat=4)))
for q,pulse in [(8,4),(2,1),(2,0)]:
    p,c=load(R,q)
    record=p[(slice(None),*sensor)]
    mark=c[(slice(None),*z)]
    tx=np.tile(D,(len(R),1))
    p,c,h,i,d=shot(np.repeat(p,8,axis=0),np.repeat(c,8,axis=0),q,pulse,tx)
    one=groups(h,tx[:,2],len(R))
    inv=groups(i,tx[:,2],len(R))
    print('first q pulse',q,pulse,'total hits',one.sum(axis=0),'invalids',inv.sum(axis=0))
    if q==2:
        assert (one==2).all()
        continue
    for _ in range(2):
        p,c=step(p,c,q)
    tx2=np.tile(D,(len(R)*8,1))
    _,_,h2,i2,d2=shot(np.repeat(p,8,axis=0),np.repeat(c,8,axis=0),q,pulse,tx2)
    two=groups(h2,tx2[:,2],len(R))
    inv2=groups(i2,tx2[:,2],len(R))
    print('aware e b reserve, record, marker, first, first invalid, second, second invalid')
    for k,(a,e,b,r) in enumerate(R):
        print(*R[k],record[k],mark[k],one[k],inv[k],two[k],inv2[k])
        assert record[k]==(4-e if a else 3+b)
        assert mark[k]==(4 if a else 3+e+b)
        assert (one[k]==(4 if a else (2,4,3)[e+b])).all()
        assert (two[k]==(16+16*r)).all()
    for a,r in product(range(2),repeat=2):
        pick=(R[:,0]==a)&(R[:,3]==r)
        identified=int((record[pick]==4-R[pick,1]).sum())
        perfect=int((one[pick]==4).all(axis=1).sum())
        both=int(((one[pick]==4).all(axis=1)&(two[pick]==32).all(axis=1)).sum())
        print(a,r,'identified',identified,'all first',perfect,'all both',both,
              'hits',one[pick].sum(axis=0),two[pick].sum(axis=0))
        assert identified==perfect==2+2*a
        assert both==perfect*r

damage=[(coord,slice_,v) for coord in product(range(-3,4),repeat=3)
        if sum(map(abs,coord))<=3 for slice_,v in product(range(2),(-1,1))]
p,c=field(8,len(damage),8),field(8,len(damage),8)
add(c,z,1,8)
active=[]
for row,(coord,slice_,v) in enumerate(damage):
    a=(p,c)[slice_]
    a[(row,*coord)]+=v
    active.append((sum(coord)-slice_)%2==0)
tx=np.tile(D,(len(damage),1))
_,_,h,i,d=shot(np.repeat(p,8,axis=0),np.repeat(c,8,axis=0),8,4,tx)
hits=groups(h,tx[:,2],len(damage))
inv=groups(i,tx[:,2],len(damage))
good=(hits==4).all(axis=1)
print('damage',len(damage),'all-hit',good.sum(),'of which active',sum(good&active),
      'hits',hits.sum(axis=0),'invalid',inv.sum(axis=0))
print('hist',sorted(Counter(map(tuple,hits.tolist())).items()))
assert len(damage)==252 and good.sum()==220 and sum(good&active)==94
assert (hits.sum(axis=0)==962).all()
