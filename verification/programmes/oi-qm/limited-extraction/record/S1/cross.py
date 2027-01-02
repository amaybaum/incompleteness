import itertools,random,math
from collections import Counter
def congr(M,W,vis,f,maps=()):
    a={m:vis[m] for m in M}; b={w:0 for w in W}
    while True:
        na={m:(a[m],tuple((a[f[m,w][0]],b[f[m,w][1]]) for w in W),tuple(a[g[m]] for g in maps)) for m in M}
        nb={w:(b[w],tuple((a[f[m,w][0]],b[f[m,w][1]]) for m in M)) for w in W}
        ia={v:i for i,v in enumerate(dict.fromkeys(na.values()))}; ib={v:i for i,v in enumerate(dict.fromkeys(nb.values()))}
        na={m:ia[na[m]] for m in M}; nb={w:ib[nb[w]] for w in W}
        if len(ia)==len(set(a.values())) and len(ib)==len(set(b.values())): return na,nb
        a,b=na,nb
def viol(M,W,f,a,b):
    c={}
    for m in M:
        for w in W:
            o=(a[f[m,w][0]],b[f[m,w][1]]); c.setdefault(o,set()).add((a[m],b[w]))
    return sum(len(v)>1 for v in c.values())
M=range(3);W=range(2);P=[(m,w) for m in M for w in W];vis=[0,0,1]
bad=[0,0];n=[0,0];nontriv=0
for im in itertools.product(P,repeat=6):
    f=dict(zip(P,im));one=len(set(im))==6
    a,b=congr(M,W,vis,f);v=viol(M,W,f,a,b)>0
    n[one]+=1;bad[one]+=v
    nontriv+= one and len(set(b.values()))==2
print('P1 one-to-one rules',n[1],'violations',bad[1],'(tokens told apart in',nontriv,') | other rules',n[0],'violations',bad[0])
def wind(k,inert):
    D=2;Xs=list(itertools.product(range(D),repeat=k));Hs=list(itertools.product(range(D),repeat=k-1))
    M=[(s,R,c,X) for s in range(k) for R in(0,1) for c in range(D) for X in Xs]
    W=[(t,h) for t in((0,1) if inert else (0,)) for h in Hs];f={}
    for m in M:
        for w in W:
            s,R,c,X=m;t,h=w
            if R and t==0:
                r=[i for i in range(k) if i!=s];Y=list(X)
                for i,x in zip(r,h):Y[i]=x
                f[m,w]=((s,R,(c+X[s])%D,tuple(Y)),(1 if inert else 0,tuple(X[i] for i in r)))
            else:f[m,w]=(m,w)
    g=[{m:((m[0]+1)%k,)+m[1:] for m in M},{m:(m[0],1-m[1])+m[2:] for m in M}]
    a,b=congr(M,W,{m:m[:3] for m in M},f,g)
    return dict(one=len(set(f.values()))==len(f),viol=viol(M,W,f,a,b),classes={t:len({b[w] for w in W if w[0]==t}) for t in {w[0] for w in W}},tokens=len(Hs),matter=(len(set(a.values())),len(M)))
for k in(2,3):print('P1 wind k',k,wind(k,False));print('   control inert waste',wind(k,True))
def H(c):
    t=sum(c.values());return -sum(v/t*math.log(v/t,3) for v in c.values())
def info(sh,hold,part):
    S=[(x,p,sh(x,p,r,s,u)) for x,p,r,s,u in itertools.product(range(3),repeat=5)]
    V=[tuple(q[2][h] for h in hold) for q in S];U=[tuple(q[i] for i in part) for q in S]
    return round(H(Counter(V))+H(Counter(U))-H(Counter(zip(V,U))),6)
A=lambda x,p,r,s,u:((r,s),((x+r)%3,(2*p+s)%3),((2*x+r)%3,(p+s)%3))
B=lambda x,p,r,s,u:((x,s),(x,u),(x,(p-s-u)%3))
for nm,sh in(('shares',A),('plain copy',B)):
    print('P2',nm,{h:(info(sh,h,(0,)),info(sh,h,(1,)),info(sh,h,(0,1))) for z in(1,2,3) for h in itertools.combinations(range(3),z)})
def add(st,y,fac,sg,q):  # x_y += sg*prod(values) ; fac: list of (cell, half); kick on the conjugate half
    v=sg
    for c,h in fac:v*=st[c][h]
    py=st[y][1];new={}
    for i,(c,h) in enumerate(fac):
        d=sg
        for j,(c2,h2) in enumerate(fac):
            if j!=i:d*=st[c2][h2]
        new.setdefault((c,1-h),0);new[c,1-h]+= (-1 if h==0 else 1)*d*py
    st[y][0]=(st[y][0]+v)%q
    for (c,h),d in new.items():st[c][h]=(st[c][h]+d)%q
for q in(2,4):
    res=Counter()
    for x,p,pz,py in itertools.product(range(q),repeat=4):
        st={'x':[x,p],'z':[0,pz],'y':[0,py]}
        add(st,'z',[('x',0)],1,q);add(st,'y',[('x',0),('z',0)],1,q);add(st,'z',[('x',0)],-1,q)
        res[(st['y'][0]==x,st['y'][0]==x%2,st['x']==[x,p],st['x'][1]%2==p%2,st['z'][0]==0)]+=1
    print('P3 4a mod',q,'(y=x, y=coarse x, carrier untouched, coarse p untouched, helper x back):',dict(res))
def run(renew,N=20000):
    R=random.Random(1);r=lambda:R.randrange(4);err=0;M=[0,r()];g=[1,r()]
    for _ in range(N):
        C1=[r(),r()];C2=[r(),r()];c1=C1[0];c2=C2[:];F1=[0,r()];F2=[0,r()];T=[1,r()];E=[1,r()];Z=[1,r()]
        st=dict(M=M,g=g,A=C1,B=C2,F=F1,G=F2,R=T,E=E,Z=Z)
        add(st,'M',[('g',0),('R',0),('A',0),('A',0)],1,4)
        add(st,'F',[('g',0),('E',0),('B',0)],1,4);add(st,'F',[('g',0),('E',0),('M',0),('M',0),('B',0)],-1,4)
        add(st,'F',[('g',0),('E',0),('M',0),('M',0),('B',1)],1,4)
        if F1[0]!=c2[c1%2]:err+=1
        if renew:
            for y,o,sg in(('M','G',1),('G','M',-1),('M','G',1)):add(st,y,[('g',0),('Z',0),(o,0)],sg,4)
            if M[0]!=0 or g[0]!=1:err+=1
    return err
print('P3 machine, 20000 runs in a row, errors:',run(True),'| control without renewal:',run(False))
