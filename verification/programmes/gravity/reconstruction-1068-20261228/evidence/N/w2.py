import numpy as np
L=48;nb=lambda f:sum(np.roll(f,s,a) for a in range(3) for s in(1,-1));P=lambda f:.5*f+nb(f)/12
lo,hi=19,29;I=np.zeros((L,)*3,bool);I[lo:hi,lo:hi,lo:hi]=1
M=[(a,s,I&~np.roll(I,s,a)) for a in range(3) for s in(1,-1)]
J=lambda f:sum((f-np.roll(f,s,a))[m].sum() for a,s,m in M)/6
e=np.zeros((L,)*3);e[22,23,24]=6;e[25,25,22]=3;e[24,24,37]=5
r=np.random.default_rng(1)
for name,u,v in(("calm",e*0,e*0),("noisy",r.uniform(-1,1,e.shape),r.uniform(-1,1,e.shape))):
    o=[]
    for t in range(1,81):
        u,v=2*P(u)-v+e,u;o.append(J(u))
    o=np.array(o);print(name,[round(x,3) for x in o[[4,9,19,29,39,49,59,69,79]]],"mean",o[49:].mean(),"maxdev",abs(o[49:]-9).max())
def box(shape):
    pts=list(np.ndindex(*shape));ix={p:i for i,p in enumerate(pts)};n=len(pts);D=np.eye(n)*2*len(shape)
    for p in pts:
        for a in range(len(shape)):
            q=list(p);q[a]+=1;q=tuple(q)
            if q in ix:D[ix[p],ix[q]]=D[ix[q],ix[p]]=-1
    return pts,D
bad=0;tight=0
for sh in((6,),(10,),(14,),(3,4)):
    pts,D=box(sh);n=len(pts);G=np.linalg.inv(D);C=np.linalg.cholesky(G)
    S=((np.arange(2**n)[:,None]>>np.arange(n))&1).astype(float)
    for k in(.3,1.,2.):
        w=.5*k*k*np.einsum('ij,jk,ik->i',S,G,S,optimize=True);w=np.exp(w-w.max());w/=w.sum()
        x=S[r.choice(2**n,400,p=w)];phi=k*x@G+(r.normal(size=(400,n))@C.T)
        p=1/(1+np.exp(-k*phi));v=p*(1-p)
        for nm,B in(("all",np.ones(n)),("half",(np.arange(n)<n//2)*1.)):
            bound=B@D@B/k**2;y=v@B;m,se=y.mean(),y.std()/20
            bad+=m-4*se>bound;tight+=m-4*se>bound/4
            print(sh,k,nm,round(m,3),"+-",round(se,3),"bound",round(bound,3))
print("violations",bad,"control violations",tight)
