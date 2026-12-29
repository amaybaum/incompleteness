# literal simulation of rule T on a 3-d box; device of claim 2. K2/critic, own code.
import re,sys,itertools
from collections import defaultdict
X,Y,Z=6,4,4
def lit_step(s,X=6,lo=-1,hi=5):
    """s=set of (x,y,z); literal rule on every cube touching s; no walls"""
    cubes={(x-a,y-b,z-c) for x,y,z in s for a in(0,1) for b in(0,1) for c in(0,1)}
    cnt=defaultdict(int); fired=set()
    for q in cubes:
        vs=[(a,b,c) for a in(0,1) for b in(0,1) for c in(0,1)]
        for par in(0,1):
            if all((q[0]+a,q[1]+b,q[2]+c) in s for a,b,c in vs if (a+b+c)%2==par):
                fired.add(q); break
    for q in fired:
        for a in(0,1):
            for b in(0,1):
                for c in(0,1): cnt[(q[0]+a,q[1]+b,q[2]+c)]^=1
    return {v for v,k in cnt.items() if k},fired
def pack(s,x): return sum(1<<(4*y+z) for (a,y,z) in s if a==x)
def sites(w,x): return {(x,b//4,b%4) for b in range(16) if w>>b&1}
# fast slice version
CU=[(y,z) for y in range(3) for z in range(3)]
EM=[];OM=[];SP=[]
for y,z in CU:
    f=[(y+a,z+b,(a+b)%2) for a in(0,1) for b in(0,1)]
    EM.append(sum(1<<(4*p+q) for p,q,r in f if r==0)); OM.append(sum(1<<(4*p+q) for p,q,r in f if r==1)); SP.append(EM[-1]|OM[-1])
from functools import lru_cache
@lru_cache(None)
def eo(a):
    return (sum(1<<i for i in range(9) if a&EM[i]==EM[i]),sum(1<<i for i in range(9) if a&OM[i]==OM[i]))
def F(a,b):
    e,o=eo(a);e2,o2=eo(b); return (e&o2)|(o&e2)
@lru_cache(None)
def S(f):
    r=0
    for i in range(9):
        if f>>i&1:r^=SP[i]
    return r
@lru_cache(None)
def inner(st,l,r):
    D,M,N,E=st
    a,b,c,d,e=F(l,D),F(D,M),F(M,N),F(N,E),F(E,r)
    return (S(a^b),S(b^c),S(c^d),S(d^e)),c>>4&1
def T(w,t):
    r=0
    for b in range(16):
        if w>>b&1:
            y,z=b//4,b%4
            if t&1:y=3-y
            if t&2:z=3-z
            r|=1<<(4*y+z)
    return r
def load():
    out=[];cur=None
    for ln in open('../own/steer.txt'):
        p=ln.split()
        if p and p[0]=='start':
            cur=dict(n=int(p[1]),type=int(p[3]),C=int(p[5],16),D=int(p[7],16),M=int(p[9],16));out.append(cur)
        elif p and p[0]=='IDLE':
            i=p.index('|');cur['L']=[int(x,16) for x in p[1:i]];cur['R']=[int(x,16) for x in p[i+1:]]
        elif p and p[0]=='PERIOD':cur['P']=int(p[1]);cur['READ']=int(p[3]);cur['STATE']=[int(x,16) for x in p[5:]]
        elif p and p[0].startswith('WORD'):cur[p[0]]=[int(x,16) for x in p[1:]]
        elif p and p[0]=='FLIPS':cur['FL']=list(map(int,p[1:]))
    return [d for d in out if 'WORD1' in d]
def start(d): return (d['D'],d['M'],T(d['M'],d['type']),T(d['D'],d['type']))
def idles(d,swap=False):
    t=d['type'];q=[(w,T(w,t)) for w in d['L']]+[(T(w,t),w) for w in d['R']]
    return [(b,a) for a,b in q] if swap else q
def word(d,bl,br):
    t=d['type'];W=(d['WORD0'],d['WORD1'])
    return [(T(W[bl][i],t),W[br][i]) for i in range(d['P'])]
def boot(d,side,pos,cflip=None):
    C=d['C'];t=d['type'];l,r=C,T(C,t)
    if side==0:l^=1<<pos
    elif side==1:r^=1<<pos
    st=start(d);outs=[]
    for (a,b) in [(l,r)]+idles(d):
        st,o=inner(st,a,b);outs.append(o)
    return st,outs
def cyc(d,st,bl,br):
    out=None
    for i,(a,b) in enumerate(word(d,bl,br)):
        st,o=inner(st,a,b)
        if i==d['READ']:out=o
    return st,out
