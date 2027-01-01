"""Exact finite controls for the trit witness, binary tests and archive. Standard Python 3."""
from itertools import product
from collections import defaultdict
from math import comb
from fractions import Fraction as F

pairs=tuple(product((0,1),repeat=2))
even=((0,0),(1,1))
odd=((0,1),(1,0))

def trit(f):
    return 5-sum(f)

def tv(p,q):
    return sum(abs(p.get(i,0)-q.get(i,0)) for i in set(p)|set(q))/2

def law(items):
    d=defaultdict(F)
    for a,p in items:
        d[a]+=p
    assert sum(d.values())==1 and min(d.values())>=0
    return d

def target(word,common):
    w=(17,0,0,3) if common else (14,3,3,0)
    u,v=word
    return law(((u^a,v^b),F(h,20)) for (a,b),h in zip(pairs,w))

def simulator(word,common):
    """A shared missing symbol, a shared sign and ONE sent binary message.
    The last fair split represents private decoding randomness."""
    weights=(23,14,23) if common else (20,20,20)
    d0=trit(word)
    for missing,p in zip((5,4,3),weights):
        for mask in (0,1):
            if d0!=missing:
                symbols={d0:F(1)}
            elif d0==4:
                symbols={5-2*(word[0]^mask):F(1)}
            else:
                symbols={4:F(14,23),8-d0:F(9,23)} if common else {4:F(1)}
            for d,r in symbols.items():
                assert d!=missing and d in (3,4,5)
                if missing==4:
                    u=int(d==3)^mask
                    guesses={(u,1-u):F(1)}
                elif d==4:
                    guesses={a:F(1,2) for a in odd}
                else:
                    guesses={((5-d)//2,)*2:F(1)}
                for z,s in guesses.items():
                    yield (d,z),F(p,120)*r*s

def binary(A,d,z):
    # One terminal question. We need not realize joint access to d and z.
    if len(A)==3:
        return not binary(set(pairs)-A,d,z)
    if len(A)==1 and next(iter(A)) in even:
        return d==trit(next(iter(A)))
    if A==set(even):
        return d!=4
    if A==set(odd):
        return d==4
    return z in A

def trit_tests(common):
    hist=[]
    risk=F(0)
    binary_risk=F(0)
    for word in pairs:
        t=target(word,common)
        s=law(simulator(word,common))
        fixed=law((trit(f),p) for f,p in t.items())
        approx=law((d,p) for (d,z),p in s.items())
        risk=max(risk,tv(fixed,approx))
        if word!=(1,0):
            hist.append(fixed[trit(word)])
        if common:
            for flags in product((0,1),repeat=4):
                A={f for f,b in zip(pairs,flags) if b}
                a=sum(t[f] for f in A)
                b=sum(p for (d,z),p in s.items() if binary(A,d,z))
                binary_risk=max(binary_risk,abs(a-b))
    assert risk==(sum(hist)-2)/3
    print('common mask',common,'three hits',' '.join(map(str,hist)),'worst trit TV',risk)
    if common:
        assert binary_risk==risk==F(7,30)
        print('same encoder for 16 binary tests and four labels, worst binary TV',binary_risk)

def archive(n):
    # Likely-mask event compared with uniform masks, using one denominator.
    numerators=[17**(n-j)*3**j for j in range(n+1)]
    pos=[j for j,a in enumerate(numerators) if a>10**n]
    diff=F(sum(comb(n,j)*(numerators[j]-10**n) for j in pos),20**n)
    if n<=8:
        true=law((m,F(numerators[sum(m)],20**n)) for m in product((0,1),repeat=n))
        flat=law((m,F(1,2**n)) for m in true)
        assert diff==tv(true,flat)
    return max(pos),diff

if __name__=='__main__':
    trit_tests(False)
    trit_tests(True)
    print('n, maximum likely flips, TV rounded down to nine decimal places')
    for n in (*range(1,9),16,32,64,100):
        threshold,d=archive(n)
        print(n,threshold,'0.'+str((10**9*d.numerator)//d.denominator).zfill(9))

def binary_additive(x,y,query,period):
    """Same supplied drives and locations reduced modulo two. Quiet digit one."""
    from station import drive
    prev,cur={},{}
    for t in range(-4,5):
        sites=defaultdict(int,prev)
        for (i,j,w),h in cur.items():
            for a,b,c in ((i+1,j,w),(i-1,j,w),(i,j+1,w),(i,j-1,w),(i,j,w+1),(i,j,w-1)):
                sites[a%period,b%period,c]^=h
        prev=cur
        # Reducing a modulo-eight drive modulo two is an ordinary binary addition.
        drive(sites,period,t,x,y,query)
        cur={k:1 for k,h in sites.items() if h%2}
    return 1^cur.get((0,0,0),0)

def joint_control():
    for common in (False,True):
        risk=F(0)
        for x,y in pairs:
            true=target((x,y),common)
            approx={}
            for a,b in pairs:
                if common:
                    # Send only parity, then sample a matching pair uniformly.
                    approx[a,b]=F(1,2) if a^b==x^y else F(0)
                else:
                    # Square of unit Bloch vectors, effects half the corresponding states.
                    approx[a,b]=F(2-int(a!=x)-int(b!=y),4)
            assert sum(approx.values())==1
            risk=max(risk,tv(true,approx))
        assert risk==(F(7,20) if common else F(1,5))
        print('common mask',common,'joint TV',risk)
    for period in (4,12):
        classes=defaultdict(list)
        for query in ('left','right','one','uniform','literal','joint','whole'):
            z=tuple(binary_additive(x,y,query,period) for x,y in pairs)
            assert z==((0,1,1,0) if query in ('joint','whole') else (1,0,0,1))
            classes[z].append(query)
        print('period',period,'binary control',dict(classes))

if __name__=='__main__':
    joint_control()
