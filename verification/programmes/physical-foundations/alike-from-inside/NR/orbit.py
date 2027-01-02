"""Masked mark matter: every ball has contents in Z2^4: list bits (s0,s60,s120) and a hidden bit t. Contacts linear, one-to-one, own contents.
A functional of ball i is a 4-bit number: bit0=s0, bit1=s60, bit2=s120, bit3=t. Which functionals of the START can pointers ever show (orbit)?"""
from itertools import product
import sys
def B(f,g,Gram): return sum((Gram[i]&g).bit_count() for i in range(4) if f>>i&1)&1
GR=[0b1110,0b1101,0b1011,0b0111]           # all four mutually kicking
def b2(F,G): return B(F&15,G&15,GR)^B(F>>4,G>>4,GR)
def q1(f,qt): # quadratic form: 0 on s0,s60,s120; qt on t
    bits=[i for i in range(4) if f>>i&1]; n=len(bits); return (n*(n-1)//2+(qt if 3 in bits else 0))&1
def Q(F,qt):
    r=0
    while F: r^=q1(F&15,qt); F>>=4
    return r
def extensions(qt):
    """all contacts along 60 (two balls: x low, y high) with s_k(x')=s_k(y)+s60(x), s60(y')=s60(x), keeping bracket and Q"""
    im={0:(1<<4)|2,1:(2<<4)|2,2:(4<<4)|2,5:2}   # images of s0,s60,s120 of x' ; s60 of y'
    want={}
    basis=[0,1,2,3,4,5,6,7]; res=[]
    def rec(im):
        todo=[k for k in (3,4,6,7) if k not in im]
        if not todo: res.append(dict(im)); return
        k=todo[0]
        for F in range(1,256):
            if Q(F,qt)!=Q(1<<k,qt): continue
            if all(b2(F,im[j])==b2(1<<k,1<<j) for j in im): rec({**im,k:F})
    ok=all(b2(im[a],im[b])==b2(1<<a,1<<b) for a in im for b in im)
    if ok: rec(im)
    return ok,res
def rot(f,k):            # rename directions: s_i -> s_(i+k)
    return sum(1<<((i+k)%3) for i in range(3) if f>>i&1)|(f&8)
def gates(im,n):
    """pull-back of functionals by the contact along each direction, for every ordered pair of balls"""
    G=[]
    for k in range(3):           # direction 60 is k=0
        m={}
        for b in range(8):
            ball,i=divmod(b,4); src=(rot(1<<i,-k%3))
            j=src.bit_length()-1; F=im[4*ball+j]; m[b]=(rot(F&15,k),rot(F>>4,k))
        for a in range(n):
            for c in range(n):
                if a!=c: G.append((a,c,m))
    return G
def table(g,n):
    a,c,m=g; loc=[]
    for p in range(256):
        x=y=0
        for b in range(8):
            if p>>b&1: x^=m[b][0]; y^=m[b][1]
        loc.append((x<<(4*a))|(y<<(4*c)))
    keep=~((15<<(4*a))|(15<<(4*c)))
    return lambda F:(F&keep)^loc[(F>>(4*a)&15)|((F>>(4*c)&15)<<4)]
def orbit(im,n,start=None):
    T=[table(g,n) for g in gates(im,n)]
    seen=set(start or [1<<(4*b+i) for b in range(n) for i in range(3)]); todo=list(seen)
    while todo:
        F=todo.pop()
        for t in T:
            x=t(F)
            if x not in seen: seen.add(x); todo.append(x)
    return seen
def bad(F,n):   # body = ball 0 shows a product of two directions; helpers show something with an average that isn't 0 in some class
    return (F&15) in(3,5,6) and all((F>>(4*b)&15) in(0,1,2,3,4,5,6) for b in range(1,n))
if __name__=="__main__":
    from collections import Counter
    sys.path.insert(0,'../B2'); from worlds import even,yes
    sg=lambda x,t:1 if yes(x,t) else -1
    for a,b in((0,1),(1,2),(0,2)): print("average of the product of the answers along",60*a,60*b,"in the even mixtures 0,60,120:",[str(sum(p*sg(x,a)*sg(x,b) for x,p in even(t).items())) for t in range(3)])
    for qt in(0,1):
        ok,r=extensions(qt); c=Counter(); good=[]
        for im in r:
            o=orbit(im,2); b=sum(bad(F,2) for F in o); c[len(o),b]+=1
            if b==0: good.append(im)
        print("Q(t)=",qt,"contacts",len(r),"two balls: (combinations shown, dangerous ones):",dict(c),flush=True)
        c=Counter()
        for im in good: o=orbit(im,3); c[len(o),sum(bad(F,3) for F in o)]+=1
        print("   survivors with three balls:",dict(c),flush=True)
