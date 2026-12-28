import numpy as np
for d,Nm in((1,256),(2,256),(3,96)):
    n=2*Nm+3; a=np.zeros((n,)*d,bool); b=a.copy(); b[(Nm+1,)*d]=1
    res=[]
    for t in range(1,Nm+1):
        c=a
        c=c.copy()
        for ax in range(d):
            u=[slice(None)]*d;v=u.copy();u[ax]=slice(1,None);v[ax]=slice(None,-1)
            c[tuple(u)]^=b[tuple(v)]; c[tuple(v)]^=b[tuple(u)]
        a,b=b,c
        res.append(int(a.sum()+b.sum()))
    print(d,'total sites in both slices, t=2^k-1,2^k,2^k+1:',[(t,res[t-1]) for k in range(1,9) for t in(2**k-1,2**k,2**k+1) if t<=Nm])
    print('  min,max over t in octaves',[(2**k,min(res[2**k-1:2**(k+1)-1]),max(res[2**k-1:2**(k+1)-1])) for k in range(8) if 2**(k+1)-1<=Nm])
