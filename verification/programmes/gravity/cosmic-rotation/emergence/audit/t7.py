from core import *
rng=np.random.default_rng(3); N=96
for q,base in ((8,3),(10**6,500000)):
  for p in (1e-3,3e-3,1e-2):
    a=np.full((N,)*3,base);b=a.copy()
    for z in(a,b): m=rng.random(z.shape)<p; z[m]+=rng.choice([-1,1],m.sum())
    s=Sim(q,a,b,0);row=[]
    for t in (25,50,100,150,200,300):
        s.to(t); d=s.b-base; row.append((t,round(float((abs(d)>=2).mean()),3),round(float(np.sqrt((d.astype(float)**2).mean())),2)))
    print(q,p,row,flush=True)
