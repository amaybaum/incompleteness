import sys;sys.argv=["x","none"];exec(open("small.py").read())
N=6;P=make("LIN",N);p=np.full(2**N,2.0**-N)
for t in range(8):
    p=p.reshape(-1,2);p[:,0]+=p[:,1];p[:,1]=0;p=p.reshape(-1);q=np.zeros_like(p);q[P]=p;p=q
    nz=p[p>0];print(t,len(nz),-(nz*np.log2(nz)).sum(),max(p[0::2].sum(),p[1::2].sum()))
