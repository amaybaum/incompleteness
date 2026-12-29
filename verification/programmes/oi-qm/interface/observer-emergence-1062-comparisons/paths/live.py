"""Moving observation of the two open lanes. No update uses these readings."""
from recorder import codes,prepare,targets
from wave import *
def sample(t):
    n,s=divmod(t,9)
    i=4*n+(s+1)//2
    x=t-4*(i+1)
    aperture=-7*n-6-min(s,7)
    assert 0<=x-aperture<=2
    return i,x

def monitor(v,t):
    i,x=sample(t)
    # v represents sites ending at -1 in the lab frame.
    observed=v[x:x+4 if x+4 else None]
    assert len(observed)==4
    if observed not in W:return None
    return W.index(observed)^(t%2)

def expected(seq):
    return tuple(map(int,''.join(codes[b] for b in seq)))+(0,)

def lane(truth,t,v):
    # Check until the first erasure, then retire this lane.
    # On a healthy lane this same loop continues for all inputs.
    while t<18:
        m=monitor(v,t)
        if m is None:return t
        i,_=sample(t)
        assert m==truth[i],(truth,t,i,m)
        v=opened(v)
        t+=1
    return 18

def census():
    count=erasures=0
    for seq in product(bits,repeat=2):
        truth=expected(seq)
        v=cat(truth[::-1])
        assert lane(truth,0,v)==18
        for t in range(18):
            # All points in the exact input cone, and additional points to
            # the right within the original footprint. Further left cannot
            # reach any of the monitored positions by the deadline.
            for i,j in product(range(len(v)),range(16)):
                count+=1
                erasures+=int(lane(truth,t,flip(v,i,j))<18)
            v=opened(v)
        assert v[-14:]==targets[seq[1]]+targets[seq[0]]
    print('Two-packet single-lane fault histories',count,'rejected by tick 17',erasures)
    assert count==31680

def geometry():
    print('Within-frame starts',[sample(t)[1] for t in range(9)])
    for t in range(36):
        n,s=divmod(t,9)
        i,x=sample(t)
        assert x+3+s < -7*n
        assert sample(t+1)[0]-i in (0,1)
        assert (s!=1) or all(int(codes[b][1])==1-b for b in bits)
    # An unchanged guard index needs only the first two output slices.
    # They are forced by the previously inspected four.
    for b in bits:
        assert tick(W[b])==W[1-b][:2]
        for j in range(64):
            assert flip(W[b],j//16,j%16) not in W
    # Two disjoint 4x4 lanes separated by y=4. Check every crossing
    # tetrahedron needs at least two occupied sites on that plane.
    for y in (3,4):
        for parity in bits:
            tetra=[(a,y+b,c) for a,b,c in product(bits,repeat=3)
                   if (a+b+c)%2==parity]
            assert sum(b==4 for a,b,c in tetra)==2
    print('PASS geometry and guard transitions')
if __name__=='__main__':
    geometry()
    census()
    print('PASS')
