import numpy as np, itertools as it
r=np.random.default_rng(2); C=lambda q:np.cos(q).mean(-1); W=lambda q:np.arccos(np.clip(C(q),-1,1))
def quart(d,N,scale):
    out=[]
    while len(out)<N:
        q1,q2,u=r.uniform(-1,1,(3,d))*scale; s=r.choice([1,-1],4); s[0]=1
        if abs(s.sum())==4: continue
        def F(l):
            q=np.stack([q1,q2,u*l*1.0,-(q1+q2+u*l)]); return q,s*W(q),np.sin((s*W(q)).sum()/2)
        ls=np.linspace(-2,2,17); v=[F(l)[2] for l in ls]
        for a,b,va,vb in zip(ls,ls[1:],v,v[1:]):
            if va*vb<0:
                for _ in range(52):
                    m=(a+b)/2; vm=F(m)[2]
                    if va*vm<=0: b=m
                    else: a,va=m,vm
                q,w,f=F((a+b)/2)
                if abs(f)<1e-13 and abs(np.sin(w)).min()>1e-2*scale: out.append((q,w))
                break
    return out
def V(q,full=1):
    c=C(q); o=[]
    for i in range(4):
        a,b,e=[j for j in range(4) if j!=i]
        o.append(c[i]-c[a]*C(q[b]+q[e])-c[b]*C(q[a]+q[e])-c[e]*C(q[a]+q[b])+2*full*c[a]*c[b]*c[e])
    return np.array(o)
rel=lambda t:abs(t.sum())/abs(t).sum()
for d in (2,3):
  for sc in (np.pi,.5,.1,.03):
    Qs=quart(d,40,sc); E=[];B=[];M=[]
    for q,w in Qs:
        v=V(q); E.append(rel(np.sin(w)*v)); B.append(rel(np.sin(w)*V(q,0))); M.append(rel(np.sin(q[:,0])*v))
    print('d',d,'scale %.2f'%sc,'median: energy %.1e  wrong V %.1e  momentum %.2f (max energy %.1e)'%(np.median(E),np.median(B),np.median(M),max(E)))
for d,R in ((2,2),(3,1)):
    A=[a for a in it.product(range(-R,R+1),repeat=d) if a>tuple([0]*d)]; Qs=quart(d,160,np.pi)
    A=np.array(A).T
    odd=np.array([(np.sin(q @ A)*V(q)[:,None]).sum(0)/abs(V(q)).sum() for q,w in Qs])
    ev=np.array([((np.c_[np.ones(4),np.cos(q @ A)])*(V(q)/np.sin(w))[:,None]).sum(0)/abs(V(q)/np.sin(w)).sum() for q,w in Qs])
    for nm,m in (('odd',odd),('even',ev)):
        s=np.linalg.svd(m,compute_uv=0); print('d',d,'range',R,nm,'functions',m.shape[1],'smallest singular/largest',s[-3:]/s[0])
# rational long-wave example, d=2, scaled: w = |q| (unit speed)
k=[(1,1,0),(1,0,1),(-5/3,-1,-4/3),(-1/3,0,1/3)]; k=np.array(k); print('sum',k.sum(0),'null',(k[:,0]**2-(k[:,1:]**2).sum(1)).round(12))
t=0
for a,b in ((0,1),(0,2),(1,2)):
    s=k[a]+k[b]; t=t+((s[1:]**2).sum()-s[0]**2)*s[1:]/s[0]
print('sum M Q/Omega',t)
