import re
src=open('ko.py').read(); pre=src[:src.index("for m in (1,2,3):")]; exec(pre)
print('total heat, dependence on box and start of the carries')
for L in (16,24):
  for m in (2,3):
    for st in ('zero','random'):
      s=(rng.integers(-6,7,(L,)*3),rng.integers(-6,7,(L,)*3),[(st=='random')*rng.integers(-1,2,(L,)*3) for _ in range(m)]);hist=[r/3 for r in s[2]];tot=0;T=400
      for t in range(T):
        *s,r=fwd(*s,m,0);hist=([r/3]+hist)[:m+1]
        if len(hist)==m+1: tot+=(sum((-1)**j*comb(m,j)*hist[j] for j in range(m+1))**2).mean()
      print(L,m,st,round(tot/T,4))
L=24;x=np.arange(L)
for q,TT in ((64,1500),(128,1500)):
  for m in (0,2):
   for st in ('zero','random'):
    A=q/8;f=2*np.pi/L;w0=np.arccos((2+np.cos(f))/3);sh=np.cos(f*x)[:,None,None]*np.ones((L,)*3)
    s=(np.rint(A*sh).astype(int),np.rint(A*np.cos(w0)*sh).astype(int),[(st=='random')*rng.integers(-1,2,(L,)*3) for _ in range(m)]);dead=0
    for t in range(1,TT+1):
        *s,_=fwd(*s,m,q)
        a=2*(s[0]*sh).mean();b=2*(s[1]*sh).mean();am=np.sqrt(max(0,a*a+b*b-2*np.cos(w0)*a*b))/np.sin(w0)
        if am<A/2: dead=t;break
    print(f'q={q} m={m} start carries {st}:', f'half gone at {dead}' if dead else f'alive at {TT}, {am/A:.2f}','rms',round(float(s[0].std()),1),flush=True)
