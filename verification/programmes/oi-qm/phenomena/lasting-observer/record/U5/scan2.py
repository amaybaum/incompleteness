"""a region sends one mover up; k wrong cells wait at heights 4..12 within two columns.  Endless return into |z|<=3 at the end (T), with and without the mover."""
from fin import *
T=170; Z=2*T+30; zc=Z//2; c=3; rng=np.random.default_rng(3)
cells=[(s,x,y,z) for s in(0,1) for x in range(c-2,c+3) for y in range(c-2,c+3) for z in range(4,13) if (s+x+y+z)%2==1]
for k in(1,2,3,4,6):
    tot=[0,0,0]; ex=[]
    for rep in range(3):
        B=300; o=np.zeros((2*B,7,7,Z),np.int8); n=o.copy(); n[:B,c,c,zc]=1; o[:B,c,c,zc-1]=1; M=[]
        for i in range(B):
            m=[cells[j] for j in rng.choice(len(cells),k,replace=False)]; M.append(m)
            for s,x,y,z in m:
                (n if s else o)[i,x,y,z+zc]^=1; (n if s else o)[i+B,x,y,z+zc]^=1
        f=~classify(o,n,T,3); w,wo=f[:B],f[B:]; tot[0]+=int(w.sum()); tot[1]+=int(wo.sum()); tot[2]+=int((w&~wo).sum()); ex+=[M[i] for i in np.where(w&~wo)[0]]
    print("k",k,"of 900: endless hits with mover",tot[0],"without",tot[1],"only because of the mover",tot[2],ex[:2] if k<4 else "",flush=True)
