# REUSE own program, written from IN/reuse/REPORT.md and IN/selector/REPORT.md only (their programs not opened)
import random
from functools import lru_cache
bit=lambda y,z:1<<(4*y+z)
SQ=[(bit(y,z)|bit(y+1,z+1),bit(y,z+1)|bit(y+1,z)) for y in range(3) for z in range(3)]
@lru_cache(None)
def F(U,V):
    r=0
    for a,b in SQ:
        if (U&a==a and V&b==b) or (U&b==b and V&a==a): r^=a|b
    return r
def mir(m): return sum(((m>>(4*y))&15)<<(4*(3-y)) for y in range(4))
def step(s): # list of slices, blank outside
    c=[0]+[F(s[i],s[i+1]) for i in range(len(s)-1)]+[0]
    return [c[i]^c[i+1] for i in range(len(s))]
def cube(l,r): # output cube corner (0,1,1): slices x=0,1
    a,b=SQ[4]; return int((l&a==a and r&b==b) or (l&b==b and r&a==a))
H=lambda t:[int(w,16) for w in t.split()]
hx=lambda s:' '.join('%04X'%v for v in s)
# independent second implementation: set of occupied sites in space, cubes enumerated
def step3(S):
    from collections import Counter
    cand={(x-i,y-j,z-k) for x,y,z in S for i in(0,1) for j in(0,1) for k in(0,1)}; n=Counter()
    for c in cand:
        v=[(c[0]+i,c[1]+j,c[2]+k,(i+j+k)&1) for i in(0,1) for j in(0,1) for k in(0,1)]
        if any(all(q[:3] in S for q in v if q[3]==p) for p in(0,1)):
            for q in v:n[q[:3]]+=1
    return {q for q,k in n.items() if k&1}
def tos(s): return {(x,y,z) for x,m in enumerate(s) for y in range(4) for z in range(4) if m>>(4*y+z)&1}
CORE=H('6FF6 1FF8 8FF1 6FF6'); READY=H('CC33 35AC 33CC CC33 CA53 33CC')
M={0:H('4A52 C421 8640 6DF6 4E61'),1:H('4812 '*5)}
def drive(core,L,R=None): # core slices, one exterior mask each side (left convention), one step; blank beyond
    s=step([0,L]+core+[mir(L if R is None else R),0]); return s[2:-2]
def msg(core,l,r=None,seqout=False):
    r=l if r is None else r; o=[]
    for a,b in zip(M[l],M[r]): core=drive(core,a,b); n=len(core)//2; o.append(cube(core[n-1],core[n]))
    return (core,o)
