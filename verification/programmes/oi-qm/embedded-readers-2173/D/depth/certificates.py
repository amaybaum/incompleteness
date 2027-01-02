"""Exact checks on the positive codes and incidence assumptions. Run from here."""
import runpy,re
from collections import Counter
from pathlib import Path
from itertools import product
from fractions import Fraction as Q
s=runpy.run_path('../first/screen.py')
X=range(256)
H=s['H']
G=s['G']
def flag(x):
    return (x&15).bit_count()%2
def pi(x,v):
    return min(x,x^v)
def fib(v):
    return [i for i in X if pi(i,v)==i]
def row(y):
    return (flag(y),y//16)
def group(y):
    return (flag(y),pi(y//16,9))
def recover(y,f,v):
    return y if flag(y)==f else y^v
def table(k):
    d=Path(k+'.lean').read_text()
    def lookup(name):
        q=re.search(r'def '+name+r' : List Nat := \[([^\]]+)\]',d)
        return [int(x.strip()) for x in q[1].split(',')]
    return lookup
R=table('Within')
assert R('h')==H and R('g')==G
assert all(flag(i)==0 for i in H)
assert len(G)==len(set(G))==len(H)==len(set(H))==16
# First test 12-message implementation when v=1
T=table('Split')
code=T('code')
book=T('table')
assert len(book)==256 and set(book)==set(code) and len(code)==12
for x in X:
    ys=[book[x^t]^(t&254) for t in X]
    assert Counter(ys)==Counter({pi(x^e,1):16 for e in H})
    assert Counter(recover(y,flag(x),1) for y in ys)==Counter({x^e:16 for e in H})
# A change of coordinates between any two odd directions via the unique
# representative in the even subgroup. The H convolution is unchanged.
for v in X:
    if not flag(v):
        continue
    section={pi(y,v):y for y in X if not flag(y)}
    assert len(section)==128
    assert all(recover(pi(x,v),flag(x),v)==x for x in X)
    assert all(section[pi(x^e,v)]==(section[pi(x,v)]^e) for x in X for e in H)
# All proper binary linear erasures. Reconstruct search certificates, then
# use direct table membership and sizes independently of the search.
extra={32:(34282,[19,72,13],[200,142,212]),48:(22699,[51,72,13],[200,142,244]),
       160:(12971,[19,72,13],[232,174,244]),176:(17211,[69,50,209],[66,236,146])}
def syn(z,x):
    return tuple(bin(a&x).count('1')%2 for a in z)
for v in range(1,256):
    if v==144:
        continue
    i,p,q=extra.get(v) or s['attempts'](v)
    for b,z in enumerate((q,p)):
        f=[syn(z,x) for x in X]
        assert all(f[x]==f[x^v] for x in X)
        vals=Counter(f[e] for j,e in enumerate(H) if ((i>>j)&1)==b)
        assert len(vals)==8 and set(vals.values())=={1}
        assert Counter(f[x] for x in fib(v))==Counter({a:16 for a in vals})
# Direct count of permutations for v=144 collapsed by the image of
# the chosen column and pre-image of the returned column (six free).
hist=Counter()
book2=(0,0,1,1,2,3,4,5)
for r,c in product(range(8),repeat=2):
    moved=[j for j,k in enumerate(book2) if k==c and pi(r^j,9) in [1,3,5,6]]
    assert len(moved)<=1
    t=moved[0] if moved else r
    if book2[t]==c:
        hist[0,t^r]+=7
    else:
        for d in range(1,8):
            hist[d,t^r]+=1
assert hist==Counter({(d,0):28 for d in range(8)})+Counter({(0,d):56 for d in [1,3,5,6]})
# Verify the robust argument cellwise
U=[0,3,5,6]
A=[e for e in H if e<16]
B=[e//16 for e in H if e>=16]
for v in [3,144]:
    for y in fib(v):
        hit=Counter(y^e for e in H)+Counter(y^e^v for e in H)
        assert len(hit)==24 and max(hit.values())==2
        if v==3:
            assert {x for x in X if hit[x]==2}=={x for x in X if row(y)==row(x)}
        else:
            assert {x for x in X if hit[x]==2}=={y^(b<<4) for b in B}
            for high in range(16):
                same=[(high<<4)^(y&15)^a for a in A]
                if group(y)!=group(same[0]):
                    assert sum(hit[t]==0 for t in same)>=7
                others=[y^(u<<4) for u in U[1:]]
                assert all(hit[t]==2 for t in others)
                assert len({group(y)}|{group(t) for t in others})==4
assert (5*16+18*7)*32==6592 and 5*16*32+7*256==4352
assert Q(16*7,6592+4352)==Q(7,684)
# Entrance cut: post-load forbidden-event prices and a geometric attack
z=[9,33,57,81,15,39,63,87]
def dist(i,j):
    return min((i-j)%96,(j-i)%96)
r=min(max(dist(i,w) for w in z) for i in range(96))
assert r==39
assert min(dist(z[i],z[j]) for i in range(8) for j in range(i) if i%4!=j%4)==18
def price(S,v,d):
    return sum(all((h^d^a) not in S for a in (0,v)) for h in S)
costs={}
for name,S in [('G',G),('H',H)]:
    costs[name]=[min(price(S,v,d) for d in X if d not in (0,v)) for v in (1,3,144)]
assert costs['H'][1:]==[8,8] and min(costs['G'][1:])==9
# Fourier differences on all labels
def diff(w):
    return sum((-1)**((w&i).bit_count()) for i in G)-sum((-1)**((w&i).bit_count()) for i in H)
modes={w:diff(w) for w in X if diff(w)}
assert all(sum((-1)**((w&i).bit_count())*v for w,v in modes.items())
            ==256*(int(i in G)-int(i in H)) for i in X)
# Small countercontrol for two independent guess sites using integer counts
def score(n,i,j):
    N=n*n
    z=i*j
    w=(n-i)*(n-j)
    return N-z-w+min(2*z,N)+min(2*w,N)
pairs=[]
for n in [2,4,8,16,32,64,128,256]:
    k=max(score(n,i,j) for i in range(n+1) for j in range(n+1))
    assert (3*n*n-k)**2>=2*n**4
    pairs.append((n,k,n*n))
print('H twelve-symbol table, all label/seed pairs checked',len(X)**2)
print('odd directions checked',sum(flag(x) for x in X))
print('loss directions with two-syndrome certificates',254,'special histogram',sorted(hist.items()))
print('allowed, peak, forbidden and neighbor counts checked for both tests')
print('robust max mean TV floor',Q(7,684),'radius required for both full seven-bit tests',r)
print('minimum displaced costs for 1,3,144',costs)
print('nonzero Fourier differences',len(modes),sorted(Counter(modes.values()).items()))
print('independent binary report ceilings (side, total, population)',pairs)
