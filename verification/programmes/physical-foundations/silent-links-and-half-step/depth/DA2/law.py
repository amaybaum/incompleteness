"""One kind of carrier, one contact.  Group D6 = (k,f) = r^k s^f, r = 60 degree turn, s = flip."""
from fractions import Fraction as F
import itertools
def mul(a,b): return ((a[0]+(-b[0] if a[1] else b[0]))%6, a[1]^b[1])
def inv(a): return a if a[1] else ((-a[0])%6,0)
G=[(k,f) for f in (0,1) for k in range(6)]
V=[(0,0),(3,0),(0,1),(3,1)]           # four-group
r=(1,0); H=[mul(v,r) for v in V]      # relation written by outcome v
def Q(x):                              # weights (of 4) of a class function; x is the one free number
    return lambda g: 0 if g[1] else [4,x,4-x,0,4-x,x][g[0]]
def weights(x,g): q=Q(x); return [q(mul(inv(h),g)) for h in H]
def table(x,g,d):                      # outcome from relation g of an own link and digit d
    c=0
    for v,w in enumerate(weights(x,g)):
        c+=w
        if d<c: return v
class Coarse:
    """partner p, relation g[i]: from i to p[i]; g[p[i]] = inverse"""
    def __init__(s,links): 
        s.p={};s.g={}
        for i,j,t in links: s.p[i]=j;s.p[j]=i;s.g[i]=t;s.g[j]=inv(t)
    def copy(s):
        c=Coarse([]);c.p=dict(s.p);c.g=dict(s.g);return c
    def ch(s,x,i,j): return weights(x,s.g[i]) if s.p[i]==j else [1,1,1,1]
    def put(s,i,j,v):                  # result v of the contact (i left, j right), far partners updated at once
        if s.p[i]!=j:
            a,b=s.p[i],s.p[j]
            t=mul(mul(s.g[a],H[v]),s.g[j])
            s.p[a]=b;s.p[b]=a;s.g[a]=t;s.g[b]=inv(t)
        s.p[i]=j;s.p[j]=i;s.g[i]=H[v];s.g[j]=inv(H[v])
    def key(s): return tuple(sorted((i,s.p[i],s.g[i]) for i in s.p))
