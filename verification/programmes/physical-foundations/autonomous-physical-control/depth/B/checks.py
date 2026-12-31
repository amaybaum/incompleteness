"""B depth. Exact finite checks on the SPEC lattice with writable charges."""
from collections import Counter
from itertools import product, permutations

D = (0, 1)
T,M,A,U,B,W,I = range(7)
speed = (0,0,0,1,1,-1,1)
# The 24 permutations. State index is 2*p + r. Table index is 2*q + c.
PERM = tuple(permutations(range(4)))
def kind(row):
    k0,k1 = row[0]//2,row[1]//2
    if k0 != k1:
        assert row[2]//2 != row[3]//2
        return None
    assert row[2]//2 == row[3]//2 == 1-k0
    return k0

def classify():
    counts = Counter()
    for ids in product(range(24), repeat=4):
        K = tuple(kind(PERM[j]) for j in ids)
        category = 2 if any(K[c] is not None and K[c+2] is not None for c in D) else int(any(x is not None for x in K))
        counts[category] += 1
    print("writable counts protected, intermediate, universal", *(counts[j] for j in range(3)))

def table4(num):
    # Immutable charge. Bit 4*q+2*c+r is added to p.
    return tuple(tuple((2*(p^((num>>(2*j+r))&1))+r)
                       for p,r in product(D,repeat=2)) for j in range(4))

def X(i,j): return ("X",i,j)
def C(i,j): return ("C",i,j)
def H(i): return ("H",i)
def S(i,j,k,b,c,g="X"): return ("S",i,j,k,b,c,g)

def ordinary(w,op):
    g,i,*args = op
    if g=="H":
        if w[i] is not None:
            name,a,u=w[i]
            w[i]=(name,u,a)
        return
    j,=args
    if g=="X":
        w[i],w[j]=w[j],w[i]
    else:
        assert g=="C"
        if w[i] is not None and w[j] is not None:
            n,a,u=w[i]
            m,b,v=w[j]
            w[i]=(n,a,u^v)
            w[j]=(m,b^a,v)

