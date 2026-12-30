# contacts between the halves: is every table still possible (chances >= 0 and multiples of 1/N)?
from layer import *
rng=random.Random(7)
def tst(nm,n,parts,N):
    w=Layer(n,start(n,parts),N); k=w.k0; h=(k,0); m=0
    try:
        for m in range(20000):
            o=rng.choice([('t',rng.randrange(n)),('f',rng.randrange(n)),('c',*rng.sample(range(n),2)),('c',*rng.sample(range(n),2))]); h=w.act(h,o)
        print(nm,'20000 acts on any cells, all tables possible; labels met',len(w.L))
    except AssertionError as e: print(nm,'IMPOSSIBLE table after',m,'acts, least entry',min(e.args[0][1]))
tst('one S=4 link + 2 blank',4,[link(4,0,2,'s4'),blank(4,1),blank(4,3)],16)
tst('two S=4 links',4,[link(4,0,2,'s4'),link(4,1,3,'s4')],16)
tst('S=4 link + quantum pair',4,[link(4,0,2,'s4'),link(4,1,3,'q')],16)
tst('two quantum pairs',4,[link(4,0,2,'q'),link(4,1,3,'q')],16)
tst('one S=4 link, yy=+1, + 2 blank',4,[link(4,0,2,'s4y'),blank(4,1),blank(4,3)],16)
tst('S=4 link yy=+1 + quantum pair',4,[link(4,0,2,'s4y'),link(4,1,3,'q')],16)
tst('two S=4 links yy=+1',4,[link(4,0,2,'s4y'),link(4,1,3,'s4y')],16)
w=Layer(4,start(4,[link(4,0,2,'s4y'),blank(4,1),blank(4,3)]),16)
E=[sum(p*(-1)**(s[0]^s[2]) for s,p in run(w,[('t',0)]*a+[('t',2)]*b).items()) for a in(0,1) for b in(0,1)]; print('yy=+1: agreement',E)
for mode,L in(('plain',60),('left',12),('free',7)): print(mode,signals(w,4,[(0,1),(2,3)],mode,150,L,W0=w.W0))
