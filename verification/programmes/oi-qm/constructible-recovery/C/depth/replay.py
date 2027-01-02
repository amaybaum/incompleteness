"""Absolute-digit period-four controls and terminal fibres. Standard Python 3."""
from itertools import product
from collections import Counter, defaultdict
from fractions import Fraction as F

assert __debug__
D = tuple(product(range(2),repeat=2))
FRAMES = tuple(product(range(4),range(2)))


class Lattice:
    def __init__(self,radius):
        width = 2*radius+1
        def k(w,i=0,j=0):
            return ((w+radius)%width)*16+(i%4)*4+(j%4)
        self.k = k
        self.nb = [(k(w-1,i,j),k(w+1,i,j),k(w,i-1,j),k(w,i+1,j),
                    k(w,i,j-1),k(w,i,j+1)) for w,i,j in
                   product(range(-radius,radius+1),range(4),range(4))]
        self.quiet = [3]*len(self.nb)
        self.centres = (k(-3),k(3))

    def schedule(self,word,epoch=0,offset=0,shift=0):
        d,q = word
        u = defaultdict(list)
        def stripe(t,w,h):
            for j in range(4):
                u[epoch+t].append((self.k(w+offset,shift-j,j),h*(-1)**j))
        for a,e in zip((-3,3),D[d]):
            stripe(-4,a-1,1)
            stripe(-4,a+1,1)
            stripe(-3,a,1-e)
            if q is not None:
                s = 1-2*q
                stripe(0,a-s,1)
                stripe(0,a+s,-1)
        return u

    @staticmethod
    def modify(old,u):
        for k,v in u:
            old[k] = (old[k]+v)%8

    def step(self,old,curr,u):
        new = [((curr[a]+curr[b]+curr[c]+curr[d]+curr[e]+curr[f]+1)//3-y)%8
               for y,(a,b,c,d,e,f) in zip(old,self.nb)]
        self.modify(new,u)
        return new

    def run(self,pair,cmd,lo,hi,save=()):
        old,curr = pair
        logs = {}
        for t in range(lo,hi+1):
            old,curr = curr,self.step(old,curr,cmd.get(t,()))
            if t in save:
                logs[t] = curr
        return (old,curr),logs

    def undo(self,pair,cmd,lo,hi):
        curr,new = pair
        for t in range(hi,lo-1,-1):
            curr,new = self.step(new,curr,cmd.get(t,())),curr
        return (curr,new)

    def low(self,d):
        return 2*(d[self.centres[0]]%2)+d[self.centres[1]]%2

    def residual(self,pre):
        return self.low(self.step(*pre,()))


def together(*cmds):
    out = defaultdict(list)
    for cmd in cmds:
        for t,b in cmd.items():
            out[t] += b
    return out


def terminal_fibres():
    # Complete inverse fibres on this finite torus. The terminal arrays are
    # prescribed, with no open-axis transfer of full-array terminal equality.
    g = Lattice(64)
    quiet = (g.quiet,g.quiet)
    other = tuple([(i*(i+v)+i//7+v)%8 for i in range(len(g.nb))] for v in (1,4))
    seen = 0
    for q,r in product(range(2),repeat=2):
        cmd = together(g.schedule((0,q)),g.schedule((0,r),48))
        base,_ = g.run(quiet,cmd,-4,52)
        for final in (base,other):
            # Public steering from 46 to 52 is independent of the current loads.
            loaded2 = g.undo(final,cmd,46,52)
            y2 = 3^g.low(loaded2[1])
            found = set()
            count = Counter()
            for e2 in range(4):
                x2 = y2^e2
                c2 = g.schedule((x2,r),48)
                loaded1 = g.undo(loaded2,together(g.schedule((0,q)),c2),-2,45)
                y1 = 3^g.low(loaded1[1])
                pre2,_ = g.run(loaded1,cmd,-2,44)
                forecast = g.residual(pre2)
                assert forecast==e2
                for e1 in range(4):
                    x1 = y1^e1
                    c1 = g.schedule((x1,q))
                    start = g.undo(loaded1,c1,-4,-3)
                    initial_after_marker,_ = g.run(start,c1,-4,-4)
                    assert g.residual(initial_after_marker)==e1
                    replayed,h = g.run(start,together(c1,c2),-4,52,(-3,45))
                    assert replayed==final
                    assert 3^g.low(h[-3])==y1 and 3^g.low(h[45])==y2
                    found.add((bytes(start[0]),bytes(start[1]),x1,x2))
                    # Side access to the pre-load residual would allow a
                    # changed guess even on the second opportunity alone.
                    assert y2^forecast==x2
                    for mask in (2,3):
                        stop = bool(forecast & mask)
                        e = e1 if stop else e2
                        count[mask,"first"] += (e&mask)==0
                        count[mask,"last"] += (e2&mask)==0
                        count[mask,"original"] += 17*((e&mask)==0)+3*(((e^3)&mask)==0)
                    seen += 1
            assert len(found)==16
            for mask,first,last,label in [(2,12,8,F(27,40)),(3,7,4,F(2,5))]:
                assert count[mask,"first"]==first and count[mask,"last"]==last
                assert F(count[mask,"original"],16*20)==label
    print("terminal replays",seen,"fibre size 16, two terminal states per request word")
    print("loaded pairs, earliest 7/16, last 1/4, earliest original label 2/5")
    print("first bit, earliest 3/4, last 1/2, earliest original label 27/40")


def replay_A():
    g = Lattice(112)
    quiet = (g.quiet,g.quiet)
    k = g.k
    shots = 0
    for first in FRAMES:
        start,_ = g.run(quiet,g.schedule(first),-4,43)
        for second in FRAMES:
            new = g.schedule(second,48)
            # Branch only after the second ordinary digit.
            mid,hs = g.run(start,new,44,52,(52,))
            assert hs[52][k(0)]==4-D[second[0]][second[1]]
            y = {57:[(k(w),-1) for w in (-25,-9,9,25)]}
            pair,h = g.run(mid,y,53,78,(77,78))
            named = {}
            for age,(d,q) in enumerate((second,first)):
                a,b = D[d][q],D[d][1-q]
                s = 1-2*q
                w = 16*age+5
                for v in (-s,s):
                    active = v==s
                    pos = k(v*w,2,2)
                    named[77,pos] = (5,6,2,4)[2*a+b] if active else 3
                    named[78,k(v*(w+1),2,2)] = (1,5,6,7)[2*a+b] if active else 3
                    for j in g.nb[pos][2:]:
                        named[78,j] = 4-2*a+b if active else 3
            assert len(named)==24 and all(h[t][p]==value for (t,p),value in named.items())
            assert g.undo(pair,y,53,78)==mid
            z = {55:[(k(w,1),1) for w in (-6,6)]}
            pair,h = g.run(mid,z,53,81,(73,79,80,81))
            d,q = second
            a,b = D[d][q],D[d][1-q]
            s = 1-2*q
            assert h[73][k(6*s,1)]==4-2*a+b
            assert h[80][k(0)]==1+2*a+b
            assert all(h[80][j]==3 for j in g.nb[k(-s)] if j!=k(0))
            assert h[81][k(-s)]==3-int(a+b==0) and h[79][k(-s)]==3
            assert g.undo(pair,z,53,81)==mid
            shots += 1
    print("A, echo and late on all",shots,"two-frame scripts")
    print("echo bank, 24 specified terminal digits in two adjacent slices")
    print("late, 7 specified terminal digits plus one earlier on a sloped chart")


def replay_B():
    g = Lattice(88)
    quiet = (g.quiet,g.quiet)
    k = g.k
    interface = k(-1,1)
    outcomes = 0
    ordered = tuple(k(w,-j,j) for w,j in product(range(-4,5),range(4)))
    assert len(set(ordered))==36 and interface not in ordered
    for first in FRAMES:
        old = g.schedule(first,-48)
        plain,_ = g.run(quiet,old,-52,-5)
        for spare in range(2):
            supply = g.schedule((2*spare,0),-48,-20,2)
            cmd = together(old,supply,{-19:[(k(0,1,2),-1)]})
            assisted,_ = g.run(quiet,cmd,-52,-5)
            for d in range(4):
                load = g.schedule((d,None))
                a,_ = g.run(assisted,load,-4,0)
                v,_ = g.run(plain,load,-4,0)
                assert all(x[i]==y[i] for x,y in zip(a,v) for i in ordered)
                assert a[1][interface]==3
                for step,bit in zip((0,-1,+1),(*D[d],int(d!=0))):
                    shifted = (a[0],a[1].copy())
                    g.modify(shifted[1],[(interface,step)])
                    f,_ = g.run(shifted,{},1,4)
                    assert f[1][k(0)]==4-bit
                    assert g.undo(f,{},1,4)==shifted
                    outcomes += 1
    print("B, single-site pulse, correct outputs",outcomes,"precommand stripe + blank",73)
    counts = []
    for j,h in enumerate((1,2,0)):
        programs = set()
        for d in range(4):
            cmd = together(g.schedule((d,None)),{-6:[(k(0),1)],-1:[(k(1),h)]})
            alt,_ = g.run(quiet,cmd,-6,4)
            ref,_ = g.run(quiet,g.schedule((d,int(j==1))),-6,4)
            assert alt[1][k(0)]==4-(*D[d],int(d!=0))[j]
            patch = {}
            for t in (5,6):
                aa = g.step(*alt,())
                bb = g.step(*ref,())
                patch[t] = [(i,(b-a)%8) for i,(a,b) in enumerate(zip(aa,bb)) if a!=b]
                g.modify(aa,patch[t])
                alt = (alt[1],aa)
                ref = (ref[1],bb)
            assert ref==alt
            programs.add(tuple((t,i,u) for t in (5,6) for i,u in patch[t]))
            # The corrected ordinary output itself records both loads.
            # Reversing the *ordinary* ticks 5 and 6 needs no patch history.
            canonical = g.undo(alt,{},5,6)
            q = int(j==1)
            assert canonical[1][k(0)]==4-D[d][q]
            assert canonical[1][k(6*(1-2*q))]==4-D[d][1-q]
        counts.append(len(programs))
    assert counts==[4]*3
    print("B, repair P, distinct programs by setting",counts,"restored pair read back")


def material():
    # At most eight changed older digits at the data contacts. Their undriven
    # successors have a fixed low-bit error and opposing-sign sum tag.
    g = Lattice(84)
    quiet = g.quiet,g.quiet
    joints = [g.k(w,-j,j) for w,j in product((-3,3),range(4))]
    neighbours = set(v for a in joints for v in g.nb[a])
    assert len(neighbours)==32
    prepared = without_patch = readouts = 0
    max_cost = [0,0,0,0]
    for first in FRAMES:
        pre,_ = g.run(quiet,g.schedule(first,-48),-52,-5)
        marker = g.schedule((0,None))[-4]
        c = g.step(*pre,marker)
        zbase = g.step(pre[1],c,())
        assert all(pre[1][j]==3 for j in joints)
        for t,e in product(range(8),range(4)):
            # Representative free coordinates, not random sampling.
            w = 32*first[0]+16*first[1]+2*t+e
            vals = [(w+i+i*i+w//3)%8 for i in range(8)]
            vals[0] = 2*(w%4)+e//2
            vals[1] = (t-vals[0])%8
            vals[4] = 2*((w//2)%4)+e%2
            z = zbase.copy()
            for j,v in zip(joints,vals):
                z[j] = v
            old = g.step(z,c,())
            delta = [(j,(a-b+3)%8-3) for j,(a,b) in
                     enumerate(zip(old,pre[1])) if a!=b]
            assert all(j in joints for j,_ in delta)
            missed = g.step(pre[0],old,marker)
            without_patch += missed==c
            fix = [(j,(a-b+3)%8-3) for j,(a,b) in enumerate(zip(c,missed)) if a!=b]
            assert all(j in neighbours and abs(v)<=3 for j,v in fix)
            for j,items in enumerate((delta,fix)):
                max_cost[2*j] = max(max_cost[2*j],len(items))
                max_cost[2*j+1] = max(max_cost[2*j+1],max((abs(v) for _,v in items),default=0))
            adjusted = pre[1].copy()
            g.modify(adjusted,delta)
            assert adjusted==old and g.step(pre[0],adjusted,marker+fix)==c
            assert g.residual((old,c))==e
            prepared += 1
            for d in range(4):
                post = g.step(old,c,g.schedule((d,None))[-3])
                assert 3^g.low(post)==d^e
                assert (post[joints[0]]+post[joints[1]])%8==t
                for i,k in enumerate(joints):
                    # Revealing any one old contact with c exposes a bit.
                    shift = (post[k]-z[k])%8
                    assert int(shift==0)==D[d][i//4]
                if first==(0,0):
                    for q in range(2):
                        # A's late return, from this *changed* preparation.
                        cmd = together(g.schedule((d,q)),
                                       {7:[(g.k(w,1),1) for w in (-6,6)]})
                        last,_ = g.run((c,post),cmd,-2,32)
                        assert g.undo(last,cmd,-2,32)==(c,post)
                        readouts += 1
    print("preparations with ordinary prefix",prepared,"same marker without correction",without_patch)
    print("observed maxima (number, absolute size) at -5 and -4",max_cost)
    print("post-load pairs recovered after late return",readouts)


if __name__=="__main__":
    terminal_fibres()
    replay_A()
    replay_B()
    material()
