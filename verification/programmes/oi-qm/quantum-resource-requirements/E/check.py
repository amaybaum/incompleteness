#!/usr/bin/env python3
"""Finite synthetic controls for FIRST.md. Only integers and rational arithmetic decide tests."""
import datetime
import time
import itertools as it
from fractions import Fraction as F
from math import comb, factorial

start = time.process_time()
print("UTC", datetime.datetime.now(datetime.timezone.utc).isoformat())


def sign(v):
    return 1 if v % 4 < 2 else -1


def game():
    def brute(sizes):
        sets = list(it.product(*(range(1 << s) for s in sizes)))
        signs = [sign(sum(t.bit_count() for t in x)) for x in sets]
        most = 0
        for response in it.product(*(range(1 << (1 << s)) for s in sizes)):
            wins = sum((-1)**sum((a >> t) & 1 for a,t in zip(response,x)) == b
                       for x,b in zip(sets, signs))
            most = max(most, wins)
        return F(most,len(sets))
    for sizes in ((1,1),(1,2),(3,1),(2,2),(1,2,1),(1,1,1,1)):
        p = brute(sizes)
        assert p == (1 + F(1, 2**(len(sizes)//2))) / 2
        print("unreduced game", sizes, p)
    for m in range(1,9):
        high = 0
        for vec in it.product(((1,1),(1,-1),(-1,1),(-1,-1)),repeat=m):
            a,b = 1,0
            for x,y in vec:
                a,b = a*x-b*y, a*y+b*x
            high = max(high,a+b)
        assert F(high,2**m) == F(1,2**(m//2))
        print("parity game",m, "bias",F(high,2**m))
    # Leaking all earlier group settings permits computing the required sign.
    assert all(sign(x.bit_count()) * sign(x.bit_count()) == 1 for x in range(256))
    # Independent GHZ phase calculation. Cos(pi/4 - k*pi/2) has these signs.
    assert all((1 if (1-2*k)%8 in (1,7) else -1)==sign(k) for k in range(9))
    assert F(707,1000)**2 < F(1,2) < F(708,1000)**2


def label():
    for k,d in ((16,8),(256,128)):
        assert F(sum(j%d==j for j in range(k)), k) == F(1,2)
    # Exhaust a small alphabet. Encoder and decoder are arbitrary functions.
    p = max(sum(dec[enc[j]]==j for j in range(4))
            for enc in it.product(range(2),repeat=4)
            for dec in it.product(range(4),repeat=2))
    assert p == 2
    # Powers of a primitive sixteenth root. z^8=-1, z^0 through z^7 independent.
    for j,y in it.product(range(16),repeat=2):
        acc=[0]*8
        for bits in it.product(range(2),repeat=4):
            t=sum(b*(1<<i) for i,b in enumerate(bits))
            r=(t*(j-y))%16
            acc[r%8] += (-1)**(r//8)
        assert acc == [16*(j==y)]+[0]*7
    assert all(sum(((j>>i)&1)<<i for i in range(4))==j for j in range(16))
    print("label compression exact, 16 x 16 coherent transfer = identity, binary sequence passes")


def return_channel():
    d=16
    parity=lambda x: x.bit_count() & 1
    # Twirl every matrix unit under X^a Z^b. Each nonzero sum gives I/d.
    for u,v in it.product(range(d), repeat=2):
        raw={}
        for a,b in it.product(range(d),repeat=2):
            idx=(u^a,v^a)
            raw[idx]=raw.get(idx,0)+(-1)**parity((u^v)&b)
        assert {k:r for k,r in raw.items() if r} == ({(w,w):d for w in range(d)} if u==v else {})
    # Bell twirl. Every nontrivial character (difference of two labels) vanishes.
    for x,z in it.product(range(d),repeat=2):
        val=sum((-1)**(parity(a&z)+parity(b&x)) for a,b in it.product(range(d),repeat=2))
        assert val == d*d*(x==z==0)
    # Trace squares for maximally mixing Kraus units /sqrt(d), dephasing and identity.
    probs = [F(sum(u==v for u,v in it.product(range(d), repeat=2)),d**3),F(d,d*d),F(d*d,d*d)]
    assert probs==[F(1,256),F(1,16),F(1,1)]
    print("twirls passed. no record, dephased, coherent",*(str(x) for x in probs))
    # Decoder embeds [D] at start of [d]. E0 is the restriction, each discarded
    # coordinate u has encoder E_u=|0><u|. Rows are sparse (small,big) positions.
    for D in range(1,d+1):
        enc=[[(i,i) for i in range(D)]]+[[(0,u)] for u in range(D,d)]
        assert sorted(y for k in enc for x,y in k)==list(range(d))
        assert all(len(set(x for x,y in k))==len(k) for k in enc)
        num=sum(sum(x==y for x,y in k)**2 for k in enc)
        assert num == D**2
        if D==15: print("bare dimension",D,"score",F(num,d*d))
    D=14
    subsets=list(it.combinations(range(d),D))
    c=comb(d-1,D-1)
    assert all(sum(u in s for s in subsets)==c for u in range(d))
    score=F(sum(len(s)**2 for s in subsets),c*d*d)
    assert score==F(D,d)
    print("hybrid dimension",D,"flags",len(subsets),"score",score)


def repeated(y,L,K):
    windows=[y[i:i+L] for i in range(len(y)-L+1)]
    return any(sum(x!=z for x,z in zip(u,v)) <= 2*K for u,v in it.combinations(windows,2))


def renewal():
    # All two-state machines with any initial state, one arbitrary override,
    # and zero or one reporting flip. Taking the genuine transition covers no override.
    B,r,L,K=2,1,3,1
    n=(r+1)*(B+L)+r
    actions=list(it.product(range(2),range(B)))
    count=0
    for machine,s0,t,alt in it.product(it.product(actions,repeat=B),range(B),range(n),actions):
        out=[]
        s=s0
        for i in range(n):
            b,s=alt if i==t else machine[s]
            out.append(b)
        assert repeated(out,L,0)
        for f in range(n):
            out[f]^=1
            assert repeated(out,L,K)
            out[f]^=1
        count+=1
    print("renewal small cases",count,"x",n+1,"report patterns")
    L=6
    for shift in range(1,L+1):
        counts=[0]*(L+1)
        for stream in it.product(range(2),repeat=L+shift):
            counts[sum(stream[i]!=stream[i+shift] for i in range(L))]+=1
        assert counts==[(2**shift)*comb(L,h) for h in range(L+1)]
    B,r,L,K=64,3,128,4
    n=(r+1)*(B+L)+r
    bad=F(comb(n,K+1),10**(5*(K+1)))
    miss=comb(n-L+1,2)*comb(L,2*K)*F(55,100)**(L-2*K)
    print("renewal n, windows, error bound, miss bound",n,n-L+1,float(bad),float(miss))
    assert n==771 and bad < F(3,10**13) and miss < F(1,10**12)
    # A clocked tape machine stores any chosen finite output.
    stream=tuple((i*i//7)%2 for i in range(n))
    table=tuple((stream[i],(i+1)%n) for i in range(n))
    s=0
    for expected in stream:
        b,s=table[s]
        assert b==expected


def other():
    # Reversible reset. Swap six low bits into the blank sink.
    step=lambda x,y: ((x&192)|y,x&63)
    assert len({step(x,y) for x,y in it.product(range(256),range(64))})==256*64
    assert F(sum(step(x,0)[0]==0 for x in range(256)),256)==F(1,4)
    # X^a Z^b representatives. Relative sign on the two computational basis vectors.
    def act(P,t):
        a,b=P
        return (t^a,(-1)**(b*t))
    def path(P,Q,t):
        x,u=act(P,t)
        y,v=act(Q,x)
        return y,u*v
    paulis=list(it.product(range(2),repeat=2))
    tally=[0,0]
    for P,Q in it.product(paulis,repeat=2):
        bit=(P[0]*Q[1]+P[1]*Q[0])%2
        tally[bit]+=1
        for t in range(2):
            x,u=path(P,Q,t)
            y,v=path(Q,P,t)
            assert x==y and u==((-1)**bit)*v
            assert F((u+(-1)**bit*v)**2,4)==1
            assert F(u*u+v*v,4)==F(1,2)
    print("isolated reset 1/4. Pauli pair counts commute, anticommute",tally)
    assert tally==[10,6]


def budget():
    n=25000
    intervals={"game": (760,780,800), "memory":(520,750,950),
               "phase":(520,750,950), "return":(900,925,950),
               "reset":(280,600,950), "order":(530,750,950)}
    for name,(lo,cut,hi) in intervals.items():
        gap=F(min(cut-lo,hi-cut),1000)
        assert 2*n*gap**2 >= 20
        assert n*cut%1000==0
        print(name,"reject at",n*cut//1000,"of",n,"min gap",gap)
    def e_neg_upper(x):
        return 1/sum(F(x**j,factorial(j)) for j in range(200))
    assert e_neg_upper(20)<F(21,10**10)
    assert 257*e_neg_upper(36)<F(6,10**14)
    assert 2**256 * e_neg_upper(250) < F(1,10**12)
    # Bell measurement calibration and game charge arithmetic
    assert F(225,256)+F(20,1000) < F(9,10)
    assert F(14,16)+F(20,1000) < F(9,10)
    assert F(1)-F(20+8*3+5,1000) > F(95,100)
    assert F(1707,2000)-F(5+5+10+20+5,1000) > F(80,100)
    assert F(3,4)+F(5,1000)+F(2,100)*F(1,4) == F(76,100)
    assert 299792458*54 < 28*10**9
    print("calibration 12,000 x 257 =",12000*257)
    print("e^-20 upper",float(e_neg_upper(20)),"257 e^-36 upper",float(257*e_neg_upper(36)))


if __name__=="__main__":
    for fn in (game,label,return_channel,renewal,other,budget):
        fn()
    print("PASS")
    print("CPU seconds after imports",time.process_time()-start)
