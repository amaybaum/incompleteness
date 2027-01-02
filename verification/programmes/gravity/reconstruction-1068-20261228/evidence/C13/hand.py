import numpy as np
rng=np.random.default_rng(4);N=6;sh=(N,)*3
def step(a,straight=False):
    b=a.sum(-1,keepdims=True)/3-a; c=np.empty_like(a)
    for i in range(6): c[...,i if straight else i^1]=np.roll(b[...,i],1 if i%2==0 else -1,i//2)
    return c
S=lambda v:sum(np.roll(v,s,x) for x in range(3) for s in(1,-1))
for st in(False,True):
    a=rng.normal(size=sh+(6,));v=[a.sum(-1)/3]
    far=sum(np.roll(a[...,i^1],-1 if i%2==0 else 1,i//2) for i in range(6))/3
    for _ in range(3): a=step(a,st);v.append(a.sum(-1)/3)
    print("straight" if st else "across link","law error",abs(v[2]-S(v[1])/3+v[0]).max(),"past = far-end sum/3:",abs(v[1]-S(v[0])/3+far).max())
# sum a^2 per wave number against OI energy y^2+p^2-(1/3) p S y
for _ in range(3):
    k=rng.uniform(-3,3,3);s=2*np.cos(k).sum();y,p=rng.normal(size=2)+1j*rng.normal(size=2)
    e=np.array([np.exp(1j*k[i//2]*(1 if i%2==0 else -1)) for i in range(6)])
    A=np.array([np.ones(6),0*e]);A=np.zeros((2,6),complex);A[0]=1/3
    for i in range(6): A[1,i^1]=e[i]/3
    a=np.linalg.pinv(A)@np.array([y,p]); E=(abs(y)**2+abs(p)**2-(s/3)*(p.conjugate()*y).real)
    print("sum a^2 %.6f   1.5 E/sin^2 w %.6f"%((abs(a)**2).sum(),1.5*E/(1-(s/6)**2)))
