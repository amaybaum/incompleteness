import random, itertools as I
from fractions import Fraction as F
sg=lambda v:1-2*(v%2)
random.seed(2)
# P5 again, hill climbing on everything
ex=ex8=big=0; mr=9; mx=0
for _ in range(1500):
    n=random.choice((4,6,8))
    R=lambda:[random.randrange(2) for _ in range(n)]
    st=[R(),R(),R(),R()]; g=[random.sample(range(n),n) for _ in(0,1)]
    def sc(st,g): return sum(sg(st[a][z]^st[2+b][g[a][z]])*(-1 if a&b else 1) for z in range(n) for a in(0,1) for b in(0,1))
    cur=sc(st,g)
    for _t in range(random.choice((40,80,200))):
        s2=[x[:] for x in st]; g2=[x[:] for x in g]
        if random.random()<.5: s2[random.randrange(4)][random.randrange(n)]^=1
        else:
            p=g2[random.randrange(2)]; i,j=random.sample(range(n),2); p[i],p[j]=p[j],p[i]
        c=sc(s2,g2)
        if c>=cur: st,g,cur=s2,g2,c
    S=F(cur,n)
    if S<=2: continue
    big+=1; mx=max(mx,S); q=st[2:]; m=0; su=0
    for b in(0,1):
        T=list(range(n))
        for v in(0,1):
            c=[z for z in range(n) if q[b][z]==v]; c2=c[:]; random.shuffle(c2)
            for x,y in zip(c,c2): T[x]=y
        for a in(0,1):
            mm=F(sum((q[b][g[a][z]]!=q[b][z])+(q[b][g[a][T[z]]]!=q[b][z]) for z in range(n)),2*n); m=max(m,mm)
    bd=(S-2)/16; ex+=m<bd; ex8+=m<8*bd; mr=min(mr,m/bd)
print("P5 S>2:",big,"largest S",mx,"exceptions",ex,"control factor 1:",ex8,"smallest ratio",mr)
# P6: X=Z2^3; g reversible for A; B questions = linear forms, kick T_b keeps q_b (xor by v_b with q_b.v_b=0, or controlled)
X=list(range(8)); par=lambda x:bin(x).count("1")%2
def reduce_add(basis,v):
    v=v[:]
    for p,b in basis:
        if v[p]: f=v[p]; v=[x-f*y for x,y in zip(v,b)]
    for p,x in enumerate(v):
        if x: basis.append((p,[y/x for y in v])); return True
    return False
def closure(v0,maps):
    B=[]; todo=[v0]; out=[]
    while todo:
        v=todo.pop()
        if reduce_add(B,v): out.append(v); todo+= [m(v) for m in maps]
    return out
agree=dis=ns=0
for _ in range(1500):
    k,v=random.randrange(8),random.randrange(8)
    A=[x^(v if par(x&k) else 0) if par(k&v)==0 else x^v for x in X]
    qs=[]
    for _b in (0,1):
        f=random.randrange(1,8); u=random.choice([w for w in X if par(w&f)==0]); h=random.randrange(8)
        cond=random.random()<.5 and par(h&u)==0
        qs.append((f,[x^(u if (not cond or par(x&h)) else 0) for x in X]))
    mu=random.choice([[F(1,8)]*8,[F(1-par(x&5),4) for x in X],[F(int(x in(0,7)),2) for x in X],[F(int(x<4),4) for x in X]])
    def push(p,w,sel=None):
        r=[F(0)]*8
        for x in X:
            if sel is None or par(x&sel[0])==sel[1]: r[p[x]]+=w[x]
        return r
    def pull(p,l,sel): return [l[p[x]] if par(x&sel[0])==sel[1] else F(0) for x in X]
    W=closure(mu,[lambda w:push(A,w)]+[(lambda w,f=f,T=T,y=y:push(T,w,(f,y))) for f,T in qs for y in(0,1)])
    N=closure([F(1)]*8,[(lambda l,f=f,T=T,y=y:pull(T,l,(f,y))) for f,T in qs for y in(0,1)])
    t1=all(sum(l[x]*(d) for x,d in enumerate([a-b for a,b in zip(push(A,w),w)]))==0 for w in W for l in N)
    # brute: B words up to 4, A acts 0/1 times in every gap
    def res(word,acts):
        out={}
        def rec(i,w,tr):
            if sum(w)==0: return
            if acts[i]: w=push(A,w)
            if i==len(word): out[tr]=sum(w); return
            f,T=qs[word[i]]
            for y in(0,1): rec(i+1,push(T,w,(f,y)),tr+(y,))
        rec(0,mu,()); return out
    t2=True
    for L in(1,2,3,4):
        for word in I.product((0,1),repeat=L):
            ref=res(word,(0,)*(L+1))
            if any(res(word,ac+(0,))!=ref for ac in I.product((0,1),repeat=L)): t2=False;break
        if not t2: break
    agree+=t1==t2; dis+=t1!=t2; ns+=t1
print("P6 agree",agree,"disagree",dis,"no-signal worlds",ns)
