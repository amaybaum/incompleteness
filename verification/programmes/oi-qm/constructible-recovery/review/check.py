"""Independent focused recheck. Plain digits, drives after stepping, fixed exterior."""
from itertools import product
bits=list(product(range(2),repeat=2))
def station(ev,t,center,plane,x,y,q):
    for c,d in [(center-3,x),(center+3,y)]:
        for j in range(4):
            i=(plane-j)%4
            sign=(-1)**j
            for side in (-1,1):
                ev[t-4,i,j,c+side]=sign
                if q is not None:
                    ev[t,i,j,c+side]=sign*side*(2*q-1)
            ev[t-3,i,j,c]=sign*(1-d)
def shoot(a,b,x,y,fault,command=0,patch=False):
    d={}
    station(d,-48,0,0,0,0,0)
    station(d,-46,-20,2,0,a,0)
    station(d,-46,20,2,b,0,1)
    d[-8,1,3,0]=1
    d[-7,1,2,0]=-1
    station(d,0,0,0,x,y,None)
    if fault: del d[-4,0,0,-4]
    d[0,0,1,-1]=command
    # Cone of the requested digit, with the entire transverse cell represented
    if patch:
        for t,i,j,w,v in [
            (-5,3,1,-3, 1),(-5,1,1,-1,-1),(-5,0,3,0, 1),(-5,1,2,0, 1),
            (-4,3,1,-4, 1),(-4,1,1,-2, 1),(-4,3,1,-2, 1),
            (-4,1,3,0,-1),(-4,2,2,0,-1),(-4,1,2,1,-1)]:
            d[t,i,j,w]=d.get((t,i,j,w),0)+v
    history={}
    old=cur={}
    for t in range(-52,5):
        new={}
        for i,j,w in product(range(4),range(4),range(t-4,5-t)):
            m=1
            for xyz in [((i-1)%4,j,w),((i+1)%4,j,w),(i,(j+1)%4,w),(i,(j-1)%4,w),(i,j,w+1),(i,j,w-1)]:
                m+=cur.get(xyz,3)
            new[i,j,w]=(m//3-old.get((i,j,w),3)+d.get((t,i,j,w),0))%8
        if t in (-3,-1,0,4):history[t]=new
        old,cur=cur,new
    return history
for fault,want in [(False,['4333','4433','4343','4444']),(True,['3333','3333','3343','4444'])]:
    got=[''.join(str(shoot(a,b,x,y,fault)[4][0,0,0]) for x,y in bits) for a,b in bits]
    assert got==want,got
    print('delete (-4,0,0,-4)',fault,got)
got=[''.join(str(shoot(0,1,x,y,False,command)[4][0,0,0]) for x,y in bits) for command in (-1,0,1)]
assert got==['4343','4433','4443']
print('fixed 01 signed control',got)

for x,y in bits:
    reference=shoot(0,1,x,y,False,-1)
    early=shoot(0,1,x,y,False,patch=True)
    for t,slice_ in reference.items():
        diffs={k:(early[t][k]-v)%8 for k,v in slice_.items() if early[t][k]!=v}
        assert diffs=={-3:{(0,2,-1):1,(1,1,-1):1},-1:{(3,1,-3):7},0:{},4:{}}[t],(x,y,t,diffs)
    assert early[4][0,0,0]==4-y
print('01, previous 000, fixed earlier changes verified for four loads')
