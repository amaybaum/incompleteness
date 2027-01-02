"""Control: a quantum body treated as a finite pilot wave. Carriers: body b (arrow in the plane), device d, memory m.
Complete contents = (wave, place); the place is a number 0..M-1, lying over a pointer position (z_d,z_m). All contacts are one-to-one on contents.
The wave law is quantum theory and is SUPPLIED. Exact numbers a+b*sqrt3 with fractions."""
from fractions import Fraction as F
class N:
    __slots__=('a','b')
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return N(s.a+o.a,s.b+o.b)
    def __sub__(s,o): return N(s.a-o.a,s.b-o.b)
    def __mul__(s,o): return N(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    def __eq__(s,o): return s.a==o.a and s.b==o.b
    def __hash__(s): return hash((s.a,s.b))
    def sg(s):
        if s.a>=0 and s.b>=0: return 0 if s.a==s.b==0 else 1
        if s.a<=0 and s.b<=0: return -1
        d=s.a*s.a-3*s.b*s.b; return (1 if d>0 else -1)*(1 if s.a>0 else -1)
h=F(1,2); O=N(0); I=N(1); r=N(0,h)
def vec(c): # unit amplitude of the body for arrow at 60c degrees (half angle 30c)
    return [(I,O),(r,N(h)),(N(h),r),(O,I),(N(-h),r),(N(0,-h),N(h))][c%6]
def canon(w):
    for x in w:
        g=x.sg()
        if g: return tuple(w) if g>0 else tuple(O-y for y in w)
# wave: tuple over (b,zd,zm)
ix=lambda b,d,m:4*b+2*d+m
def contact(w,t):   # pointer d flips on the "no" part along 60t
    u,v=vec(t); n=[O]*8
    P=[[u*u,u*v],[u*v,v*v]]; Q=[[I-P[0][0],O-P[0][1]],[O-P[1][0],I-P[1][1]]]
    for b in(0,1):
        for d in(0,1):
            for m in(0,1):
                s=O
                for c in(0,1): s=s+P[b][c]*w[ix(c,d,m)]+Q[b][c]*w[ix(c,1-d,m)]
                n[ix(b,d,m)]=s
    return canon(n)
def copy(w): return canon([w[ix(b,d,(m+d)%2)] for b in(0,1) for d in(0,1) for m in(0,1)])
def weights(w):
    r={}
    for d in(0,1):
        for m in(0,1):
            x=w[ix(0,d,m)]*w[ix(0,d,m)]+w[ix(1,d,m)]*w[ix(1,d,m)]; assert x.b==0; r[d,m]=x.a
    return r
def start(c): u,v=vec(c); return canon([x if (d,m)==(0,0) else O for x in(u,v) for d in(0,1) for m in(0,1)])
acts={('read',t):(lambda w,t=t:contact(w,t)) for t in range(3)}; acts['copy',0]=copy
if __name__=="__main__":
    seen={start(c) for c in range(6)}; todo=list(seen)
    while todo:
        w=todo.pop()
        for f in acts.values():
            x=f(w)
            if x not in seen: seen.add(x); todo.append(x)
    den=1
    from math import lcm
    for w in seen:
        for p in weights(w).values(): den=lcm(den,p.denominator)
    M=den; print("waves:",len(seen)," places per wave:",M," complete contents:",len(seen)*M)
    fib={w:[z for z,p in sorted(weights(w).items()) for _ in range(int(p*M))] for w in seen}
    from functools import lru_cache
    @lru_cache(None)
    def step(a,w,k):
        """place law: pointers that the contact doesn't touch stay; order is kept inside"""
        x=acts[a](w); z=fib[w][k]
        if a[0]=='copy': tgt=(z[0],(z[1]+z[0])%2); src=[i for i in range(M) if fib[w][i]==z]; dst=[i for i in range(M) if fib[x][i]==tgt]
        else: src=[i for i in range(M) if fib[w][i][1]==z[1]]; dst=[i for i in range(M) if fib[x][i][1]==z[1]]
        assert len(src)==len(dst); return x,dst[src.index(k)]
    for a in acts:
        im={step(a,w,k) for w in seen for k in range(M)}; assert len(im)==len(seen)*M
    print("every contact is one-to-one on complete contents; untouched pointers stay: checked")
    def run(c,k,plan):
        w=start(c)
        for a in plan: w,k=step(a,w,k)
        return w,k,fib[w][k]
    und=[('read',1),('copy',0),('read',1)]   # read along 60, copy, undo
    for c,nm in((0,'even-0'),(1,'even-60')):
        dif=ch=0
        for cc in(c,c+3):
            for k in range(M):
                w0=start(cc); w,k1,z=run(cc,k,und); ch+=(w,k1)!=(w0,k)
                w2,k2,z2=run(cc,k,und+[('read',2)]); dif+=z2[0]!=z2[1]; 
                assert z[0]==0 and run(cc,k,[('read',1),('copy',0)])[2][1]==z[1]
        print(f" {nm}: read 60, copy, undo, read 120: differ in {F(dif,2*M)}; contents not restored in {F(ch,2*M)} of the runs; device pointer back to ready in all")
        x=0
        for cc in(c,c+3):
            for k in range(M): x+=run(cc,k,[('read',1),('read',1)])[:2]!=(start(cc),k)
        print(f"   without the copy, two equal contacts fail to restore everything in {F(x,2*M)} of the runs")
    print(" chances of 'no' along 0 for known place k, even-0 / even-60:",[(str(F(sum(run(c,k,[('read',0)])[2][0] for c in(0,3)),2)),str(F(sum(run(c,k,[('read',0)])[2][0] for c in(1,4)),2))) for k in range(M)])
    for c0 in(0,1): print("  averaged:",F(sum(run(c,k,[('read',0)])[2][0] for c in(c0,c0+3) for k in range(M)),2*M))
