"""Direct raw memoized recurrence on actual integer coordinates. No author imports."""
from functools import lru_cache
from itertools import product
from time import process_time
import numpy as np
tic=process_time()
bits=np.array(list(product(range(2),repeat=7)),dtype=np.int16)
h,a,b,i,x,y,j=bits.T
p=np.where(i,b,a)
r=np.where(j,y,x)
s=x+y-r
O=0,0,0
E=0,0,2
axes=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
def value(offset,clamps=None):
    @lru_cache(None)
    def cell(t,u):
        if clamps and (t,u) in clamps:
            return clamps[t,u]
        if t<=-1:
            base=3
        else:
            a,b,c=u
            base=(1+sum(cell(t-1,(a+dx,b+dy,c+dz)) for dx,dy,dz in axes))//3-cell(t-2,u)
        return (base+offset.get((t,u),0))%8
    return cell
def seed(live,delay):
    signals={
      (-2,(0,0,-4)): 2, (-1,(0,0,-1)):h,
      (-1,(1,0,-2)):-1, (-1,(-1,0,-2) if live else (0,1,-2)):-1,
      (-2,(2,0,2)):-x, (-2,(0,2,2)):-y, (-2,(1,1,2)):1,
      (0 if delay else -2,(3,1,2)):4*(1-j), (0 if delay else -2,(1,3,2)):4*j}
    if live:
        signals.update({(0,(-2,0,0)):-a,(0,(0,-2,0)):-b,(2,(-1,0,-1)):1-i,(2,(0,-1,-1)):i})
    else:
        signals.update({(-2,(-2,0,0)):a,(-2,(0,-2,0)):b,(-2,(-1,-2,-1)):-1,(-2,(-2,-1,-1)):-1})
        c,t=(3,0) if delay else (-3,-2)
        signals[t,(-2,0,-2)]=c*(1-i)
        signals[t,(0,-2,-2)]=c*i
    return signals
def count(yes):
    return int(np.broadcast_to(yes,(128,)).sum())
for live,late in product([False,True],repeat=2):
    off=seed(live,late)
    f=value(off)
    assert count(f(4,O)==3+p)==128
    assert count(f(6,E)==3+p*r)==128
    for t in (3,4):
        expected={(1,0,2):(1-r)*(1-j),(0,1,2):(1-r)*j} if t==3 else {
            O:p, (1,0,1):1-j,(1,0,3):1-j,(0,1,1):j,(0,1,3):j,(0,2,2):(1-j)*s,(2,0,2):j*s}
        for xx,yy,dz in product(range(-2,3),repeat=3):
            if abs(xx)+abs(yy)+abs(dz)>t-2:continue
            u=xx,yy,2+dz
            assert count(f(t,u)==3+expected.get(u,0))==128
    print('live,late',live,late,'first slot t=3,4,5', [count(f(t,O)==3+p) for t in (3,4,5)],
        'second t=5,6,7',[count(f(t,E)==3+p*r) for t in (5,6,7)],
        'fresh',[count((f(6,E)==3+r)&(j==q)) for q in (0,1)])
    print('clamp reader hits',[count(value(off,{(0,(0,0,-2)):z})(4,O)==3+p) for z in range(8)])
    for z in range(8):
        g=value(off,{(4,O):z})
        assert count(g(5,(0,0,1))==((z+17)//3-3)%8)==128
        assert count(g(6,E)==((16+r+g(5,(0,0,1)))//3-3)%8)==128
        if z in (3,4): assert count(g(6,E)==3+(z-3)*r)==128
print('all endpoints, entire two-slice cuts and octal link clamps pass')
for brake in (True,False):
    off=seed(True,False)
    if not brake:del off[-2,(0,0,-4)]
    print('brake',brake,'reader fixed raw 3',[count(value(off,{(0,(0,0,-2)):3})(4,O)==3+p)])
    for source in (1,-1):
        moved=dict(off)
        moved[-1,(0,-6,0)]=moved.pop((-1,(source,0,-2)))
        g=value(moved)
        print('support',source,'moved',count(g(4,O)==3+p))
# Test arbitrary contamination strictly behind the required stage cut, several mixed programs.
rng=np.random.default_rng(2166)
tail=7
R=rng.integers(0,2,(tail,128),dtype=np.int16)
words=rng.integers(0,2,(tail,3,128),dtype=np.int16)
u,v,k=words[0]
R[0]=0; R[1]=1; R[2]=0
offset={(-2,(0,0,-4)):2,(-1,(0,0,-1)):h,(-1,(1,0,-2)):-1,(-1,(-1,0,-2)):-1}
for idx,(c,d,jj) in enumerate(words):
    z=2*idx
    offset[z,(-2,0,z)]=-c
    offset[z,(0,-2,z)]=-d
    offset[z+2,(-1,0,z-1)]=1-jj
    offset[z+2,(0,-1,z-1)]=jj
    offset[z+2,(1,0,z-1)]=R[idx]
for noise in ("none","outside","early"):
    changes=dict(offset)
    if noise!="none":
        for idx in range(1,tail):
            z=2*idx
            for t,l in ([(z+2,z-2)] if noise=="outside" else [(z+1,z-1)]):
                for u,v in product(range(-2,3),repeat=2):
                    if u or v:changes[t,(u,v,l)]=rng.integers(0,8,128,dtype=np.int16)
    f=value(changes)
    ans=1
    for idx,(c,d,jj) in enumerate(words):
        ans=np.where(jj,d,c)*(ans|R[idx])
        n=count(f(2*idx+4,(0,0,2*idx))==3+ans)
        print("mixed",idx,noise,n)
        if noise!="early": assert n==128

# Single early perturbation at a site unrestricted on the older slice.
for d in range(1,8):
    source={(-2,(0,0,-4)):2,(-1,(0,0,-1)):h,(-1,(1,0,-2)):-1,(-1,(-1,0,-2)):-1,
        (0,(-2,0,0)):-a,(0,(0,-2,0)):-b,(2,(-1,0,-1)):1-i,(2,(0,-1,-1)):i,
        (2,(-2,0,2)):-x,(2,(0,-2,2)):-y,(4,(-1,0,1)):1-j,(4,(0,-1,1)):j,
        (4,(1,0,1)):1,(3,(2,0,1)):d}
    g=value(source)
    assert count(g(4,O)==3+p)==128
    print('upstream',d,'second hits',count(g(6,E)==3+r),'case zeros',g(6,E)[0])
print('cpu',process_time()-tic)
