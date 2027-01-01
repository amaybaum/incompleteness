"""Sparse exact simulation of all digits of the two-slice cylinder and its inverse.
Requires Python 3, assertions enabled, no external data. Uses an even axial ring
beyond the finite one-block and two-block cones, four sites in each transverse axis.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product

assert __debug__
BITS = (0,1)
ALL = tuple(product(BITS,repeat=6))
XY = tuple(product(BITS,repeat=2))

def stripe(out,t,w,z):
    for j in range(4):
        u = (-j % 4,j,w)
        assert u not in out[t]
        out[t][u] = z*(-1)**j

def station(out,center,deadline,u,v,request):
    # deadline is the choice tick. Read the output four ticks later.
    s = 1-2*request
    for offset,bit in [(-3,u),(3,v)]:
        w = center+offset
        stripe(out,deadline-4,w-1,1)
        stripe(out,deadline-4,w+1,1)
        stripe(out,deadline-3,w,1-bit)
        stripe(out,deadline,w-s,1)
        stripe(out,deadline,w+s,-1)

def setup(blocks,distance,delay):
    controls = defaultdict(dict)
    for i,(word,x,y) in enumerate(blocks):
        p,m,a0,a1,k,j = word
        t = 96*i
        station(controls,0,t,p,m,0)
        station(controls,0,t+48,a0,a1,x)
        station(controls,distance,t+49+delay,k,j,y)
    return controls

class Model:
    def __init__(self,q,n):
        self.q = q
        self.base = 3 if q==8 else 1
        self.d = 73 if n==1 else 257
        self.period = 320 if n==1 else 1024

    @lru_cache(None)
    def neighbors(self,u):
        i,j,w = u
        mid = self.period//2
        wp = w+1 if w+1<mid else -mid
        wm = w-1 if w-1>=-mid else mid-1
        return (((i+1)%4,j,w),((i-1)%4,j,w),(i,(j+1)%4,w),(i,(j-1)%4,w),
                (i,j,wp),(i,j,wm))

    def step(self,older,now,drive):
        # The uniform background is fixed. Outside this sparse union the
        # previous digit and all six neighbors are background, drive zero.
        base = self.base
        sums = defaultdict(int)
        for u,v in now.items():
            for z in self.neighbors(u):
                sums[z] += v-base
        nxt = {}
        for u in (older.keys() | sums.keys() | drive.keys()):
            g = 6*base+sums.get(u,0)
            if self.q==8:
                g = (g+1)//3
            value = (g-older.get(u,base)+drive.get(u,0)) % self.q
            if value != base:
                nxt[u] = value
        return nxt

    def bit(self,sl,w):
        d = sl.get((0,0,w),self.base)
        if self.q==2:
            return d
        assert d in (3,4)
        return 4-d

    def quiet(self,pair):
        return all(abs(w)>7 for sl in pair for _,_,w in sl)

    def experiment(self,blocks,delay=0,skip=False):
        assert delay in (0,4)
        end = 53+delay+96*(len(blocks)-1)
        controls = setup(blocks,self.d,delay)
        assert all((i+j+w+t)%2==0 for t,d in controls.items() for i,j,w in d)
        older,now = {},{}  # ticks -6,-5
        reads = []
        idle = 0
        for t in range(-4,end+1):
            older,now = now,self.step(older,now,controls[t])
            assert all(abs(w)<self.period//2-1 and (i+j+w+t)%2==0 for i,j,w in now)
            if t<0:
                continue
            i,j = divmod(t,96)
            if j==4:
                reads.append(self.bit(now,0))
            if j==43:
                idle += self.quiet((older,now))
            if j==53:
                saved = older,now
            if j==53+delay:
                # Four steps backwards reach the pair at 52,53 without any
                # drive, even with the request at 53 after the click at 52.
                left,next_left = older,now
                for _ in range(delay):
                    left,next_left = self.step(next_left,left,{}),left
                assert (left,next_left)==saved
                word,x,y = blocks[i]
                sa,sb = 1-2*x,1-2*y
                actual = (self.bit(left,16),self.bit(left,22),
                          self.bit(left,6*sa*x),self.bit(left,6*sa*(1-x)),
                          self.bit(now,self.d+6*sb*y),self.bit(now,self.d+6*sb*(1-y)))
                if self.q==8:
                    assert actual == word
                    assert reads[-1] == actual[0]
                    # Every earlier pair is still present at this common cut.
                    for h,(old,xh,yh) in enumerate(blocks[:i]):
                        age = 32*(i-h)
                        assert (self.bit(left,age+16),self.bit(left,age+22)) == old[:2]
                        for loc,r,slots,sl in [(0,xh,old[2:4],left),
                                               (self.d,yh,old[4:],now)]:
                            w = loc+(1-2*r)*age
                            assert self.bit(sl,w) == slots[r]
                            assert self.bit(sl,w+6*(1-2*r)) == slots[1-r]
        assert len(reads)==len(blocks)
        if self.q==8:
            assert idle==len(blocks)
        if skip:
            # Omit only the later A choice in the reverse schedule.
            u,v = older,now
            for t in range(end,-5,-1):
                u,v = self.step(v,u,{} if t==48 else controls[t]),u
            assert u or v
        for t in range(end,-5,-1):
            older,now = self.step(now,older,controls[t]),older
        assert not older and not now
        return actual,reads[-1],idle

def win(x,y,r,a,b):
    return int((a^b)==0 if not y else (r^a^b)==1-x)

def main():
    for q,delay in product((8,2),(0,4)):
        m = Model(q,1)
        archive = {}
        summary = Counter()
        for word in ALL:
            fixed_total = 0
            addressed_total = 0
            for x,y in XY:
                actual,early,idle = m.experiment([(word,x,y)],delay,skip=True)
                summary['runs']+=1
                summary['idle']+=idle
                summary['all_labels']+=actual==word
                summary['early']+=early==word[0]
                summary['replay']+=early==actual[0]
                a,b = actual[2+x],actual[4+y]
                if q==2:
                    p,r,u,v,k,j = word
                    assert actual[0]==actual[1]==1^p^r
                    assert a==1^p^r^u^v and b==1^k^j
                fixed_total+=win(x,y,actual[0],a,b)
                addressed_total+=win(x,y,actual[x],a,b)
                archive[word,x,y] = actual
            assert fixed_total<=3
            summary['address_four']+=addressed_total==4
        for word in ALL:
            for x,y in XY:
                t = archive[word,x,y]
                assert t[:2]==archive[word,1-x,1-y][:2]
                assert t[2+x]==archive[word,x,1-y][2+x]
                assert t[4+y]==archive[word,1-x,y][4+y]
        print('alphabet',q,'B choice',49+delay,'launches',summary['runs'],'early',summary['early'],
              'idle',summary['idle'],'replay',summary['replay'],
              'all six',summary['all_labels'],'words with four wins using late address',
              summary['address_four'],'full inverse and omitted-drive controls passed')
    m = Model(8,2)
    for i,word in enumerate(ALL):
        x,y = XY[i%4]
        u,v = XY[(i//4)%4]
        m.experiment([(word,x,y),(ALL[63-i],u,v)],delay=4)
    print('one sector throughout, B at 73 or 257')
    print('64 post-click two-block schedules, both archives, all labels and full inverse passed')

if __name__=='__main__':
    main()
