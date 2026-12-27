"""Source and geometry checks, plus a small archived cutoff control."""
from itertools import product
from fractions import Fraction as F
from collections import Counter
from assay import O,X,Y,N1,L,past,add,mul,source

# H is a shared fair cause, binary case. x,y target, a,b spectator and optional reference.
def law(favs):
    J=Counter()
    for h in favs:
        p=source(2,h)
        for x,y,a,b in product(range(2),repeat=4):
            J[x,y,a,b]+=p[x]*p[y]*p[a]*p[b]/len(favs)
    return J
def prob(j,ev,cond=lambda *args:True):
    return sum(w for k,w in j.items() if cond(*k) and ev(*k))/sum(w for k,w in j.items() if cond(*k))

def sources():
    for favs in [(None,),(0,),(0,1)]:
        j=law(favs)
        assert sum(j.values())==1
        print('favs',favs)
        for d in [0,1]:
            cls=lambda x,y,a,b:x^y==d
            cls2=lambda x,y,a,b:cls(x,y,a,b) and a==b
            print('class',d,'mass',prob(j,cls),'P(x=0 | class)',prob(j,lambda x,*k:x==0,cls),
                  'same sector spectator match',prob(j,lambda x,y,a,b:x==a,cls),
                  'same given even reference',prob(j,lambda x,y,a,b:x==a,cls2))
            assert prob(j,lambda x,y,a,b:(x^a)==(y^b),cls2)==1-d
            assert prob(j,lambda x,y,a,b:x==a,cls)==(F(3,5) if favs!=(None,) and d==0 else F(1,2))
            if favs==(0,1):
                assert prob(j,lambda x,y,a,b:x==a,cls2)==(F(17,25) if d==0 else F(1,2))
            if favs==(None,):
                assert prob(j,lambda x,y,a,b:(x^a)==(y^b),cls)==F(1,2)
    for lawf in [N1,L]:
        for s in range(7):
            for p in (0,1):
                assert (lawf(6-s)-(1-p))%2==1-(lawf(s)-p)%2
    for q in (2,3):
        for lawf in [N1,L]:
            active=sum((lawf(sum(w)+1)-lawf(sum(w)))%q!=0 for w in product(range(q),repeat=5))
            print('one input, receiving contexts with changed next value',q,lawf.__name__,F(active,q**5))
    # Exceptional copied datum, equal calibration at tick one for a known local field.
    for q in [2,3]:
        for f in [L,N1]:
            for z in [0,1]:
                assert (f(int(f==N1)+z)-0)%q==z

def geometry():
    r=add(X,Y)
    pc=past(r,3)|past(r,4)
    assert len(pc)==192 and {(O,-1),(O,0)}<=pc
    assert not pc & {(add(v,(0,0,64)),t) for v,t in pc}
    print('receiver past',len(pc),Counter(t for v,t in pc))
    for s in [4,8,16]:
        T=s
        k=range(1-s//2,s//2+1)
        one=set(product(range(1,s+1),k,k))
        surround=set(product(k,repeat=3))-{O}|{mul(1+s//2)}
        assert len(one)==len(surround)==s**3 and r in one&surround
        assert O not in one|surround
        assert s+1+2*T<64
        print('side,T,sites,upper bound input symbols per copy',s,T,s**3,2*(s+1+2*T)**3)

# Reproduce only the P=1 case of rounds/3-negativity/D3/dur.cpp, clock.
# Archived artificial control only. No change of the lattice dynamics.
def port(state,i):
    if state[0]=='fresh':
        _,x,z=state
        return [(state,0),(('keep',0,z),1+x),(('keep',1,x),1+z)][i]
    _,w,b=state
    return (state,0) if i==0 else (('fresh',b,i-1) if w else ('fresh',i-1,b),w+1)
def run(start,word):
    s=('fresh',)+start
    ans=[]
    for i in word:
        s,o=port(s,i)
        ans.append(o)
    return tuple(ans)
def cutoff():
    starts=list(product(range(2),repeat=2))
    assert len({port((stage,)+s,i) for stage in ('fresh','keep') for s in starts for i in range(3)})==24
    for length in [1,2,3]:
        seps=[]
        for word in product(range(3),repeat=length):
            a,b,c,d=[run(s,word) for s in starts]
            if Counter([a,d])!=Counter([b,c]): seps.append(word)
        print('archive clock P1, length',length,'separating words',seps)
        assert bool(seps)==(length==3)
if __name__=='__main__':
    sources()
    geometry()
    cutoff()
