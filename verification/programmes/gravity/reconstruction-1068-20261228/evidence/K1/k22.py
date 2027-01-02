import numpy as np
s=open('k21.py').read();exec(s[s.index("def nb"):s.index("def rep")])  # own helpers; G below
G=lambda s:(s+1)//3
m,var=meas(L);rng=np.random.default_rng(int(4242))
no=lambda r:rng.integers(-r,r+1,(L,)*3)
for nm,mk in(("oblique (1,1,0)",0),("general (1,2,1)",1)):
    q=(1,1,0) if not mk else (1,2,1);p=k*sum(a*b for a,b in zip(q,I));w=np.arccos(sum(np.cos(a*k) for a in q)/3)
    T=[];D=[];F=[]
    for _ in range(40):
        f=rng.uniform(0,6.28);x=np.rint(20*np.cos(p+f)).astype(int)+no(1);y=np.rint(20*np.cos(p+f+w)).astype(int)+no(1);a=[m(x,y)[2]];u=0
        for t in range(300):
            x,y=G(nb(x))-y,x
            if (t+1)%30==0:a.append(m(x,y)[2]);u+=30*var(x,y)
        T.append(a[-1]-a[0]);D+=list(np.diff(a));F.append(u)
    T,D=np.array(T),np.array(D);print(nm,"mean drift %.4f +- %.4f"%(T.mean(),T.std()/40**.5),"var total/formula %.2f"%(T.var(ddof=1)/np.mean(F)),"var of 30-tick steps/formula %.2f"%(D.var()*10/np.mean(F)),flush=True)
