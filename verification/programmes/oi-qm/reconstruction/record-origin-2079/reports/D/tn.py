# World T: cell labels v in F2^n \ 0, a unit vector n_v in R^3 for each; state = numbers N_phi = tensor product of n_v over phi(v)=1.
from fractions import Fraction as F
import itertools, random
random.seed(3)
D=3; Z=(F(0),F(0),F(1))
def unit():
    p,q=F(random.randint(-6,6),random.randint(1,5)),F(random.randint(-6,6),random.randint(1,5)); s=1+p*p+q*q
    return (2*p/s,2*q/s,(1-p*p-q*q)/s)
dot=lambda a,b:sum(x*y for x,y in zip(a,b)); neg=lambda a:tuple(-x for x in a)
def rotz(a):  # exact rotation R, R Z=a (two reflections)
    def refl(m): 
        k=dot(m,m); return [[F(i==j)-2*m[i]*m[j]/k for j in range(3)] for i in range(3)]
    m=tuple(x-y for x,y in zip(Z,a)); A=refl(m) if any(m) else [[F(i==j) for j in range(3)] for i in range(3)]
    return [[A[i][j]*(-1 if j==0 else 1) for j in range(3)] for i in range(3)]
ap=lambda M,v:tuple(dot(r,v) for r in M); T=lambda M:[list(c) for c in zip(*M)]
labs=lambda n:[v for v in itertools.product((0,1),repeat=n) if any(v)]
par=lambda f,v:sum(x*y for x,y in zip(f,v))%2
def nums(c,n):
    out={}
    for f in labs(n):
        t={():F(1)}
        for v in labs(n):
            if par(f,v): t={k+(i,):x*c[v][i] for k,x in t.items() for i in range(3)}
        out[f]=t
    return out
def g(c,i,j,a,n):   # control i, recorder j, question a
    R=rotz(a); e=tuple(int(k==i) for k in range(n)); d=dict(c)
    fl=lambda v:tuple(x^int(k==j) for k,x in enumerate(v))
    for v in labs(n):
        if v[i]: d[v]=c[fl(v)]
    d[e]=ap(R,c[fl(e)]); d[fl(e)]=ap(T(R),c[e]); return d
def prod(xs,n): 
    c={v:Z for v in labs(n)}
    for i,x in enumerate(xs): c[tuple(int(k==i) for k in range(n))]=x
    return c
def loc(c,us,n):  # joint local expectation for all subsets
    r=[]
    for f in labs(n):
        p=F(1)
        for v in labs(n):
            if par(f,v): p*=dot(c[v],us[v.index(1)] if sum(v)==1 else Z)
        r.append(p)
    return r
n=3; ok={k:True for k in("record","keeps","self-inverse","third cell untouched","no negative","natural")}
for _ in range(12):
    a,y,w=unit(),unit(),unit()
    for (i,j,k) in itertools.permutations(range(3)):
        x=[None]*3; x[i],x[j],x[k]=a,y,w; x1=list(x); x1[i]=neg(a); x2=list(x1); x2[j]=neg(y)
        ok["record"]&=nums(g(prod(x,n),i,j,a,n),n)==nums(prod(x,n),n) and nums(g(prod(x1,n),i,j,a,n),n)==nums(prod(x2,n),n)
    c={v:unit() for v in labs(n)}; i,j,k=random.sample(range(3),3); h=g(c,i,j,a,n)
    ok["self-inverse"]&= g(h,i,j,a,n)==c
    us=[unit() for _ in range(3)]; ua=list(us); ua[i]=a
    ei=tuple(int(m==i) for m in range(3)); ek=tuple(int(m==k) for m in range(3)); L=labs(3)
    ok["keeps"]&=loc(h,ua,n)[L.index(ei)]==loc(c,ua,n)[L.index(ei)]
    ok["third cell untouched"]&=loc(h,us,n)[L.index(ek)]==loc(c,us,n)[L.index(ek)]
    e=loc(c,us,n)
    for s in itertools.product((1,-1),repeat=3):
        t=F(1)
        for f,q in zip(L,e):
            p=1
            for m in range(3):
                if f[m]: p*=s[m]
            t+=p*q
        ok["no negative"]&=t>=0
    # natural: conditional pair numbers given result u on cell 3, then pair contact on cells 1,2
    def cond(c,u):
        out={}
        for f in [(0,0)]+labs(2):
            t={}
            for last in(0,1):
                q=F(1); vs=[]
                for v in labs(3):
                    if (par(f,v[:2])+last*v[2])%2:
                        if v[2]: q*=dot(c[v],u if v==(0,0,1) else Z)
                        else: vs.append(c[v])
                tt={():q}
                for vec in vs: tt={k+(m,):x*vec[m] for k,x in tt.items() for m in range(3)}
                for k_,x in tt.items(): t[k_]=t.get(k_,0)+x/2
            out[f]=t
        return out
    def pairg(N,a): # linear action on pair numbers; labels order (0,1),(1,0),(1,1)
        R=rotz(a); r3=range(3); M1=N[(1,0)];M2=N[(0,1)];M3=N[(1,1)]   # M1[(A,C)], M2[(B,C)], M3[(B,A)]
        O={(0,0):N[(0,0)]}
        O[(1,0)]={(p,q):sum(R[p][s]*M1[(t,s)]*R[t][q] for s in r3 for t in r3) for p in r3 for q in r3}
        O[(0,1)]={(p,q):sum(M3[(p,t)]*R[t][q] for t in r3) for p in r3 for q in r3}
        O[(1,1)]={(p,q):sum(R[q][s]*M2[(p,s)] for s in r3) for p in r3 for q in r3}
        return O
    ok["natural"]&=cond(g(c,0,1,a,3),us[2])==pairg(cond(c,us[2]),a)
print(ok)
# gauge: for every cell, the sign patterns that change no number contain every even pattern on {v_i=1}
from functools import reduce
for n in(2,3,4):
    L=labs(n); H=[[v for v in L if par(f,v)] for f in L]
    lines=[{u,v,tuple(p^q for p,q in zip(u,v))} for u in L for v in L if u<v]
    print(n,"line flips change no number:",all(len(l&set(h))%2==0 for l in lines for h in H))
