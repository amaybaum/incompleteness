"""Replay a one-shot physical selector on a blank infinite lattice."""
from itertools import product
from functools import lru_cache
from collections import Counter
import sys
if not __debug__: sys.exit('Run without -O')
C,D,M=0x9669,0x6ff6,0x1ff8
W=((0xca53,0x33cc),(0x35ac,0xcc33))
T=((0xfd9f,0xbbe5),(0xdddd,0x6666))
P=((0xfebf,0x16f8),(0xfcf9,0x3666))
bits=range(2)
sides=[(0,0)]+[(1<<j,0) for j in range(16)]+[(0,1<<j) for j in range(16)]
def mirror(m):
    return sum(1<<(j^12) for j in range(16) if (m>>j)&1)
def right(arm):
    return tuple(map(mirror,reversed(arm)))
def setup(kind,a,b,i,j):
    def arm(k,f):
        return ((0,) if kind=='late' else (T if kind=='tag' else W)[k])+(C^f,D,M)
    return arm(a,i)+right(arm(b,j))
def load(s,a,b):
    return P[a]+s[2:-2]+right(P[b])
@lru_cache(None)
def face(m,n):
    u=lambda a:a&(a>>5)&0x777
    v=lambda a:(a>>1)&(a>>4)&0x777
    e=(u(m)&v(n))|(v(m)&u(n))
    e^=e<<1
    return e^(e<<4)
def step(s):
    f=(0,)+tuple(map(face,s,s[1:]))+(0,)
    return tuple(x^y for x,y in zip(f,f[1:]))
def action(s):
    n=len(s)//2
    x,y=s[n-1:n+1]
    return int(any(x&a==a and y&b==b for a,b in [(0x420,0x240),(0x240,0x420)]))

# Second implementation. Enumerate literal occupied sites and unit cubes,
# forming the two parity classes directly in three-dimensional coordinates.
@lru_cache(None)
def cubes(n):
    result=[]
    for x,y,z in product(range(n-1),range(3),range(3)):
        vertices={(x+i,y+j,z+k) for i,j,k in product(bits,repeat=3)}
        odd={q for q in vertices if sum(q)%2}
        result.append(((x,y,z),vertices,odd,vertices-odd))
    return result
def geometric(s):
    cells={(x,y,z) for x,y,z in product(range(len(s)),range(4),range(4))
           if s[x]&(1<<(4*y+z))}
    new=set()
    hit=0
    for q,v,a,b in cubes(len(s)):
        if a<=cells or b<=cells:
            new.symmetric_difference_update(v)
            if q==(len(s)//2-1,1,1): hit=1
    r=[0]*len(s)
    for x,y,z in new:r[x]+=1<<(4*y+z)
    return tuple(r),hit

def run(s,t):
    for _ in range(t):s=step(s)
    return s
def change(s,k,v):
    return s[:k]+(v,)+s[k+1:]
def flip(s,k,j):
    return change(s,k,s[k]^(1<<j))
def replay(kind):
    finals=set()
    counts=Counter()
    marks=set()
    switches=0
    for (a,b),(i,j) in product(product(bits,repeat=2),sides):
        goal=b if i else a if j else a&b
        s=setup(kind,a,b,i,j)
        h=[s]
        for t in range(7):
            r,hit=geometric(s)
            assert step(s)==r and action(s)==hit
            s=load(r,a,b) if t==0 and kind=='late' else r
            h.append(s)
        assert action(h[3])==goal
        assert all(action(z)==1 for z in h[:3])
        n=len(s)//2
        left,rgt=h[1][n-2],mirror(h[1][n+1])
        assert (left==0xc3c3)==(i==0) and (rgt==0xc3c3)==(j==0)
        marks.update([left,rgt])
        if kind=='late':
            base=load(step(setup(kind,a,b,0,0)),a,b)
            if i or j:
                k=n-2 if i else n+1
                assert change(h[1],k,base[k])==base
                swapped=change(base,k,h[1][k])
                assert swapped==h[1]
                before=action(run(base,2))
                after=action(run(swapped,2))
                assert before==a&b and after==goal
                switches+=before!=after
            badge=lambda k,f:(0 if f else (0xcc,0x660)[k],)*2
            assert s==badge(a,i)+(0,0x660*goal,0x660*goal,0)+right(badge(b,j))
        if kind=='tag':
            assert ((s[1]>>5)&1)==int(not i) and ((s[-2]>>9)&1)==int(not j)
        if kind!='W':
            assert all(action(u)==goal for u in h[3:])
            first=next(t for t in range(1,7) if h[t]==h[t+1])
            assert first<=(4 if kind=='late' else 5)
            counts[first]+=1
            finals.add(s)
    assert len(marks)==9
    print(kind,'132 histories, both implementations agree, all actions correct')
    if kind=='late':
        print('marker transplants reversing action:',switches)
        assert switches==32
    if finals:
        print('first fixed tick histogram',sorted(counts.items()),'fixed states',len(finals))
        restore=changes=0
        for s in finals:
            for k,j in product(range(len(s)),range(16)):
                r=step(flip(s,k,j))
                restore+=r==s
                changes+=action(r)!=action(s)
        print('exact one-step returns',restore,'of',len(finals)*len(s)*16,'changed action after step',changes)
        assert (len(finals),restore,changes)==((8,1024,0) if kind=='late' else (16,2504,28))
    if kind=='late':return
    checked=0
    for a,t,k,j in product(bits,range(4),[0,1,2,7,8,9],range(16)):
        s=run(setup(kind,a,a,0,0),t)
        assert action(run(flip(s,k,j),3-t))==a
        checked+=1
    print('single outer site faults at ticks 0..3 with duplicated input',checked)
    if kind=='W':
        for k in (3,4):
            fails=[]
            for j in range(16):
                for a in bits:
                    s=setup(kind,a,a,0,0)
                    failed=action(run(flip(s,k,j),3))!=a
                    assert failed==(action(run(flip(s,9-k,j^12),3))!=a)
                    if failed:fails.append((j,a))
            print('failing (local bit, duplicated payload) on each',('D' if k==3 else 'M'),fails)
            assert len(set(j for j,a in fails))==(4 if k==3 else 8)
if __name__=='__main__':
    assert face(C,D)==0xf99f and face(D,M)==0x3a5c
    for kind in ['W','tag','late']:replay(kind)
