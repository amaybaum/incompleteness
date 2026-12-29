import itertools as I, math, random
w=lambda a,b,q=2:sum(a[2*i]*b[2*i+1]-a[2*i+1]*b[2*i] for i in range(len(a)//2))%q
V=list(I.product((0,1),repeat=4)); ad=lambda a,b:tuple((s+t)%2 for s,t in zip(a,b)); z=(0,)*4
Rs=[r for r in V if r!=z]
def opens(X):
    for r in Rs:
        for k in(0,1):
            P=[x for x in X if w(r,x)==k]
            if P and all(ad(P[0],x) in(z,r) for x in P): return True
    return False
res=[X for X in I.combinations(V,4) if not opens(X)]
lag=[X for X in res if ad(ad(X[0],X[1]),ad(X[2],X[3]))==z and all(w(ad(X[0],a),ad(X[0],b))==0 for a in X for b in X)]
print('a',len(res),len(lag))
def span_has(q,n,T,rng):
    idx=list(I.product(range(n),repeat=3)); 
    def act(T,A): return tuple(sum(T[n*n*i+n*j+k]*A[i][a]*A[j][b]*A[k][c] for i in range(n) for j in range(n) for k in range(n))%q for a,b,c in idx)
    gens=[]
    for i in range(n):
        for j in range(n):
            if i!=j:
                A=[[int(a==b) for b in range(n)] for a in range(n)];A[i][j]=1;gens.append(A)
        A=[[int(a==b) for b in range(n)] for a in range(n)];A[i][i]=q-1;gens.append(A)
    bas=[]
    def red(v):
        v=list(v)
        for pv,b in bas:
            if v[pv]: f=v[pv]; v=[(s-f*t)%q for s,t in zip(v,b)]
        return v
    todo=[T]
    while todo:
        t=todo.pop();v=red(t)
        if any(v):
            pv=next(i for i,s in enumerate(v) if s);iv=pow(v[pv],-1,q);bas.append((pv,[s*iv%q for s in v]));todo+= [act(t,A) for A in gens]
    S=[0]*n**3
    for a,b,c in((0,1,1),(1,0,1),(1,1,0)): S[n*n*a+n*b+c]=1
    return not any(red(S))
def sym(q,n,co): 
    ks=list(I.combinations_with_replacement(range(n),3));d=dict(zip(ks,co)); return tuple(d[tuple(sorted(t))] for t in I.product(range(n),repeat=3))
rng=random.Random(1)
for q,n in((3,2),(5,2)):
    r=[span_has(q,n,sym(q,n,c),rng) for c in I.product(range(q),repeat=4) if any(c)]; print('b',q,n,sum(r),len(r))
r=[span_has(3,3,sym(3,3,[rng.randrange(3) for _ in range(10)] if t else [0,0,0,0,1,0,0,0,0,0]),rng) for t in range(60)]; print('b n=3',sum(r),len(r))
U=list(I.product(range(3),repeat=4)); m=lambda v:tuple(s if i%2==0 else -s%3 for i,s in enumerate(v)); m1=lambda v:(-v[0]%3,)+v[1:]
print('c all cells: isotropic pairs broken',sum(w(a,b,3)==0 and w(m(a),m(b),3)!=0 for a in U for b in U),'one cell only (control)',sum(w(a,b,3)==0 and w(m1(a),m1(b),3)!=0 for a in U for b in U))
tp=5.391e-44
print('d 1 s',4*math.log2(1/tp),'10^',4*math.log10(1/tp),'age of world',4*math.log2(4.35e17/tp))
f=lambda b:1.923*(b*math.log(2))**(1/3)*math.log(b*math.log(2))**(2/3)/math.log(2)
print('number field sieve steps (log2):',{b:round(f(b)) for b in(2048,50000,100000,105000)})
