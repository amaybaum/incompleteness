import itertools, random
from w1 import nb,run
random.seed(2)
print("E2b seam far away, q=3 ring 25, quarter turn in ball radius r, act of r steps:")
S,ix,N=nb((25,)); c=12
for r in(1,2,3,5,8):
  for t in(r,r+1):
    g=0
    for _ in range(200):
      u=[random.randrange(3) for _ in range(25)];v=[random.randrange(3) for _ in range(25)]
      a,b=run(u,v,N,3,t);a=a[:];b=b[:]
      for k in range(c-r,c+r+1):
        s=1 if k%2==0 else -1; a[k],b[k]=s*b[k]%3,-s*a[k]%3
      a,b=run(a,b,N,3,t); z=(-1)**t; g+=(a[c],b[c])==(z*v[c]%3,-z*u[c]%3)
    print("  r",r,"t",t,"centre back",g,"of 200")
for L in(5,6):
  S,ix,N=nb((L,));g=n=0
  for w in itertools.product(range(3),repeat=L):
    for rep in range(3):
      u=list(w);v=[random.randrange(3) for _ in range(L)];s=[1 if k%2==0 else -1 for k in range(L)]
      a,b=run(u,v,N,3,3);a,b=run([s[k]*b[k]%3 for k in range(L)],[-s[k]*a[k]%3 for k in range(L)],N,3,3)
      g+=a==[-s[k]*v[k]%3 for k in range(L)] and b==[s[k]*u[k]%3 for k in range(L)];n+=1
  print("  whole ring",L,"back",g,"of",n)
print("E3b linear algebra: is note / u / v certain, i.e. free of unknown digits?")
def lin(Ls,q,t,which,helper):
    S,ix,N=nb(Ls);n=len(S);far=[]
    for k in range(len(Ls)):
        for e in(t,-t):
            s=[0]*len(Ls);s[k]=e%Ls[k];far.append(ix[tuple(s)])
    noisy={"note":False,"u":False,"v":False};coef={}
    def go(u,v,hp,catch=True):
        a,b=run(u,v,N,q,t);a=a[:];b=b[:];no=[]
        for f in far: no.append(a[f]);a[f]=0;b[f]=hp.get(f,0)
        a,b=run(a,b,N,q,t);return no[0],a[0],b[0]
    z=[0]*n
    for nm,(u,v) in {"u0":([1]+z[1:],z),"v0":(z,[1]+z[1:])}.items(): coef[nm]=go(u,v,{})
    for k in range(1,n):
        w=which if which!="mix" else random.choice("uv")
        if which=="none": break
        e=z[:];e[k]=1
        r=go(e,z,{}) if w=="v" else go(z,e,{})   # which = digit that is KNOWN
        for i,m in enumerate(noisy): noisy[m]|=r[i]!=0
    if helper:
        for f in far:
            r=go(z,z,{f:1})
            for i,m in enumerate(noisy): noisy[m]|=r[i]!=0
    return coef,noisy
for Ls,q,t in[((13,),2,2),((13,),3,3),((13,),5,4),((9,9),3,3),((7,7,7),2,2)]:
    for which in("none","u","v","mix","mix"):
        c,nz=lin(Ls,q,t,which,which!="none")
        cert=not(nz["note"] or nz["u"] or nz["v"])
        print(" ",Ls,"q",q,"t",t,"others known in",{"none":"BOTH digits"}.get(which,which),"| (note,u,v) of u0,v0:",c["u0"],c["v0"],"| spoilt:",[k for k in nz if nz[k]],"| copy kept and both back:",cert)
print("E5 switched contact, ALL CASES")
for q in(2,3):
  for cov in(0,1):
    for note in(0,1):
      cnt=dict(xS=0,pS=0,xR=0,pR=0,ps=0,note=0);n=0
      for xS,pS,pR,s,ps,pw,pw2,pN in itertools.product(range(q),repeat=8):
        xR=0;S0=(xS,pS,xR,pR,ps);A=[xS,pS,xR,pR,ps]
        def f(A,sg,pw):
          x,p,r,k,m=A
          x2=x;r2=(r+sg*s*x)%q;p2=(p-sg*s*k)%q;m2=(m-sg*x*k)%q
          if cov: m2=(m2-pw)%q
          return [x2,p2,r2,k,m2]
        A=f(A,1,pw)
        nt=0
        if note: nt=A[2];A[3]=(A[3]-pN)%q
        A=f(A,-1,pw2);n+=1
        for i,k in enumerate(("xS","pS","xR","pR","ps")): cnt[k]+=A[i]==S0[i]
        cnt["note"]+= bool(note) and nt==s*xS%q
      print("  q",q,"switch covered" if cov else "uncovered","| note kept" if note else "| no note","| back exactly, share:",{k:round(c/n,3) for k,c in cnt.items()},"cases",n)
