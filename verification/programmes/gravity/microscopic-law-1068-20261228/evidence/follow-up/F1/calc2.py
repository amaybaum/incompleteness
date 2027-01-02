import re,numpy as np,math
src=open('calc.py').read()
exec(src[:src.index('print("d=2 plain')]); exec(src[src.index('def jensen'):src.index('print("Jensen lower')])
print("1. plain, Jensen:",{(d,m):round(jensen(np.arange(-(m-1),m,2),np.ones(m),d),4) for d in (2,3) for m in (2,4)})
s=2.;v=np.arange(-9,10);w=np.exp(-v**2/(2*s*s));w/=w.sum()
a,b,c,d=np.meshgrid(v,v,v,v,indexing='ij');W=np.einsum('i,j,k,l->ijkl',w,w,w,w);Q2=((a+b-c-d)/2.)**2;odd=(a+b+c+d)%2==1
print("2. eta for exact sum of squares: %.4f"%(2*(W*Q2*odd).sum()/(W*Q2).sum()))
m=4;r=np.arange(m);A=np.stack(np.meshgrid(r,r,r,r,indexing='ij'),-1).reshape(-1,4)
q=A[:,0]+A[:,1]-A[:,2]-A[:,3];key=[(x.sum(),x[0]-x[1],x[2]-x[3]) for x in A]
g=defaultdict(list)
for i,k in enumerate(key): g[k].append(i)
for seed in range(3):
    R=np.random.default_rng(seed);T=np.arange(len(A))
    for k,l in g.items():
        l=list(R.permutation(l))
        while len(l)>1: i=l.pop();j=l.pop();T[i]=j;T[j]=i
    eta=((q+q[T])**2).sum()/(2*(q**2).sum())
    coin=(((q+q)**2).sum()+((q+q[T])**2).sum())/(4*(q**2).sum())
    print("3. eta %.4f, coin %.4f, 1+eta/2 %.4f"%(eta,coin,1+eta/2))
print("needed eta<= %.1e (a=1)"%(6*6.54e-28),"min states/number R=48: %.0f = %.1f bits"%((1/(24*48*6*6.54e-28))**.125,math.log2((1/(24*48*6*6.54e-28))**.125)))
print("sigma=1 (e states): eta >= %.1e, nu>= %.1e; kurtosis allowed %.1e"%(1/(24*48*math.e**8),1/(24*48*math.e**8)/6,(27*6*6.54e-28)**.5))
