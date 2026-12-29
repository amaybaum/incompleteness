import itertools, random
random.seed(1)
def nb(Ls):
    sites=list(itertools.product(*[range(L) for L in Ls])); ix={s:i for i,s in enumerate(sites)}
    N=[]
    for s in sites:
        l=[]
        for d in range(len(Ls)):
            for e in(1,-1):
                t=list(s); t[d]=(t[d]+e)%Ls[d]; l.append(ix[tuple(t)])
        N.append(l)
    return sites,ix,N
def step(u,v,N,q): return [(sum(u[j] for j in N[i])-v[i])%q for i in range(len(u))],u
def run(u,v,N,q,t):
    for _ in range(t): u,v=step(u,v,N,q)
    return u,v
def dep(u,v,q):  # OI SM110 ring: right neighbour i+2 if x_{i+1}=0
    L=len(u); return [(u[i-1]+(u[(i+2)%L] if u[(i+1)%L]==0 else u[(i+1)%L])-v[i])%q for i in range(L)],u
print("E1 effect independent of background")
for Ls,q,full in [((5,),2,1),((4,),3,1),((7,),3,0),((5,5),3,0),((5,5,5),2,0)]:
    S,ix,N=nb(Ls); n=len(S); bad=0;cnt=0;badc=0
    T=[t for t in range(1,5)]
    z=[0]*n; o=z[:]; o[0]=1
    ref={t:run(o,z,N,q,t) for t in T}
    it=itertools.product(range(q),repeat=2*n) if full else ([random.randrange(q) for _ in range(2*n)] for _ in range(200))
    refc=None
    for w in it:
        u=list(w[:n]);v=list(w[n:]);u2=u[:];u2[0]=(u2[0]+1)%q
        a,b=u,v;c,d=u2,v
        for t in T:
            a,b=step(a,b,N,q);c,d=step(c,d,N,q);cnt+=1
            if [(x-y)%q for x,y in zip(c,a)]!=ref[t][0]: bad+=1
        if len(Ls)==1:
            a,b=dep(u,v,q);c,d=dep(u2,v,q); D=tuple((x-y)%q for x,y in zip(c,a))
            if refc is None: refc=D
            badc+= D!=refc
    print(Ls,q,"ALL" if full else "200 samples","cases",cnt,"exceptions",bad,"| control state-dependent ring exceptions",badc if len(Ls)==1 else "-")
S,ix,N=nb((41,));o=[0]*41;o[0]=1
print(" tip d=1..: ",[run(o,[0]*41,N,5,t)[0][t] for t in range(1,20)])
S,ix,N=nb((17,17));o=[0]*289;o[0]=1
print(" tip d=2 : ",[run(o,[0]*289,N,3,t)[0][ix[(t,0)]] for t in range(1,8)])
print("E2 turning a ball back")
for q in(2,3,5):
  for L in(24,25):
    S,ix,N=nb((L,)); 
    for name in("exchange","quarter"):
      row=[]
      for r in range(0,8):
        best=0
        for t in range(1,11):
          ok=True
          for _ in range(40):
            u=[random.randrange(q) for _ in range(L)];v=[random.randrange(q) for _ in range(L)]
            a,b=run(u,v,N,q,t);a=a[:];b=b[:]
            for i in range(-r,r+1):
              k=i%L
              if name=="exchange": a[k],b[k]=b[k],a[k]
              else:
                s=1 if k%2==0 else -1
                a[k],b[k]=(s*b[k])%q,(-s*a[k])%q
            a,b=run(a,b,N,q,t)
            # expected centre: (v,u) resp. quarter turn
            e=(v[0],u[0]) if name=="exchange" else (v[0]%q,(-u[0])%q)
            if t%2 and name=="quarter": pass
            if (a[0],b[0])!=e and (a[0],b[0])!=((-e[0])%q,(-e[1])%q): ok=False;break
          if ok: best=t
          else: break
        row.append(best)
      print("q",q,"ring",L,name,"radius 0..7 -> longest act undone:",row)
print("  whole odd ring 5, q=3, t=3, quarter turn everywhere:",end=" ")
for L in(5,6):
    S,ix,N=nb((L,));g=0;c=0
    for w in itertools.product(range(3),repeat=L) :
        u=list(w);v=[random.randrange(3) for _ in range(L)]
        a,b=run(u,v,N,3,3);a2=[(1 if k%2==0 else -1)*b[k]%3 for k in range(L)];b2=[(-1 if k%2==0 else 1)*a[k]%3 for k in range(L)]
        a,b=run(a2,b2,N,3,3);s=[1 if k%2==0 else -1 for k in range(L)]
        g+= a==[s[k]*v[k]%3 for k in range(L)] and b==[-s[k]*u[k]%3 for k in range(L)];c+=1
    print("ring",L,"back",g,"of",c,end="; ")
print()
print("E3 catching the wave at distance t=q^k")
for Ls,q,t in [((13,),2,2),((13,),3,3),((13,),2,4),((9,9),2,2),((9,9),3,3),((9,9,9),2,2),((9,9,9),3,3),((13,),3,2),((9,9),3,2),((13,),5,4)]:
    S,ix,N=nb(Ls);n=len(S);d=len(Ls)
    far=[]
    for k in range(d):
        for e in(t,-t):
            s=[0]*d;s[k]=e%Ls[k];far.append(ix[tuple(s)])
    for H in("both known","half known","no catch"):
        U=V=NOTE=C=0
        for u0 in range(q):
          for v0 in range(q):
            for rep in range(8 if H=="half known" else 1):
              u=[0]*n;v=[0]*n;u[0]=u0;v[0]=v0
              a,b=run(u,v,N,q,t);a=a[:];b=b[:];notes=[]
              if H!="no catch":
                for f in far:
                  notes.append(a[f]);a[f]=0;b[f]=0 if H=="both known" else random.randrange(q)
              a,b=run(a,b,N,q,t)
              U+=a[0]==(-u0)%q; V+=run([0]*0,[0]*0,[],q,0)==([],[]) and b[0]==(-v0)%q
              NOTE+=bool(notes) and all(x==u0 for x in notes);C+=1
        print(Ls,"q",q,"t",t,"caught",len(far),H,": u back",U,"v back",V,"note=u",NOTE,"of",C)
