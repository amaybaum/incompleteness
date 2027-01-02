"""CX: does "careful links" show the order of two separate acts?  Uses only last round's careful.py (folder as argument); the single question is my own."""
import sys; from fractions import Fraction as F
sys.dont_write_bytecode=True; sys.path.insert(0,sys.argv[1])
import careful as C, worlds as M
h=F(1,2)
link=frozenset({(((2,(1,0,0)),),(0,1,D),1,1):h for D in M.DS if D[2][2]==1}.items())      # 1,2 evenly linked, ZZ = +; 3 sure in X
def askZ1(w):   # body 1 asked Z; a partner linked along the axes gets the arrow z*D_zz
    r={}
    for (ar,lk,n,m),v in w:
        a=dict(ar)
        for s in (1,-1):
            b=dict(a)
            if lk and 0 in lk[:2]: o=lk[0]+lk[1]; b[0]=(0,0,s); b[o]=(0,0,s*lk[2][2][2]); l,p=None,h
            else: b[0]=(0,0,s); l,p=lk,F(1+s*a[0][2],2)
            if p: k=(tuple(sorted(b.items())),l,n,m); r[k]=r.get(k,0)+v*p
    return frozenset(r.items())
zz=lambda w:sum(o[0]*o[1]*v for o,v in M.f_single(w,'ZZZ').items()); z2=lambda w:sum(o[1]*v for o,v in M.f_single(w,'ZZZ').items())
read=C.read
print('ZZ of bodies 1,2: asked Z1, then ZZ23 compared:',zz(read(1,askZ1(link))),'; ZZ23 compared, then Z1 asked:',zz(askZ1(read(1,link))),'; Z2 alone in both orders:',z2(read(1,askZ1(link))),z2(askZ1(read(1,link))))
