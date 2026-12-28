from fit import *; import glob,re,sys
D3=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]; D2=[(1,0),(0,1),(1,1)]
def cls(pre,d,L,T,n,ev,s,tmax=None):
    fs=sorted(glob.glob(f'{pre}_{L}_{T}_{n}_*.bin')); D=D3 if d==3 else D2; k=2*pi*n/L
    cols=[];
    for f in fs:
        y=series(f,d,L,n); J=[j for j,v in enumerate(D) if sum(v)==s]
        cols+= [y[:,c,j] for c in (0,1) for j in J]
    Y=np.stack(cols,1); t=np.arange(len(Y))*ev
    if tmax: Y=Y[t<=tmax]; t=t[t<=tmax]
    v=next(v for v in D if sum(v)==s); w0=acos(sum(cos(k*c) for c in v)/d)
    # normalise columns
    p,r=fit(Y,t,w0); h=np.random.default_rng(0); G=[]
    m=Y.shape[1]; g=[np.arange(m)[i::4] for i in range(4)] if m>=4 else [np.arange(1),np.arange(1,2)]
    for i in g:
        q,_=fit(Y[:,i],t,w0); G.append((q[0],q[1]))
    G=np.array(G); e=G.std(0,ddof=1)/sqrt(len(g)); K=k*sqrt(s)
    print(f'{pre} d={d} L={L} T={T} n={n} dir={s} |k|={K:.3f} w/w0={p[0]/w0:.4f}({e[0]/w0:.4f}) Gamma={p[1]:.6f}({e[1]:.6f}) nu={2*p[1]/K**2:.4f}({2*e[1]/K**2:.4f}) res={r:.2f} cols={m}')
    return K,p[1],e[1]
if len(sys.argv)>1 and sys.argv[1]=='5':
    for n in (1,2,4):
        for s in (1,2,3): cls('a',3,32,'0.5',n,8 if n==1 else 4,s)
    sys.exit()
if __name__=='__main__':
    if sys.argv[1]=='3':
        for T in ('1.0','1.5'):
            for L,N in ((64,(1,2,4)),(32,(1,2))):
                for n in N:
                    for s in (1,2,3): cls('a',3,L,T,n,8 if (L==64 and n==1) else 4,s)
        for L,N in ((64,(1,2,4)),(32,(1,2))):
            for n in N:
                for s in (1,2,3): cls('c',3,L,'1.0',n,1,s,50)
    else:
        for T in ('0.4','0.6'):
            for L,N,ev in ((128,(1,2,4,8),8),(256,(4,8,16),4)):
                for n in N:
                    for s in (1,2): cls('b',2,L,T,n,ev,s)
