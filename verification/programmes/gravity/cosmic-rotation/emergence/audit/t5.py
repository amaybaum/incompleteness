from core import *
# does a small disturbance in the flat eight-level background 3 (or 4, or midpoint of larger q) spread for ever?
rng=np.random.default_rng(11)
N=161; c=N//2
def extent(X,base):
    m=np.argwhere(X!=base)-c
    if len(m)==0: return 0,0,0
    return int(np.abs(m).max()), int(np.abs(m).sum(1).max()), len(m)
for q,base in ((8,3),(8,4),(7,3),(20,10),(1000,500),(10**6,500000)):
  for r,amp in ((0,1),(0,2),(0,3),(1,1),(1,3),(2,1),(2,3)):
    out=[]
    for k in range(2):
        a=np.full((N,)*3,base);b=a.copy()
        sl=(slice(c-r,c+r+1),)*3
        for z in(a,b): z[sl]=(z[sl]+(rng.integers(-amp,amp+1,(2*r+1,)*3) if r else rng.choice([-amp,amp])))%q
        s=Sim(q,a,b,0); row=[]
        for t in (20,60,120,150):
            s.to(t); e=extent(s.b,base); row.append((t,)+e)
        out.append(row[-2:])
    print(q,base,'radius',r,'amp',amp,out,flush=True)
