"""Raw six-neighbour checks. Pack only the spatial axis into unsigned 16-bit lanes."""
from itertools import product
from collections import Counter
from fractions import Fraction
from stream import D,A,packet,supply,theory

class Grid:
    def __init__(self,n=256,side=4):
        self.n,self.side=n,side
        self.width=16*n
        self.mask=(1<<self.width)-1
        one=self.mask//65535
        self.one,self.seven,self.fine=one,7*one,127*one
        self.neighbors=[(self.at(i+1,j),self.at(i-1,j),self.at(i,j+1),self.at(i,j-1))
                        for i,j in product(range(side),repeat=2)]
    def at(self,i,j):return (i%self.side)*self.side+j%self.side
    def blank(self):return [3*self.one]*self.side**2
    def get(self,b,i,j,w):return (b[self.at(i,j)]>>(16*(w%self.n)))&7
    def add(self,b,i,j,w,d):
        v=self.get(b,i,j,w)
        b[self.at(i,j)]+=(((v+d)%8)-v)<<(16*(w%self.n))
    def stripe(self,b,w,d,c=0):
        for j in range(self.side):self.add(b,c-j,j,w,(-1)**j*d)
    def step(self,a,b):
        c=[]
        m=self.width-16
        for u,v,(i,j,k,l) in zip(a,b,self.neighbors):
            left=((v<<16)&self.mask)+(v>>m)
            right=(v>>16)+((v&65535)<<m)
            x=self.one+left+right+b[i]+b[j]+b[k]+b[l]
            r=((171*x)>>9)&self.fine
            c.append((r+8*self.one-u)&self.seven)
        return c
    def validate(self):
        assert all((171*i>>9)==i//3 for i in range(44))
        a,b=self.blank(),self.blank()
        ps=list(product(range(self.side),range(self.side),range(self.n)))
        for i,j,w in ps:
            self.add(a,i,j,w,i*w+3*j-5)
            self.add(b,i,j,w,j*w-2*i+3*w)
        for _ in range(3):
            c=self.step(a,b)
            for i,j,w in ps:
                nbr=[(i+1,j,w),(i-1,j,w),(i,j+1,w),(i,j-1,w),(i,j,w-1),(i,j,w+1)]
                raw=(1+sum(self.get(b,*p) for p in nbr))//3-self.get(a,i,j,w)
                assert self.get(c,i,j,w)==raw%8
            a,b=b,c
        print('matched scalar updates',3*len(ps))

def short_action(d,k):
    x,y,q=d
    s=1-2*q
    if k==-4:return [(a+i,1) for a in (-3,3) for i in (-1,1)]
    if k==-3:return [(-3,1-x),(3,1-y)]
    if k==0:
        if q==2:return [(-4,1),(4,1)]
        return [(a-i*s,i) for a in (-3,3) for i in (1,-1)]
    return []
def desired(d):return 4-(d[d[2]] if d[2]<2 else d[0]|d[1])

def short_pair(g,seq,mode='full'):
    a,b=g.blank(),g.blank()
    answers=[]
    quiet=True
    for t in range(-4,53):
        j,k=divmod(t+4,48)
        k-=4
        c=g.step(a,b)
        if t in [42,43]:
            quiet&=all(g.get(c,i,l,w)==3 for i,l,w in product(range(4),range(4),range(-7,8)))
        if mode=='later':k0=k if k!=0 else 9
        else:k0=k
        if mode=='later' and k==2:k0=0
        for w,v in short_action(seq[j],k0):
            if k==-4 and w==-4 and mode=='miss_stripe':continue
            g.stripe(c,w,v)
            if k==-4 and w==-4 and (mode=='miss_site' or (mode=='first_loss' and j==0)):g.add(c,0,0,w,-v)
        if k==4:
            answers.append(g.get(c,0,0,0)==desired(seq[j]))
        a,b=b,c
    return answers[0],quiet,answers[1]

def short_tests():
    gate=tuple((x,y,2) for x,y in product(range(2),repeat=2))
    for n,name,e1,e2 in [(256,'full',D,D),(256,'full',D,gate),(256,'full',gate,D),
                         (256,'first_loss',D,D),(256,'miss_site',D,D),(256,'miss_stripe',D,D),
                         (256,'later',D,D),(24,'full',D,D)]:
        g=Grid(n=n)
        rows=[short_pair(g,d,name) for d in product(e1,e2)]
        totals=[sum(col) for col in zip(*rows)]
        if n==256 and name=='full' and e1==D:assert totals==[len(rows)]*3
        print('short',n,name,'choices',len(e1),len(e2),'pairs',len(rows),
              'first, quiet42+43, second',totals)
def load(g,seq,t):
    # Use initial right-moving pulses only.
    b=g.blank()
    for j,d in enumerate(seq):
        for a,bit in zip(A,d):
            z0=a-24*j+t//3
            for w in range(z0-3,z0+4):
                v=packet(bit,w-a,t-72*j)
                if v:g.stripe(b,w,v)
    return b

def later_feedback(g,a,b):
    changes=[]
    for j in range(g.side):
        for c in [-6,-12]:
            s=(-1)**j
            for r in [-1,1]:
                test=s*(g.get(b,-j,j,c)-3)==2
                old=s*(g.get(a,-j,j,c+r)-3)
                if test and (old>0)==(r>0):
                    changes.append((-j,j,c+r,s*2*r))
    return changes

def long_pair(g,seq,mode):
    marks={(w,j):0 for w in A for j in range(g.side)}
    cursor=Counter()
    initial=-39 if mode in ['sense','blind'] else -2
    a,b=load(g,seq,initial),load(g,seq,initial+1)
    responses=[]
    schedule=[]
    fired=[]
    for t in range(initial+2,117):
        c=g.step(a,b)
        if mode in ['sense','blind']:
            for w in A:
                for j in range(g.side):
                    key=w,j
                    active=(-1)**j*(g.get(b,-j,j,w)-3)==-2
                    buf=marks[key]
                    old18,old36=(buf>>17)&1,(buf>>35)&1
                    ready=(old18 and not old36) if w==-9 else not old18
                    if active and (ready or mode=='blind'):
                        schedule.append((w,j,t))
                        # Consume one bit of the supplied choice file at this contact.
                        # Exhaustion means no additional turn.
                        index=cursor[key]
                        cursor[key]+=1
                        if index<len(seq) and seq[index][2]==0:
                            g.add(c,-j,j,w-1,-2*(-1)**j)
                            g.add(c,-j,j,w+1,2*(-1)**j)
                    marks[key]=((buf<<1)+int(active))&((1<<36)-1)
            actual=later_feedback(g,a,b)
            for i,j,w,v in actual:g.add(c,i,j,w,v)
            if actual:fired.append((t,len(actual)))
        else:
            j,k=divmod(t,72)
            tick={'early':7,'late':11,'other_sector':10,'omit':999}.get(mode,9)
            if k==0 or k==tick:
                for w,v in supply(seq[j][2],0 if k==0 else 9):g.stripe(c,w,v)
        if t>=0:
            j,k=divmod(t,72)
            val=g.get(c,0,0,0)
            if k==22:responses.append(val==desired(seq[j]))
            if mode in ('full','sense') and g.n==256:
                x,y,q=seq[j]
                values={4:4-x if q else 3,8:3+2*q,22:desired(seq[j]),
                        40:3 if q else 4-y,44:5-2*q}
                if k in values:assert val==values[k]
                if k in (0,8,9,22,26,44):
                    for w in range(-64,64):
                        assert g.get(c,0,0,w)==3+theory(seq,t,w)
        a,b=b,c
    if mode=='sense':
        assert schedule==[(a,j,t) for t in (0,72) for a in A for j in range(g.side)]
        assert fired==[(72*j+9,16) for j,d in enumerate(seq) if d[2]==0]
    return tuple(responses),a,b

def stream_tests():
    reference={}
    for n,m in [(256,'full'),(256,'sense'),(256,'blind'),(256,'omit'),(256,'early'),(256,'late'),
                (256,'other_sector'),(32,'full')]:
        g=Grid(n)
        r=[]
        for seq in product(D,repeat=2):
            hits,a,b=long_pair(g,seq,m)
            r.append(hits)
            if m=='full' and n==256:reference[seq]=a,b
            if m=='sense':assert reference[seq]==(a,b)
        print('stream',n,m,'hits first,second over 64',[sum(col) for col in zip(*r)])

def weighted():
    wins=Counter()
    for u,v,g,h in product(range(2),repeat=4):
        p={(0,0):14,(0,1):3,(1,0):3}.get((g,h),0)
        x,y=u^g,v^h
        for name,right in [('u',x==u),('v',y==v),('OR',(x|y)==(u^v)),
                           ('joint XOR',(x^y)==(u^v)),('both',x==u and y==v)]:
            wins[name]+=p*right
    print('masked frequencies /80',sorted(wins.items()))
    assert 2*111**2+31**2>160**2
    print('squared contrast margin after loss 1/320',Fraction(2*111**2+31**2-160**2,160**2))

if __name__=='__main__':
    Grid(24).validate()
    short_tests()
    stream_tests()
    weighted()
