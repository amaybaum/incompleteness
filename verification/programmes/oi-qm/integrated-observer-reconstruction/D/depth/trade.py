"""Exact seed laws and sharp error checks on the cylinder's six stored bits."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from cylinder import BITS,XY,ALL,win

assert __debug__
TRIPLES = tuple(product(BITS,repeat=3))

def sign(b):
    return 1-2*b

def tv(p,q):
    assert sum(p.values()) == sum(q.values()) == 1
    assert min(p.values())>=0 and min(q.values())>=0
    assert set(p)==set(q)
    return sum(abs(p[k]-q[k]) for k in q)/2

def coin(mean,i):
    assert abs(mean)<=1
    return (1+sign(i)*mean)/2

def circle(t):
    return (1-t*t)/(1+t*t),2*t/(1+t*t)

def raw(V,C,B,alpha,x,y):
    # Z law has mean marker V and mean signal alpha. X has only the signed triple.
    return {(r,a,b):(1+sign(a)*alpha+(-sign(x^r^a^b)*B if y else
                    sign(b)*V+sign(a^b)*C))/8 for r,a,b in TRIPLES}

def emitted(law,x,y,late):
    out = {k:F(0) for k in TRIPLES}
    for w,p in law.items():
        out[w[x if late else 0],w[2+x],w[4+y]]+=p
    return out

def make(V,D,c,s,rf,rd,pairs=False):
    # rf upper bounds the common mass with disagreed archive digits.
    # rd upper bounds 1 minus the overlap of the four launch distributions.
    alpha, beta = V*c,D*s
    g = max(F(0),c+beta-1)
    z = min(g,rf+rd)
    gain = g-z
    C,B = (c,beta-gain) if pairs else (c-gain/2,beta-gain/2)
    f = min(rf,z)
    dep = z-f
    w,n = 1-C,C-z
    assert min(w,n,z,f,dep,B-z,w-(B-z),w-(V-alpha),n-alpha)>=0
    laws = {}
    for x,y in XY:
        p = {word:F(0) for word in ALL}
        if w:
            for k,t,j,l in product(BITS,repeat=4):
                tag=1^t^j^l
                p[tag,tag,t,1-t,k,j] += w*coin((V-alpha)/w,k)*coin((B-z)/w,l)/4
        for k,j in XY:
            r=1^k^j
            p[r,1-r,k,k,k,j] += f/4
            p[r^x,r^x,k,k,k,j] += dep/4
        if n:
            for k,j,r in TRIPLES:
                p[r,r,k,k,k,j] += n*coin(alpha/n,k)/4
        assert sum(p.values())==1 and min(p.values())>=0
        laws[x,y]=p
    common = {w:min(q[w] for q in laws.values()) for w in ALL}
    mismatch = sum(m for w,m in common.items() if w[0]!=w[1])
    departure = 1-sum(common.values())
    assert (mismatch,departure)==(f,dep)
    max_error,score = F(0),F(0)
    for x,y in XY:
        p = emitted(laws[x,y],x,y,True)
        assert tv(p,raw(V,C,B,alpha,x,y))==0
        target=raw(V,c,beta,alpha,x,y)
        err=tv(p,target)
        max_error=max(max_error,err)
        score+=sum(win(x,y,*row)*prob for row,prob in p.items())
        if pairs:
            for i,j in [(0,1),(0,2),(1,2)]:
                for a,b in XY:
                    assert sum(p[k]-target[k] for k in p if k[i]==a and k[j]==b)==0
    assert max_error==gain/(2 if pairs else 4)
    assert score<=3+departure+mismatch
    if g>0:
        assert score==3+departure+mismatch
    return max_error,laws

def audit(laws):
    early,late,checked,disagree=F(0),F(0),F(0),F(0)
    for x,y in XY:
        for word,mass in laws[x,y].items():
            u,v=word[2+x],word[4+y]
            we=win(x,y,word[0],u,v)
            wl=win(x,y,word[x],u,v)
            ok=not y or word[0]==word[x]
            early+=mass*we/4
            late+=mass*wl/4
            checked+=mass*wl*int(ok)/4
            disagree+=mass*int(not ok)/4
    assert checked<=early
    return early,late,checked,disagree

def main():
    demo = (F(4,5),F(3,5),F(4,5),F(3,5))
    print('cap_latch cap_launch | TV TV_pairs | designated addressed audited discordant_X')
    for a,b in [(0,0),(2,0),(0,2),(2,2),(4,0),(0,4)]:
        rf,rd=F(a,25),F(b,25)
        err,laws=make(*demo,rf,rd)
        paired,_=make(*demo,rf,rd,True)
        print(rf,rd,'|',err,paired,'|',*audit(laws))
        if (a,b)==(4,0):
            counts=sorted(int(200*z) for z in laws[0,0].values() if z)
            assert counts==[1]*4+[8]*4+[9]*4+[32]*4
            assert audit(laws)==(F(3,4),F(79,100),F(3,4),F(1,25))
    num=0
    for m,u in product((F(0),F(1,5),F(1,3),F(1,2),F(1)),repeat=2):
        V,D=circle(m)
        c,s=circle(u)
        for rf,rd in product((F(0),F(1,20),F(1,4),F(1)),repeat=2):
            for paired in (False,True):
                make(V,D,c,s,rf,rd,paired)
                num+=1
    print('exact grid checks',num)

if __name__=='__main__':
    main()
