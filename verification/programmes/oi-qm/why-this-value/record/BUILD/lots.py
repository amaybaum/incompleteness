import numpy as np, itertools, random, math
from fractions import Fraction as F
# ---- the world itself. cells: 0 HA,1 RA,2 NA,3 HB,4 RB,5 NB
n=6
class W:
    def __init__(s,pair,z,v,M):
        f=np.zeros((2,)*n,dtype=object); f[...]=0
        for a in (0,1):
            for b in (0,1): f[a,0,0,b,0,0]=pair[a][b]
        s.f=f; s.z=tuple(z); s.v=v; s.M=M; s.norm()
    def norm(s):
        g=0
        for x in s.f.flat: g=math.gcd(g,int(x))
        s.f=s.f//g; s.N=sum(int(x)**2 for x in s.f.flat)
    def w(s,z):
        t=s.M*int(s.f[z])**2; assert t%s.N==0; return t//s.N
    def pair(s,S,R):
        g=s.f.copy()
        for z in itertools.product((0,1),repeat=n):
            y=list(z); y[R]^=y[S]; g[tuple(y)]=s.f[z]
        s.f=g; y=list(s.z); y[R]^=y[S]; s.z=tuple(y)
    def turn(s,c):
        z0=list(s.z); z0[c]=0; z1=list(s.z); z1[c]=1; z0,z1=tuple(z0),tuple(z1)
        t=s.v+(s.w(z0) if s.z[c] else 0); tot=s.w(z0)+s.w(z1)
        a=np.take(s.f,0,c); b=np.take(s.f,1,c)
        s.f=np.stack([a+b,a-b],c); s.norm()
        assert s.w(z0)+s.w(z1)==tot
        if t<s.w(z0): s.z,s.v=z0,t
        else: s.z,s.v=z1,t-s.w(z0)
    def do(s,c): s.pair(*c) if len(c)==2 else s.turn(c[0])
    def key(s): return (s.z,s.v,tuple(int(x) for x in s.f.flat))
def starts(pair,M):
    N=sum(x*x for r in pair for x in r)
    for a in (0,1):
        for b in (0,1):
            for v in range(M*pair[a][b]**2//N): yield (a,0,0,b,0,0),v
def run(pair,M,plan,look=None):
    out=[]
    for z,v in starts(pair,M):
        w=W(pair,z,v,M); r=None
        for i,c in enumerate(plan):
            if look is not None and i==look[0]: r=w.z[look[1]]
            w.do(c)
        out.append((w,r))
    return out
P5=[[5,2],[2,-5]]; M=29*2**n
def ask(h,q): return [(h,h+1)] if q==0 else [(h,),(h,h+1),(h,)]
if __name__=='__main__':
    for order in 'AB','BA':
        S=0
        for a in (0,1):
            for b in (0,1):
                pl=ask(0,a)+ask(3,b) if order=='AB' else ask(3,b)+ask(0,a)
                o=run(P5,M,pl); E=sum((-1)**(w.z[1]^w.z[4]) for w,_ in o)
                S+=F(E,len(o))*(-1 if a&b else 1)
        print('S',order,S,float(S),'lots',M)
    # random mixed plans of both sides: counts, one-to-one, undo, other side's shown cells untouched
    rnd=random.Random(1); A=[(i,) for i in range(3)]+[(i,j) for i in range(3) for j in range(3) if i!=j]
    B=[tuple(x+3 for x in c) for c in A]; bad=[0]*4; T=6
    for t in range(T):
        pl=[rnd.choice(A if rnd.random()<.5 else B) for _ in range(14)]
        ws=[W(P5,z,v,M) for z,v in list(starts(P5,M))[::4]] if 0 else [W(P5,z,v,M) for z,v in starts(P5,29*2**n)]
        ws=ws if t<1 else ws[t::16]
        for w in ws:
            k0=w.key()
            for c in pl:
                o=w.z; w.do(c); far=range(3,6) if max(c)<3 else range(3)
                bad[0]+=any(o[i]!=w.z[i] for i in far)
            k1=w.key()
            w.k1=k1
            for c in reversed(pl): w.do(c)
            bad[1]+= (w.key()!=k0 and w.key()!=(k0[0],k0[1],tuple(-x for x in k0[2])))
        if t<1:
            ks=[w.k1 for w in ws]; bad[2]+=len(set(ks))!=M
            f=np.array(ks[0][2],dtype=object); NN=sum(int(x)**2 for x in f)
            from collections import Counter
            C=Counter(k[0] for k in ks)
            for i,z in enumerate(itertools.product((0,1),repeat=n)): bad[3]+= C[z]*NN!=M*int(f[i])**2
    print('far cells changed, undo failed, not one-to-one, wrong counts:',bad)
    # note + undo + other question; with kick (note is a cell) and silent copy (control b)
    for kick in (1,0):
        tabs=[]
        for b in (0,1):
            pre=ask(3,b)+ask(0,0)
            pl=pre+([(1,2)] if kick else [])+ask(0,0)[::-1]+ask(0,1)
            o=run(P5,M,pl,look=(len(pre),1))
            c={}
            E=[0,0]
            for w,r in o:
                g0=w.z[2] if kick else r; k=(g0,w.z[1]); c[k]=c.get(k,0)+1
                E[0]+=(-1)**(g0^w.z[4]); E[1]+=(-1)**(w.z[1]^w.z[4])
            tabs.append((c,[F(e,M) for e in E]))
        sig=sum(abs(tabs[0][0].get(k,0)-tabs[1][0].get(k,0)) for k in itertools.product((0,1),repeat=2))
        print('kick' if kick else 'silent','signal',F(sig,2*M),'Bell sum of both answers',tabs[0][1][0]+tabs[0][1][1]+tabs[1][1][0]-tabs[1][1][1])
    # local control
    print('no link, best of 16 tables',max(a0*b0+a0*b1+a1*b0-a1*b1 for a0,a1,b0,b1 in itertools.product((1,-1),repeat=4)))