if __name__=='__main__':
    print('F checks',hex(F(0x9669,0x6FF6)),hex(F(0x6FF6,0x1FF8)))
    rnd=random.Random(1); ok=0
    for _ in range(300):
        s=[0]+[rnd.getrandbits(16)|rnd.getrandbits(16) for _ in range(6)]+[0]; ok+=tos(step(s))==step3(tos(s))
    print('slice step = space step on',ok,'of 300 random')
    def short(c,L=0xB66B,R=None):
        s=[L]+c+[mir(L) if R is None else R]
        for m in(0x2184,0x4812): s=drive(s,m)
        return s
    s=short(CORE); print('short startup ready:',s==READY,hx(s))
    for a in(0,1):
        for b in(0,1):
            c,o1=msg(s,a);c2,o2=msg(c,b);print('order',a,b,o1,o2,'return',c==READY,c2==READY)
    c=READY;bad=0
    for _ in range(20000):
        b=rnd.getrandbits(1);c,o=msg(c,b);bad+=c!=READY or o[3]!=b
    print('20000 random bits, faults',bad)
    # also in the full space implementation
    S=[0,0]+READY+[0,0];bad=0
    for b in(0,1,1,0,0,1):
        for m in M[b]:
            S[1],S[-2]=m,mir(m); T=step3(tos(S)); S=[sum(1<<(4*y+z) for x,y,z in T if x==i) for i in range(10)]
        bad+=S[2:8]!=READY
        print('  residue in the written slice after bit',b,hx([S[0],S[1]]))
    print('space version faults',bad)
    print('after 4 steps of 0:',hx((lambda c:[c:=drive(c,m) for m in M[0]][3])(READY)))
    for a,b in((0,1),(1,0)):
        c,o=msg(READY,a,b);print('conflict',a,b,'step-4 output',o[3],hx(c),'central blank',c[2]==0 or c[3]==0)
    # relays held at ready
    c=READY;o=[]
    for m in M[0]:
        c=drive(c,m);c[0],c[5]=READY[0],READY[5];o.append(cube(c[2],c[3]))
    print('relays held fixed, message 0:',o)
    good=0
    for side in(0,1):
        for k in range(16):
            L,R=0xB66B,mir(0xB66B)
            if side:R^=1<<k
            else:L^=1<<k
            s=short(CORE,L,R);g=1
            for b in(0,1):
                c,o=msg(s,b);g&=(o[3]==b and c==s)
            g2=s==READY;good+=g
    print('short startup flips passing',good,'of 32')
    # common startup
    def common(e1=0,e2=0):
        s=step([0,0xD00B^e1]+CORE+[mir(0xD00B)^e2,0]); s[0]=s[-1]=0; s[1],s[-2]=0x0420,mir(0x0420); return step(s)[2:-2]
    E=[0]+[1<<k for k in range(16)]; st={tuple(common(a,b)) for a in E for b in E}
    print('common startup 17x17 ->',len(st),[hx(t) for t in st]); C=list(st)[0]; C=list(C)
    c=C
    for m in(0x125A,0x2184,0xB6FB): c=drive(c,m)
    x=step([0,0x4812,0xAC35]+c+[mir(0xAC35),mir(0x4812),0]); print('long startup ready',x[2:-2]==READY)
    c=C
    for m in H('5A48 0420 0521 025A 1200 5250'): c=drive(c,m)
    P0=c; print('packet base',hx(c),c==H('5353 0CF3 3FC0 3535'))
    PK={0:H('69D2 B677 F669 6BF7'),1:H('0160 4396 A7EF 6FB5')}
    def packet(core,l,r):
        s=[0]*2+PK[l]+core+[mir(m) for m in PK[r]][::-1]+[0]*2;o=[]
        for _ in range(4): s=step(s);o.append(cube(s[7],s[8]))
        return s,o
    for a in(0,1):
        for b in(0,1):
            s,o=packet(P0,a,b);print('packet',a,b,o,'return',s[6:10]==P0,'central blank',0 in s[7:9],'residue',hx(s[:6]))
    c=C
    for m in H('125A 0124 0001'): c=drive(c,m)
    B=c; print('one-site base',hx(B))
    def one(c,l,r):
        o=[]
        for i,m in enumerate(H('0A02 6FF6 E5A7 9669 A4B1')):
            c=drive(c,m|(0x40 if l and i==0 else 0),m|(0x40 if r and i==0 else 0));o.append(cube(c[1],c[2]))
        return c,o
    for a in(0,1):
        for b in(0,1):
            c,o=one(B,a,b);print('one-site',a,b,o,'return',c==B,'central blank',0 in c[1:3],hx(c))
    # original one-use selector: 4 pairs x 33 checks, word W and tagged word
    for name,A in(('W',{0:H('CA53 33CC'),1:H('35AC CC33')}),('tagged',{0:H('FD9F BBE5'),1:H('DDDD 6666')})):
        n=[0,0];fail=0
        for l in(0,1):
            for r in(0,1):
                for e in range(33):
                    a=[0]*2+A[l]+[0x9669]+CORE+[mir(0x9669)]+[mir(m) for m in A[r]][::-1]+[0]*2
                    if 1<=e<=16:a[4]^=1<<(e-1)
                    if e>16:a[9]^=1<<(e-17)
                    for _ in range(3):a=step(a)
                    o=cube(a[6],a[7]);dl,dr=1<=e<=16,e>16;n[o]+=1
                    fail+=o!=int((dl or l) and (dr or r)) 
                    fail+=(o==0 and a[6]!=0 and a[7]!=0)
                    fail+=(o==1 and ((not dl and a[5]!=0) or (not dr and a[8]!=0)))
        print('selector',name,'actions 0/1',n,'faults against text',fail)
