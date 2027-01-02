"""Finite-support q=2 update. No truncation of the cubic lattice."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
from decimal import Decimal as D, getcontext
if not __debug__:
    raise RuntimeError("Enable assertions")
bits = (0,1)
W = list(product(bits,repeat=3))
def evolve(old,new):
    counts = Counter()
    for x,y,z in new:
        counts.update(((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)))
    return new, old ^ {p for p,c in counts.items() if (c+1)//3%2}

def history(pair,n):
    out = {-1:pair[0],0:pair[1]}
    for i in range(1,n+1):
        pair=evolve(*pair)
        out[i]=pair[1]
    return out

def split(z,x,r):
    old={(0,2,0),(-1,1,0)}
    new={(0,2,0),(-1,0,0)}
    if z: new.add((0,0,0))
    if x: old.add((1,3,0))
    new.add((0,6*r+3*(1-r),0))
    return old,new

def line(vals):
    return {(i,0,0) for i,v in vals.items() if v}
# The two remote lanes keep r and a blank register, respectively.
def match(z,x,r,u,v,w):
    return line({-1:u,5:x,15:v,21:w}), line({-2:1,0:z,4:1,6:1-r,14:r,16:1,22:0,20:0})
def detector(z,x,r,s,long):
    # First directly at the specimen-detector boundary
    old=line({-1:1,1:1,3:1,5:x,7:1,9:long})
    new=line({-2:long,0:z,2:s,6:1-r,8:1,10:long,14:r})
    # One autonomous loading step from a programmed source
    seed=line({-2:long,0:1-z,2:1-s,4:x,6:(1-r)^x,8:1-long,10:long,14:r})
    assert evolve(seed,old)==(old,new)
    return old,new
def bit(H,t,k):
    return int((k,0,0) in H[t])

def micro():
    for z,x,r in W:
        H=history(split(z,x,r),5)
        assert ((0,1,0) in H[4],(0,1,0) in H[5])==(1-x,z)
        for u,v,w in W:
            start=match(z,x,r,u,v,w)
            H=history(start,4)
            assert (H[1],H[2])==match(z,x^(1-r),r,u^z,v^r,w)
            assert (H[3],H[4])==start
        for s,long in product(bits,repeat=2):
            H=history(detector(z,x,r,s,long),14)
            target=z^(s*x)
            assert bit(H,12 if long else 6,2)==target
            if s:
                assert (bit(H,2,2),bit(H,2,4))==(z,x)
                assert bit(H,3,3)==1-(z&x)
                if not long:
                    assert bit(H,7,1)==1-target
                    assert bit(H,8,0)==target
            if long:
                assert bit(H,1,-1)==1-z
                assert bit(H,3,-1)==z
                assert bit(H,10,8)==x
                assert bit(H,11,9)==1-x
                assert bit(H,13,9)==x
    print("8 split-site words, 64 aligned register pairs, 32 loaded detector histories")
    # Fault. Remove just the older unit at 3.
    bad=0
    for z,x,r in W:
        old,new=detector(z,x,r,1,0)
        H=history((old-{(3,0,0)},new),6)
        bad+=bit(H,6,2)!=(z^x)
    print("Missing marker. Wrong L answers among eight:",bad)
    assert bad>0

def score():
    expectations={}
    for z,x,r in W:
        for s in bits:
            H=history(detector(z,x,r,s,0),6)
            expectations[z,x,r,s]=2*bit(H,6,2)-1
    def E(zx,s):
        vals=[expectations[z,x,r,s] for z,x,r in W if zx is None or zx==(z,x)]
        return Q(sum(vals),len(vals))
    a,b=(1,0),(0,1)
    for c,expected in (((0,0),5),(None,4)):
        val=E(a,1)+E(a,0)+E(b,1)-E(b,0)-E(c,1)
        assert val==expected
    # Every deterministic bit encoder and pair of binary responses.
    top=0
    for a,b,c in W:
        for j,k,m,n in product((-1,1),repeat=4):
            f,g=(j,k),(m,n)
            top=max(top,abs(f[a]+g[a]+f[b]-g[b]-f[c]))
    assert top==3
    print("Signed I3 values 5,4. Bit maximum",top)
    getcontext().prec=45
    a=(1-1/D(2).sqrt())/2
    print("I3 cutoffs",4*a/5,(3-2*D(2).sqrt())/10)
    print("Five-probability gaps",a/(1+a),a/(2+2*a),a/(1+3*a))
    lo,hi=D('0.65'),D('0.70')
    for _ in range(140):
        v=(lo+hi)/2
        if 3+8*v**3-12*v**2>0:lo=v
        else:hi=v
    u=(1-v*v).sqrt()
    b=1/(4*v*v-1)
    d=1-2*v*v
    c=(1-d*d).sqrt()
    w=2*v*d/(1+2*v*d)
    lift=[w+(1-w)*(u*c-v*d),(1-w)*(u*c+v*d),w+(1-w)*v]
    assert max(abs(x-3/(3+b)) for x in lift)<D('1e-39')
    print("Six-probability gap",b/(2*(3+b)))

def joint():
    def tv(p,q):return sum(abs(a-b) for a,b in zip(p,q))/2
    # Index 0 is word 00. Nonuniform input i forbids 0,i.
    for i in range(4):
        law=[Q(1,4) if i==0 else Q(int(k not in (0,i)),2) for k in range(4)]
        measured=[Q(0)]*4
        for z,x,r in W:
            k=2*z+x
            H=history(detector(z,x,r,1,0),2)
            measured[2*bit(H,2,2)+bit(H,2,4)]+=law[k]/2
        assert law==measured
        mix=[Q(0)]*4
        for k in (1,2,3):
            mix[0 if i in (0,k) else k]+=Q(1,16)
        for pair in combinations((1,2,3),2):
            ok=[j for j in pair if j!=i]
            for j in ok: mix[j]+=Q(13,48)/len(ok)
        assert sum(mix)==1 and tv(law,mix)==Q(1,16)
    print("Four shared-coin bit rows at TV 1/16")

if __name__=="__main__":
    micro()
    score()
    joint()