def collide(f,w,op,r,force=None):
    if op is None:
        return op,r,None
    if op[0]!="S":
        ordinary(w,op)
        return op,r,None
    _,i,j,k,b,c,g=op
    if r is None or w[i] is None:
        return op,r,None
    n,q,p=w[i]
    z=f[2*q+c][2*p+r]
    w[i]=(n,q,z//2)
    decision=(c^q)==b
    if (decision if force is None else force):
        ordinary(w,(g,j,k))
    return S(i,j,k,b,c^q,g),z%2,decision

class World:
    def __init__(self,f,sites,collinear=False):
        self.f=f
        self.sites=sites
        self.collinear=collinear
        self.stream={}
        self.supply={}
        self.decisions=[]
    def put(self,x,j,value):
        assert (x,j) not in self.stream
        self.stream[x,j]=value
    def program(self,t,seq):
        for j,op in enumerate(seq):
            if op is not None:
                self.put(-t-j,I,op)
    def charge(self,x,t,r):
        assert (x,-t) not in self.supply
        self.supply[x,-t]=r
    def run(self,n,force=None):
        for t in range(n):
            for x in self.sites:
                w=[self.stream.pop((x,j),None) for j in range(6)]
                instruction=self.stream.pop((x,I),None)
                op=self.sites[x]
                if op=="P":
                    what=force.get((x,t)) if force else None
                    instruction,r,decision=collide(self.f,w,instruction,self.supply.get((x,0)),what)
                    if r is not None:
                        self.supply[x,0]=r
                    if decision is not None:
                        self.decisions.append((x,t,decision))
                else:
                    ordinary(w,op)
                for j,value in enumerate(w+[instruction]):
                    if value is not None:
                        self.put(x,j,value)
            self.stream={(x+speed[j],j):v for (x,j),v in self.stream.items()}
            if self.collinear:
                self.supply={(x+1,z):v for (x,z),v in self.supply.items()}
            else:
                self.supply={(x,z+1):v for (x,z),v in self.supply.items()}
        return self.stream

def block_all(z,t,a,c,k,hidden):
    # Common moving stream. All supplies in column 0 and 1 are disjoint.
    u,w,j,y,e,r0,r1,r2,r3,r4=hidden
    z.program(t,[X(T,U),S(A,T,W,1,0),H(T),C(T,M),H(T),S(A,M,W,1,0),
                 S(M,A,T,1^c,c,"C"),C(T,W),C(B,T),H(T),C(T,M),H(T),
                 X(T,W),S(A,M,W,1,0)])
    for x,t0,r in [(1,2,r0),(0,6,r1),(1,6,r2),(1,7,r3),(1,14,r4)]:
        z.charge(x,t+t0,r)
    for i,j0,q,p in [(0,U,a,u),(8,B,k,w),(3,W,0,j),(7,W,0,y),(9,W,0,e)]:
        z.put(i+t if j0==W else -i-t,j0,((t,i),q,p))

def all_ready(f,a,c,k,d,v,h,o,hidden,second=None):
    z=World(f,{0:"P",1:"P"})
    z.put(0,M,("m",0,v))
    z.put(0,A,("a",d,h))
    z.put(1,A,("o",1,o))
    block_all(z,0,a,c,k,hidden)
    if second is not None:
        block_all(z,14,a^1,c,k,second)
    n=15 if second is None else 29
    s=z.run(n)
    for t,q,row in [(0,a,hidden)] + ([(14,a^1,second)] if second is not None else []):
        u=row[0]
        target=s[t+12-n,W]
        answer=s[t+9-n,W]
        assert target==((t,0),q,u)
        assert answer[:2]==((t,9),u)
    assert (0,T) not in s and (1,T) not in s and (1,M) not in s
    assert s[0,M][:2]==("m",0) and s[0,A][:2]==("a",d) and s[1,A][:2]==("o",1)

def deterministic():
    count=0
    for num in range(256):
        f=table4(num)
        for c in D:
            k,l=kind(f[c]),kind(f[c+2])
            if k is None or l is None:
                continue
            for a,u,v,r in product(D,repeat=4):
                row=(u,1,0,1,0,1,r,1,0,1)
                all_ready(f,a,c,k,k^l,v,0,1,row)
                count+=1
    print("immutable table deterministic column runs",count)
    # A specific asymmetric table. Both rows at c=1 are rigid.
    # The output charge is overwritten and may depend on p.
    f=(PERM[15],(1,0,2,3),PERM[5],(3,2,0,1))
    assert kind(f[1])==0 and kind(f[3])==1
    n=0
    for a,v,h,o,*row in product(D,repeat=14):
        all_ready(f,a,1,0,1,v,h,o,row)
        n+=1
    print("writable deterministic column, all inputs in one block",n)
    n=0
    for a,u,v,b,h,o,r,s in product(D,repeat=8):
        row=(u,0,1,1,0,1,r,0,1,1)
        row2=(b,1,0,0,1,0,s,1,0,0)
        all_ready(f,a,1,0,1,v,h,o,row,row2)
        n+=1
    print("writable deterministic double block",n)

def block_some(z,t,c,digit,k,samples,a,u,h,e,fresh):
    for i,(v,w,y,r,s,l) in enumerate(samples):
        j=t+9*i
        z.program(j,[X(M,W),H(M),S(M,A,W,c^digit,c),S(A,M,T,1,0),
                     None,X(M,W),X(A,W),None,S(W,T,M,1,0)])
        z.put(j,W,((j,0),k,v))
        z.put(j+2,W,((j,2),1,w))
        z.put(j+3,W,((j,3),1,y))
        z.charge(0,j+2,r)
        z.charge(0,j+3,s)
        z.charge(-1,j+7,l)
    j=t+9*len(samples)
    z.program(j,[X(M,W),H(M),C(M,T),H(M),X(M,W),C(T,W),None,None,X(T,W)])
    for delay,q,p in [(0,a,u),(3,0,h),(5,digit,e),(6,0,0),(8,digit,fresh)]:
        z.put(j+delay,W,((j,delay),q,p))
    return j

def some(f,c,digit,k,p,a,u,samples,h=0,e=1,second=None):
    z=World(f,{-1:"P",0:"P"})
    z.put(0,T,("store",digit,p))
    z.put(-1,T,("flag",0,1))
    j=block_some(z,0,c,digit,k,samples,a,u,h,e,p^1)
    trials=[(j,a,u,p,samples)]
    n=j+9
    if second is not None:
        v,b=second
        j=block_some(z,n,c,digit,k,b,a^1,v,h^1,e^1,p)
        trials.append((j,a^1,v,p^1,b))
        n=j+9
    out=z.run(n)
    for j,a,u,p,samples in trials:
        flag=any(row[0]==digit for row in samples)
        assert out[j+3-n,W][:2]==((j,3),int(flag))
        assert out[j+5-n,W][:2]==((j,5),u)
        assert out[j+4-n,W]==((j,0),a^(p and not flag),u)
    assert out[0,T][1]==digit and out[-1,T][1]==0
    assert all((i,j) not in out for i in (-1,0) for j in (M,A))
    return (int(flag),int(not (p and not flag)))

def intermediate():
    n=0
    for m in range(256):
        f=table4(m)
        for digit,c in product(D,repeat=2):
            k=kind(f[2*digit+c])
            if k is None or kind(f[2*(digit^1)+c]) is not None:
                continue
            for p,a,u,v in product(D,repeat=4):
                some(f,c,digit,k,p,a,u,[(v,1,0,1,0,1)])
                n+=1
    print("immutable mixed column, each rigid row",n)
    # One rigid profile. v=1,c=1 gives k=1.
    f=((2,0,3,1),(0,3,1,2),(3,0,1,2),(3,2,0,1))
    assert tuple(map(kind,f))==(None,None,None,1)
    n=0
    for p,a,u,h,e,*row in product(D,repeat=11):
        some(f,1,1,1,p,a,u,[row],h,e)
        n+=1
    print("writable one sample varying 11 inputs",n)
    for m in range(1,6):
        summary=Counter()
        for p,a,u,*bits in product(D,repeat=m+3):
            samples=[(v,i%2,1,1,0,0) for i,v in enumerate(bits)]
            summary[some(f,1,1,1,p,a,u,samples)]+=1
        print("N, (flag,exact) counts",m,sorted(summary.items()))
    n=0
    for p,a,u,b,v,w,h,j in product(D,repeat=8):
        samples=[(v,0,1,0,0,0),(w,1,0,1,1,1)]
        later=[(h,1,0,0,1,0),(j,0,1,1,0,1)]
        some(f,1,1,1,p,a,u,samples,second=(b,later))
        n+=1
    print("two successive two-sample blocks",n)

def rolling(f,length,a,u,v,r,w,e,transverse=False,extra=0,force=None):
    upper=length+2
    sites={0:H(U),1:C(U,B),upper:C(U,B),upper+1:H(U)}
    sites.update({i:"P" for i in range(2,upper)})
    z=World(f,sites,not transverse)
    z.put(0,U,("T",a,u))
    z.put(0,B,("m",0,v))
    z.put(0,I,S(B,A,M,1,0,"C"))
    z.put(2,A,("a",int(not transverse),e))
    z.put(2,M,("r",0,w))
    if transverse:
        assert length==2
        z.charge(2,2,r)
        z.charge(3,3,extra)
    else:
        z.charge(0,0,r)
    s=z.run(upper+2,force)
    if not transverse:
        assert s[upper+2,U]==("T",a,u) and s[upper+2,B]==("m",0,v)
        assert s[2,M]==("r",u,w) and s[2,A]==("a",1,e^(w*u))
        assert z.supply=={(upper+2,0):r}
        assert s[upper+2,I]==S(B,A,M,1,0,"C")
    return s,z.decisions

def serial():
    n=0
    for m in range(256):
        for a,u,v,r in product(D,repeat=4):
            rolling(table4(m),4,a,u,v,r,1,0)
            n+=1
    print("all immutable responses, four coflow visits",n)
    n=0
    for i,j,u,v,r in product(range(24),range(24),D,D,D):
        f=(PERM[i],PERM[j],PERM[i],PERM[j])
        rolling(f,24,1,u,v,r,1,0)
        n+=1
    print("all two-control permutation choices per input digit, 24 visits",n)

def replay():
    n=0
    for a,v,r,z,w,e,start in product(D,repeat=7):
        f=table4(170)
        s,observed=rolling(f,2,a,start,v,r,w,e,True,z)
        t,other=rolling(f,2,a,start^1,v,r,w,e,True,z)
        forced={(i,time):x for i,time,x in observed}
        m,_=rolling(f,2,a,start^1,v,r,w,e,True,z,forced)
        assert observed==[(2,2,bool(start)),(3,3,False)] and observed!=other
        assert s[6,U]==("T",a^r^z,start)
        assert t[6,U]==m[6,U]==("T",a^r^z,start^1)
        assert all(s[k]==m[k] for k in s if k!=(6,U))
        assert s[2,A][2]^t[2,A][2]==w
        assert s[6,I]==S(B,A,M,1,0,"C")
        n+=1
    print("forced replay, both directions all hidden inputs",n)

def perp(sub):
    return tuple(v for v in range(4) if all((v&d).bit_count()%2==0 for d in sub))

def fibres():
    # All public bit functions on two q, arbitrary subspaces for each label.
    subs=[(0,),(0,1),(0,2),(0,3),(0,1,2,3)]
    partial=Counter()
    for mask,d0,d1 in product(range(16),subs,subs):
        f=lambda q:(mask>>q)&1
        passed=0
        for a,sub in enumerate((d0,d1)):
            Hs=perp(sub)
            qs=[q for q in range(4) if f(q)==a]
            violations=[(q,h) for q in qs for h in Hs if f(q^h)!=a]
            if violations:
                # Every witness is a separating direction for which every
                # kick on the selected branch pairs to zero.
                assert all(h and all((h&d).bit_count()%2==0 for d in sub) for q,h in violations)
                continue
            passed+=1
            rows={(q,d,t) for q in qs for d in sub for t in range(4)}
            while rows:
                q=min(rows)[0]
                blk={(q^h,d,t) for h in Hs for d in sub for t in range(4)}
                assert len(blk)==16 and blk<=rows
                assert all(((h&l).bit_count()+(k&d).bit_count())%2==0
                           for h,d,k,l in product(Hs,sub,Hs,sub))
                rows-=blk
        partial[passed]+=1
    print("400 nonlinear tables by number of stable labels incl. empty",sorted(partial.items()))

def scan(f,c,digit,k,a,u,samples,flip,reset=True):
    trials=[4+24*j for j in range(len(samples))]
    tiles={-1:C(W,B)}
    for x in trials:
        tiles[x]="P"
        if reset:
            tiles[x+12]="P"
    z=World(f,tiles)
    z.put(0,U,("T",a,u))
    z.program(-3,[H(M),S(A,M,W,0,0),S(M,A,W,c^digit,c),S(A,T,U,1,0),
                  H(T),C(T,M),H(T),C(M,W),X(M,W),C(M,A),
                  C(T,A),C(M,T),C(T,A),C(M,T),C(A,W),X(T,W)])
    for j,x in enumerate(trials):
        z.put(x,M,((j,"candidate"),k,samples[j]))
        z.charge(x,x-1,flip)
        z.charge(x,x,1^flip)
        for d,q in [(-1,1),(4,digit),(5,1),(11,0)]:
            z.put(2*x+d,W,((j,d),q,flip^(d%2)))
        for d in (4,11):
            z.put(-2*x-d-2,B,((j,d,"receiver"),0,flip))
        if reset:
            y=x+12
            z.put(y,A,((j,"dummy"),0,flip))
            z.put(2*y-2,W,((j,"dummy meter"),1^digit,flip))
            z.charge(y,y-2,flip)
            z.charge(y,y-1,flip^1)
    n=2*trials[-1]+15
    out=z.run(n)
    chosen=next((i for i,v in enumerate(samples) if v==digit),None)
    if not reset:
        return out.get((n,U))==("T",a,u)
    for i,x in enumerate(trials):
        for d in (4,11):
            q=out[2*x+d-n,W][1]
            r=out[n-2*x-d-2,B][1]
            assert q==r
            if d==11:
                assert q==(i==chosen)
            elif i==chosen:
                assert q==u
        if i==chosen:
            assert out[2*x+12-n,W]==("T",a,u)
        else:
            assert (2*x+12-n,W) not in out
    if chosen is None:
        assert out[n,U]==("T",a,u)
    else:
        assert (n,U) not in out
    return chosen

def scanner():
    n=0
    summary=Counter()
    for digit,c,k in product(D,repeat=3):
        rows=[(2,0,1,3)]*4
        rows[2*digit+c]=(1,0,2,3) if not k else (3,2,0,1)
        f=tuple(rows)
        for a,u,b,x,y,z in product(D,repeat=6):
            t=scan(f,c,digit,k,a,u,[x,y,z],b)
            summary[t]+=1
            n+=1
    print("three stations, one rigid row, first delivery 1,2,3 or none",n,
          *(summary[t] for t in (0,1,2,None)))
    # With q=0 required and first trial a miss, leaving out the
    # intermediate tile reverses the next request and loses the specimen.
    f=((0,1,2,3),(2,0,1,3),(2,0,1,3),(2,0,1,3))
    assert scan(f,0,0,0,1,1,[1,0],1,False)
    print("no intermediate reset after a miss at digit 1, missed the 0 case")

if __name__=="__main__":
    if not __debug__:
        raise ValueError("Assertions required")
    classify()
    deterministic()
    intermediate()
    serial()
    replay()
    fibres()
    scanner()
