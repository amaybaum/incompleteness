from fractions import Fraction as F
from itertools import product
import random
random.seed(5)
# ---- 1. second-order formula with a moving reading: 4*e_-a x e_b [(Z-L)^2](a x b) with Z=J x S + S' x J, no Y part
def pt(): m,n=random.randint(-5,5),random.randint(1,5); d=m*m+n*n; return (F(m*m-n*n,d),F(2*m*n,d))
def B(w): return [[0,w[0],w[1]],[w[0],0,0],[w[1],0,0]]
J=[[0,0,0],[0,0,-1],[0,1,0]];I=[[1,0,0],[0,1,0],[0,0,1]]
lin=lambda *t:[[sum(c*M[i][j] for c,M in t) for j in range(3)] for i in range(3)]
ap=lambda M,W,N:[[sum(M[i][k]*W[k][l]*N[j][l] for k in range(3) for l in range(3)) for j in range(3)] for i in range(3)]
dot=lambda u,v:u[0]*v[0]+u[1]*v[1]; Jv=lambda a:(-a[1],a[0]); bad=0
for _ in range(200):
    a,b=pt(),pt(); r=lambda:F(random.randint(-6,6),random.randint(1,4)); w=(r(),r());v=(r(),r());al,be,ga=r(),r(),r()
    S=lin((al,I),(1,B(w)),(ga,J));S1=lin((be,I),(1,B(v)))
    Z=lambda W:[[x+y for x,y in zip(p,q)] for p,q in zip(ap(J,W,S),ap(S1,W,J))]
    W=[[x*y for y in (1,)+b] for x in (1,)+a]; Q=Z(Z(W))
    ev=lambda s,t:sum(Q[i][j]*((1,s*a[0],s*a[1])[i])*((1,t*b[0],t*b[1])[j]) for i in range(3) for j in range(3))
    n=dot(w,Jv(b));m=dot(v,Jv(a))
    bad+= ev(-1,1)!=2*(al+dot(w,b))**2+n*n-(m+ga)**2; bad+= ev(1,-1)!=2*(be+dot(v,a))**2+m*m-(n+ga)**2; bad+= ev(-1,-1)!=(n+m+ga)**2
print("1. formula failures:",bad)
# ---- Pauli strings, letters 1,x,p,y ; product with phase i^k
mul={('1',c):(0,c) for c in '1xpy'}; mul.update({(c,'1'):(0,c) for c in '1xpy'}); mul.update({(c,c):(0,'1') for c in 'xpy'})
for a,b,c in (('x','y','p'),('y','p','x'),('p','x','y')): mul[(a,b)]=(1,c);mul[(b,a)]=(3,c)
def pm(s,t):
    k=0;o=''
    for a,b in zip(s,t): e,c=mul[(a,b)];k+=e;o+=c
    return k%4,o
def ad(g,s):   # (1/2i)[g,s] : signed string or None
    k,o=pm(g,s)
    return None if k%2==0 else ((1 if k==1 else -1),o)
# ---- 2. extra pair numbers k for contacts inside complex theory, local rotations y1,y2 always present
def rank_add(V,piv):
    V=dict(V)
    for p,r in piv:
        if V.get(p):
            c=V[p]
            for q,x in r.items(): V[q]=V.get(q,0)-c*x
    V={q:x for q,x in V.items() if x}
    if not V: return False
    p=min(V);c=V[p];piv.append((p,{q:x/c for q,x in V.items()})); return True
def adv(G,V):
    o={}
    for g,c in G.items():
        for s,d in V.items():
            t=ad(g,s)
            if t:o[t[1]]=o.get(t[1],0)+t[0]*c*d
    return {q:x for q,x in o.items() if x}
M=[a+b for a in '1xp' for b in '1xp']
def k_of(gens):
    G=[{'y1':F(1)},{'1y':F(1)}]+[{s:F(c) for s,c in g.items()} for g in gens]
    piv=[];st=[]
    for s in M:
        V={s:F(1)}; rank_add(V,piv); st.append(V)
    while st:
        V=st.pop()
        for g in G:
            U=adv(g,V)
            if U and rank_add(U,piv): st.append(U)
    return len(piv)-9
names={'yx':{'yx':1},'yy':{'yy':1},'xx':{'xx':1},'xx+pp':{'xx':1,'pp':1},'xx-pp':{'xx':1,'pp':-1},'yx,xy':None,'x(1+y)':{'x1':1,'xy':1},'xx+yy':{'xx':1,'yy':1},'Heis':{'xx':1,'pp':1,'yy':1},'yx+yy':{'yx':1,'yy':1},'2yy+xx+pp':{'xx':1,'pp':1,'yy':2}}
print("2. contact generator -> number k of further pair numbers:",{n:(k_of([g]) if g else k_of([{'yx':1},{'xy':1}])) for n,g in names.items()})
# ---- 3. three cells: sign freedom. quarter-turn laws are signed permutations of the 36 strings with an even number of y
S36=[''.join(t) for t in product('1xpy',repeat=3) if t.count('y')%2==0]
pairs=[(0,1),(1,2),(0,2)]
def gens(sig):
    out=[]
    for (i,j),s in zip(pairs,sig):
        for u,v in [('y','x'),('y','p'),('x','y'),('p','y')]:
            g=['1']*3;g[i]=u;g[j]=v;g=''.join(g); k=3-i-j
            D=lambda t:-1 if (s<0 and t[k]=='y' and t[j]=='y') else 1
            f={}
            for t in S36:
                a=ad(g,t); f[t]=(1,t) if a is None else (a[0]*D(t)*D(a[1]),a[1])
            out.append(f)
    for i in range(3):
        g=['1']*3;g[i]='y';g=''.join(g); f={}
        for t in S36:
            a=ad(g,t); f[t]=(1,t) if a is None else a
        out.append(f)
    return out
loc=[('x',1),('x',-1),('p',1),('p',-1)]
def vec(ab): 
    v={}
    for t in S36:
        x=1
        for c,(l,s) in zip(t,ab): x*= 1 if c=='1' else (s if c==l else 0)
        if x:v[t]=x
    return v
effs=[vec(e) for e in product(loc,repeat=3)]
def test(sig,cap=60000):
    G=gens(sig);st=frozenset(vec([('x',1)]*3).items());seen={st};Q=[(st,0)];lo=8;i=0
    while i<len(Q) and len(seen)<cap:
        V,d=Q[i];i+=1; D=dict(V)
        m=min(sum(e.get(t,0)*x for t,x in D.items()) for e in effs)
        if m<0: return F(m,8),d,len(seen)
        for f in G:
            U={}
            for t,x in V:
                s,o=f[t];U[o]=U.get(o,0)+s*x
            U=frozenset((o,x) for o,x in U.items() if x)
            if U not in seen: seen.add(U);Q.append((U,d+1))
    return "no negative probability",len(seen)
for sig in product((1,-1),repeat=3): print("3. signs",sig,test(sig))
