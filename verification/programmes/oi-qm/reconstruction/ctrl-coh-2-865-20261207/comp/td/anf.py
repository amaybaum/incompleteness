"""ANF engine over F_2: a map on n bits = tuple of n polynomials; polynomial = frozenset of monomials (int bitmask)."""
from functools import reduce
def padd(a,b): return a ^ b
def pmul(a,b):
    out=set()
    for x in a:
        for y in b:
            m=x|y
            if m in out: out.remove(m)
            else: out.add(m)
    return frozenset(out)
ONE=frozenset([0]); ZERO=frozenset()
def var(i): return frozenset([1<<i])
def subst(poly, m):
    """poly(m(x)) where m is tuple of polys"""
    res=set()
    for mono in poly:
        t=ONE; b=mono; i=0
        while b:
            if b&1: t=pmul(t,m[i])
            b>>=1; i+=1
        for z in t:
            if z in res: res.remove(z)
            else: res.add(z)
    return frozenset(res)
def compose(g,f):
    """g∘f : apply f first"""
    return tuple(subst(gi,f) for gi in g)
def ident(n): return tuple(var(i) for i in range(n))
def is_id(f): return all(f[i]==var(i) for i in range(len(f)))
class Ring:
    def __init__(s,N,F='and'):
        s.N=N; s.n=2*N; s.F=F
    def P(s,i): return i% s.N        # prev-layer bit index
    def C(s,i): return s.N + i% s.N  # cur-layer bit index
    def Fpoly(s,i,layer):
        N=s.N; l=var(layer(i-1)); r=var(layer(i+1))
        if s.F=='and': return pmul(l,r)
        if s.F=='or': return l^r^pmul(l,r)
        if s.F=='xor': return l^r
        if s.F=='r3':
            c=var(layer(i)); return pmul(c, l^r^pmul(l,r))
        raise
    def phi(s):
        N=s.N; out=[None]*s.n
        for i in range(N):
            out[s.P(i)]=var(s.C(i))
            out[s.C(i)]=s.Fpoly(i,s.C)^var(s.P(i))
        return tuple(out)
    def phiinv(s):
        N=s.N; out=[None]*s.n
        for i in range(N):
            out[s.P(i)]=var(s.C(i))^s.Fpoly(i,s.P)
            out[s.C(i)]=var(s.P(i))
        return tuple(out)
    def gate(s,t,poly):
        out=list(ident(s.n)); out[t]=out[t]^poly; return tuple(out)
def comm(u,v):
    """[u,v] = u v u^-1 v^-1 as composition (rightmost first); for involutions u v u v"""
    return compose(u,compose(v,compose(u,v)))
def inv_conj(a,ainv,g):
    return compose(ainv,compose(g,a))   # a^-1 g a  (a first)
def show(f,N):
    out=[]
    names=[f"p{i}" for i in range(N)]+[f"c{i}" for i in range(N)]
    def mono(m):
        if m==0: return "1"
        return "".join(names[i] for i in range(2*N) if m>>i&1)
    for i in range(len(f)):
        d=f[i]^var(i)
        if d: out.append(f"{names[i]}+=" + "+".join(sorted(mono(m) for m in d)))
    return "; ".join(out) if out else "id"
