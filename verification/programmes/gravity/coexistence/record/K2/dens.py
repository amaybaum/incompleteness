# random errors in the two start slices (density p per slice), raw rule, torus 48^3; share of cells of the half-lattices that differ from the clean run
import numpy as np,sys
L=48;x,y,z=np.indices((L,)*3)
P={'flat 0':lambda:0*x,'stripes':lambda:(x+y)%2,'sheets 3':lambda:((x%3==0)^(y%2==1)).astype(int),'tiles 3x3':lambda:((x%3==0)^(y%3==0)^True).astype(int)}
def step(p,c): 
    s=sum(np.roll(c,d,a) for a in range(3) for d in(1,-1)); return c,((s+1)//3-p)%2
for name,f in list(P.items())[int(sys.argv[1]):int(sys.argv[2])]:
    s=f().astype(np.int8); bg=lambda t:(s if name=='flat 0' else (s+(t//2)%2)%2)
    p,c=bg(0),bg(1); ok=True
    for t in range(2,10): p,c=step(p,c);ok&=np.array_equal(c,bg(t))
    row=[]
    for dens in(.0005,.002,.005,.01,.02):
        rng=np.random.default_rng(7);p,c=(bg(0)^(rng.random(s.shape)<dens)),(bg(1)^(rng.random(s.shape)<dens));r=[]
        for t in range(2,401):
            p,c=step(p,c)
            if t in(50,200,400): r.append(round(100*float((c!=bg(t)).mean()),2))
        row.append((dens,r))
    print(name,'solves',ok,row,flush=True)
