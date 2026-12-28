import numpy as np
rng=np.random.default_rng(5); d=3
def one(q,M,T,S):
    tab=np.rint(M*(1-np.cos(2*np.pi*np.arange(q)/q))).astype(np.int64); sn=np.sin(2*np.pi*np.arange(q)/q)
    # step sin table: momentum measured with the exact sine (any table is at best this good up to 1/q)
    sg=np.sqrt(T/(2*d))*q/2/np.pi; a=b=0.;fx=0;C=q//2
    win=int(min(q//2-1,8*sg+8)); v=np.arange(C-win,C+win+1)
    for _ in range(S):
        x=C+np.rint(rng.normal(0,sg,2*d)).astype(int); h=tab[(v[:,None]-x)%q].sum(1); P=sn[(v[:,None]-x)%q].sum(1)
        w=np.exp(-(h-h.min())/(M*T)); w/=w.sum()
        o=np.lexsort((v,h)); hs=h[o]; st=np.flatnonzero(np.r_[True,hs[1:]!=hs[:-1]]); en=np.r_[st[1:],len(hs)]
        idx=np.arange(len(hs)); g=np.repeat(np.arange(len(st)),en-st); par=np.empty(len(hs),int); par[o]=o[st[g]+en[g]-1-idx]
        assert (h[par]==h).all() and (par[par]==np.arange(len(h))).all()
        a+=(w*(P[par]+P)**2).sum(); b+=(w*P**2).sum(); fx+=w[par==np.arange(len(h))].sum()
    return a/2/b,fx/S
for T in (0.1,0.4):
    pr=None
    for q in (256,512,1024,2048,4096,8192):
        best=min((one(q,M,T,60)+(M,) for M in [int(8*1.6**i) for i in range(int(np.log(q*q/8/4)/np.log(1.6)))]),key=lambda z:z[0])
        print('T',T,'q',q,'g_min %.4f fixed %.4f M %d'%best,'' if pr is None else 'local exponent %.2f'%np.log2(best[0]/pr)); pr=best[0]
