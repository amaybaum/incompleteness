import numpy as np, random
rng=random.Random(5)
Lx,Ly,T=141,81,24
def C(K): 
    r=np.zeros_like(K); r[2:-2,2:-2]=K[3:-1,2:-2]+K[1:-3,2:-2]-K[2:-2,4:]-K[2:-2,:-4]; return r
def solve(e):
    K=np.zeros((Lx,Ly),int)
    for y in range(2,Ly-2):
        r=np.zeros(Lx,int); r[1:-1]=K[2:,y]+K[:-2,y]; K[:,y+2]=r-K[:,y-2]-e[:,y]
    return K
def move(n): # Ap,Am,Bp,Bm
    a,b,c,d=n; return [np.roll(a,1,0),np.roll(b,-1,0),np.roll(c,2,1),np.roll(d,-2,1)]
def back(n): 
    a,b,c,d=n; return [np.roll(a,-1,0),np.roll(b,1,0),np.roll(c,-2,1),np.roll(d,2,1)]
def coll(n,K):
    a,b,c,d=[x.copy() for x in n]; ev=(K%2==0)
    f=ev&(a+b==2)&(c+d==0); g=ev&(c+d==2)&(a+b==0)
    a[f]=b[f]=0;c[f]=d[f]=1; c[g]=d[g]=0;a[g]=b[g]=1
    return [a,b,c,d],int(f.sum()),int(g.sum())
def sim(pulse):
    global rng; rng=random.Random(5); tot=[0,0];bad0=bad1=0;mx=0;last=-1
    for trial in range(12):
        n=[np.zeros((Lx,Ly),int) for _ in range(4)]
        for i in range(44):
            k=rng.randrange(4);n[k][rng.randrange(62,79),rng.randrange(30,51)]=1
        e=sum(n);K=solve(e)
        # previous tick: take particles moved back without contact
        p=back(n);Km=solve(sum(p))
        if pulse: K[68,40]+=1; Km[67,40]+=1      # right-moving violation
        for t in range(T):
            e=sum(n);x0,x1,y0,y1=55,86,25,56
            m=np.zeros((Lx,Ly),int);m[x0:x1,y0:y1]=1
            X,Y=np.meshgrid(np.arange(Lx),np.arange(Ly),indexing='ij')
            for f in(np.ones_like(X),X,Y):
                w=C(f*m); inner=np.abs(w[x0+1:x1-1,y0+2:y1-2]).max(); assert inner==0
                ok=(w*K).sum()==(f*m*e).sum()
                if not ok: bad0+=1; last=max(last,t)
                bad1+=1
            mx=max(mx,abs(K).max())
            eB=n[2]+n[3];n2,u,v=coll(n,K);tot[0]+=u;tot[1]+=v
            s=(eB+n2[2]+n2[3]); assert (s%2==0).all() ; s//=2
            Kn=np.zeros_like(K);Kn[1:-1]=K[2:]+K[:-2];Kn=Kn-Km-s
            # reversibility of the contact: same K, apply again
            nb,_,_=coll(n2,K); assert all((x==y).all() for x,y in zip(nb,n))
            Km,K=K,Kn;n=move(n2)
    print("violation" if pulse else "kept class","wrong readings",bad0,"of",bad1,"last wrong tick",last,"contacts",tot,"max|K|",mx)
sim(0);sim(1)
