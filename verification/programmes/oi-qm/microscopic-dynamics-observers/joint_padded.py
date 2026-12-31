"""Off-graph check of one fieldwise completion. 47-bit words, B.safe_step
for active instructions, guarded transpositions, independent lag and current.
"""
from itertools import product
from pathlib import Path
from random import Random
from runpy import run_path

if not __debug__:
    raise SystemExit("Assertions required")
f = run_path(str(Path(__file__).parent / 'B' / 'check.py'))['safe_step']
bits,maybe = (0,1), (0,1,None)
token = [(),('raw',),('source',),('tail',),('syncing',),('off',)]
token.extend(product(('ask','wait'),'LMR'))
token.extend(product(('start','guard'),'LMR',bits,bits))
token.extend(product(('drain',),bits,bits))
token.extend(product(('reader',),bits,bits,bits,maybe,maybe))
token.extend(product(('middle',),bits,bits,bits,bits,maybe,maybe))
packet = [(), ('L',), ('R',), ('yes',)]
packet.extend(product(('gas',),bits,bits))
packet.extend(product(('data',),bits,bits,maybe))
packet.extend(product(('command','sync','seed'),bits))
ta,pa = ({x:i for i,x in enumerate(l)} for l in (token,packet))
assert len(ta) == 256 and len(pa) == 26


def enc(a,b,p,m,q,w):
    return a | b<<8 | p<<16 | m<<21 | q<<26 | w<<29


def dec(i):
    return i&255, (i>>8)&255, (i>>16)&31, (i>>21)&31, (i>>26)&7, i>>29


def valid(a,p,m):
    return a!=0 and p<len(packet) and m<len(packet)


def apply(a,p,m,q):
    x,y,z = f((token[a],packet[p],packet[m]),q)
    return ta[x],pa[y],pa[z]


def C(i):
    a,b,p,m,q,w = dec(i)
    if valid(a,p,m):
        if w==0:
            A,P,M = apply(a,p,m,q)
            return enc(A,b,P,M,q,a|p<<8|m<<13)
        u,v,s = w&255,(w>>8)&31,w>>13
        if valid(u,v,s) and apply(u,v,s,q)==(a,p,m):
            return enc(u,b,v,s,q,0)
    return i


def loc(x,y,z):
    return (x%5*5+y%5)*7+z%7


near = [(loc(x+1,y,z),loc(x-1,y,z),loc(x,y+1,z),loc(x,y-1,z),loc(x,y,z+1),loc(x,y,z-1))
        for x,y,z in product(range(5),range(5),range(7))]
size = len(near)


def T(X,inv):
    Y = [dec(i) for i in X]
    Z = []
    for xp,xm,yp,ym,zp,zm in near:
        q,w = Y[zp if inv else zm][4:]
        Z.append(enc(Y[xp][1],Y[xm][0],Y[yp if inv else ym][2],Y[ym if inv else yp][3],q,w))
    return Z


def P(X):
    return T([C(i) for i in X],False)


def Q(X):
    return [C(i) for i in T(X,True)]


def main():
    assert P([0]*size)==Q([0]*size)==[0]*size
    witness = []
    for n,y in zip(near[0],(1<<8,1,1<<16,1<<16,1<<26,1<<26)):
        X = [0]*size
        X[n] = y
        witness.append(P(X)[0]^Q(X)[0])
    assert all(witness)
    print("six isolated center outputs +x -x +y -y +z -z",*witness)
    rng = Random(8572)
    def letter():
        x = enc(rng.randrange(1,256),rng.randrange(256),rng.randrange(26),rng.randrange(26),
                rng.randrange(8),0)
        return rng.choice((x,C(x),rng.getrandbits(47)))
    def q(x):
        return (x>>26)&7
    tests = 0
    for _ in range(32):
        X = [letter() for _ in near]
        Y = [letter() for _ in near]
        assert Y!=Q(X)
        for t in range(32):
            direct,inverse = P(X),Q(X)
            assert Q(direct)==P(inverse)==X
            assert all(C(C(x))==x for x in X)
            Z = [u^v^w for u,v,w in zip(direct,inverse,Y)]
            for j,(_,_,_,_,zp,zm) in enumerate(near):
                assert (q(Z[j])^q(X[zp]))==(q(X[zm])^q(Y[j]))
                assert (q(Z[j])^q(X[zm]))==(q(X[zp])^q(Y[j]))
                tests += 1
            Y,X = X,Z
    print("off-graph updates checking both three-bit wall directions",tests)


if __name__=='__main__':
    main()
