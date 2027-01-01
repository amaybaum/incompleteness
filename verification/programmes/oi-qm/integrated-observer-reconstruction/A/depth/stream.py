"""One-way stream of preinstalled bit pairs. No file or third-party imports."""
from itertools import product
from collide import advance
D=tuple(product(range(2),repeat=3))
A=(-3,-9)
period=72

def packet(d,z,t):
    n=3*z-t+(3+2*d)-2
    return (1 if t%2!=d else -1)*{0:1,2:-2,4:2,6:-1}.get(n,0)

def theory(seq,t,w):
    total=0
    for j,(x,y,q) in enumerate(seq):
        u=t-period*j
        for a,d in zip(A,[x,y]):
            if q or u<0:total+=packet(d,w-a,u)
            elif u<9:total+=packet(d,a-w,u)
            else:total+=packet(d,w-a,u-18)
    return total

def supply(q,t):
    if q or t not in [0,9]:return []
    return [(a-t//3+s,2*s) for a in A for s in (-1,1)]

def start(seq,t):
    # Must not use the query bits.
    row={}
    for j,(x,y,q) in enumerate(seq):
        for a,d in zip(A,[x,y]):
            pos=a-24*j
            for w in range(pos-2,pos+3):
                v=packet(d,w-pos,t)
                if v:
                    assert w not in row
                    row[w]=v
    return row

def signed(seq):
    old,cur=start(seq,-2),start(seq,-1)
    for t in range(72*(len(seq)-1)+27):
        b=advance(old,cur)
        j,k=divmod(t,72)
        for w,v in supply(seq[j][2],k):b[w]=b.get(w,0)+v
        b={w:v for w,v in b.items() if v}
        assert all(abs(v)<=2 and (w+t)%2==0 for w,v in b.items())
        if k in [0,1,8,9,10,22,26]:
            for h,d in enumerate(reversed(seq[:j+1])):
                s=1-2*d[2]
                if k==22:
                    assert b.get(24*h,0)==1-d[d[2]]
                    assert b.get(24*h-6*s,0)==1-d[1-d[2]]
                if k==26:
                    assert b.get(24*h-6*s,0)==2
                    assert b.get(24*h+6*s,0)==0
        old,cur=cur,b
    full={w:theory(seq,t,w) for w in range(-24*len(seq),24*len(seq)+1)}
    assert cur=={w:v for w,v in full.items() if v}
def run():
    for n in (1,2,3):
        for seq in product(D,repeat=n):signed(seq)
        print('stream all replies, unasked records, query positions, tail',n,8**n)
if __name__=='__main__':run()
