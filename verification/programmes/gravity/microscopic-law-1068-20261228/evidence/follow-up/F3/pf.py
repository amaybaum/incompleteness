from fit import *
def go(f,d,L,n,ev,tmax=None):
    y=series(f,d,L,n); t=np.arange(len(y))*ev
    if tmax: y=y[t<=tmax]; t=t[t<=tmax]
    k=2*pi*n/L; D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)] if d==3 else [(1,0),(0,1),(1,1)]
    G={}
    for j,v in [(j,v) for j,v in enumerate(D) for _ in (0,)]:
      for cp in (0,1):
        w0=acos(sum(cos(k*c) for c in v)/d)
        p,r=fit(y[:,cp,j:j+1],t,w0); K=k*sqrt(sum(v)); G.setdefault(sum(v),[]).append((p[0]/w0,p[1]/K**2*2,r,abs(y[0,cp,j])))
    for s in G: print(f, 'dir',s,'k=%.3f'%(k*sqrt(s)),' '.join('w/w0=%.4f nu=%.4f G=%.5f res=%.2f |A0|=%.3f;'%(a[0],a[1],a[1]*k*k*s/2,a[2],a[3]) for a in G[s]))
if __name__=='__main__':
    for n in (1,2,4):
        go(f'p2_0_{n}.bin',2,64,n,4); go(f'p2_1_{n}.bin',2,64,n,4,600)
    for n in (1,2): go(f'p3_0_{n}.bin',3,32,n,2)
