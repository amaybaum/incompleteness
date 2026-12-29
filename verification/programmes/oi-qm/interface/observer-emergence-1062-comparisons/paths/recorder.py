"""The clean reset, encoded moving recorder, speed witness and the two-copy collision."""
from wave import *

empty=(0,)*7
cube=(0,0,0x660,0x660,0,0,0)
targets=(empty,cube)
codes=('0110','0001')
def prepare(s):
    # Nearest to the initial blank first. Individual W blocks still face right.
    return cat(map(int,s[::-1]))

def run(s,t):
    for _ in range(t):
        s=opened(s)
    return s

def catalog(t):
    k=(2*t+3)//4
    found={}
    for n in range(1,t//2+1):
        width=4*n-t
        if width<=0:continue
        for a in product(bits,repeat=n):
            results=set()
            for b in product(bits,repeat=k-n):
                s=cat((a+b)[::-1])
                v=run(s,t)
                expected=opposite(s) if t%2 else s
                if v[:-width]!=expected[:4*(k-n)] or v[-width]!=0:break
                results.add(v[-width:])
            else:
                if len(results)==1:
                    found[''.join(map(str,a))]=next(iter(results))
    return found

def record():
    # A positive-length output slot with a blank leftmost slice, exact
    # untouched prefix and 4*n <= 2*t. Test arbitrary next-word context.
    for t in range(1,9):assert not catalog(t)
    c=catalog(9)
    assert len(c)==8 and all(v in targets for v in c.values())
    for s,v in sorted(c.items()):
        print(s,'writes',targets.index(v))
        assert closed(v)==v and c[''.join(str(1-int(j)) for j in s)]==v
    assert tuple(c[a] for a in codes)==targets
    for v in targets:
        for i,j in product(range(7),range(16)):
            assert closed(flip(v,i,j))==v
    # Whole histories: all 256 sequences, no reset between packets.
    # The next word is a guard for the edge of the finite causal calculation.
    for payload in product(bits,repeat=8):
        s=W[0]+prepare(''.join(codes[b] for b in payload))
        out=()
        for b in payload:
            s=run(s,9)
            out=targets[b]+out
            assert s[-len(out):]==out
    print('8-packet traces: 256. Post-write single-site checks: 224.')
    # A physical discrepancy during writing, measured in moving labels.
    for a in codes:
        r=W[0]+prepare(a)
        v=r
        bad=[]
        for t in range(1,10):
            v=opened(v)
            z=opposite(r) if t%2 else r
            bad.append(sum(w!=u for w,u in zip(v,z)))
        print(a,'disturbed slices at ticks 1 through 9:',*bad)
        assert max(bad)>0

def collision():
    # First record 0. Flip one physical site of one copy, then leave it alone.
    # x measured from the first blank x=0, within-slice j=4*y+z.
    for b,t,x,j in ((0,3,-19,3),(1,0,-26,1)):
        for guard in bits:
            s=W[guard]+prepare(codes[0]+codes[b])
            v=run(s,t)
            assert bool(v[x]>>j&1)==(b==0)
            v=flip(v,x,j)
            v=run(v,9-t)
            assert v[-7:]==empty
            v=run(v,9)
            assert v[-14:]==targets[1-b]+empty
            assert run(s,18)[-14:]==targets[b]+empty
        print('Input 0',b,'fault at',t,(x,j//4,j%4),'writes 0',1-b)
    print('Two record histories collide. Majority of three works if one lane is faulty.')

if __name__=='__main__':
    record()
    collision()
    print('PASS')
