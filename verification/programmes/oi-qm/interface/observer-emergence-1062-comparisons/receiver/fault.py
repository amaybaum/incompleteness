"""Check a permanent cut caused by one receiver fault, with arbitrary right drive."""
from itertools import product
import sys
if not __debug__:sys.exit("Keep assertions enabled.")
bits=(0,1)
A=(0xca53,0x35ac)
B=(0x33cc,0xcc33)
C=0x9669
D=0x6ff6
W=[(A[b],B[b],C,D) for b in bits]
faces=[(33<<i,18<<i) for i in (0,1,2,4,5,6,8,9,10)]
def F(p,q):
    return sum(1<<i for i,(a,b) in enumerate(faces)
               if (p&a==a and q&b==b) or (p&b==b and q&a==a))
def emit(m):
    v=0
    for i,(a,b) in enumerate(faces):
        if m>>i&1:v^=a|b
    return v
def advance(s):
    # No data from the right are needed to update the strictly interior slices.
    f=[F(x,y) for x,y in zip(s,s[1:])]
    return tuple(emit(x^y) for x,y in zip(f,f[1:]))
for i,j in product(bits,repeat=2):
    assert advance(W[i]+W[j])==(W[1-i]+W[1-j])[:6]
print("All four adjacent word pairs advance and invert.")
entries=[v for v in range(65536) if F(C,v)==341]
print("Receiver core patterns passing the C interface:",len(entries))
# Exterior sites are irrelevant, since C has no diagonal on an exterior face.
edge=tuple(i for i in range(16) if (i//4 in (0,3)) != (i%4 in (0,3)))
print("Required receiver sites (y,z):",[divmod(i,4) for i in edge])
for i in edge:
    f={F(C,v^(1<<i)) for v in entries}
    assert all(v>>i&1 for v in entries)
    assert len(f)==1
    lost=341^f.pop()
    assert lost in (1,4,64,256)
    b=1 if lost in (1,256) else 0
    q=B[b]^emit(lost)
    face=F(q,65535)
    assert face in (1,4,64,256) and emit(face)==q
    assert F(A[b],q)==0
    for c,d in product(bits,repeat=2):
        # At phase 2, the rightmost x=-1 is q, and x=-2 is A[b].
        s=W[d]+W[c]+(A[b],q)
        # The only way to avoid a permanent blank at x=-1 is to keep q.
        s=advance(s)+(q,)
        assert s[-2]==D
        # Thereafter no assumption on the receiver. If x=-1 ever becomes
        # empty we have already won. Otherwise it is exactly q every tick.
        for elapsed in range(3,8):
            s=advance(s)+(q,)
            if 0 in s:break
        assert elapsed<=6 and 0 in s
        assert s[-3]==0
        if i==1:
            print(f"b,c,d={b},{c},{d} first blank after {elapsed} updates from fault,",
                  "at", [j-len(s) for j,x in enumerate(s) if x==0])
    print(f"Fault {divmod(i,4)} on bit {b} loses face {lost}, leaves {q:04X}.")
print("PASS")
