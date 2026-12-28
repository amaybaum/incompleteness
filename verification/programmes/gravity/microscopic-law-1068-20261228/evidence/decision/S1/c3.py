import numpy as np
def S(x):
    s=np.zeros_like(x)
    for i in range(x.ndim): s=s+np.roll(x,1,i)+np.roll(x,-1,i)
    return s
rng=np.random.default_rng(77);om=np.exp(2j*np.pi/3);rho=.003;pr={10:80,20:320,40:625}
for L in(128,256):
    r={t:[] for t in pr}
    for rep in range(24):
        nz=lambda:((rng.random((L,L))<rho)*rng.integers(0,3,(L,L))).astype(np.int16)
        a=nz();b=nz()
        for t in range(1,41):
            a,b=b,(S(b)-a)%3
            if t in r:r[t].append((om**b).mean().real)
    for t in r: print('L',L,'T',t,'mean %.4f se %.4f pred %.4f'%(np.mean(r[t]),np.std(r[t],ddof=1)/24**.5,(1-rho)**pr[t]))
def blk(N,q):
    o=[];m=0
    while q**m<=len(N):
        s=N[q**m-1:q**(m+1)-1];k=int(np.argmin(s));o.append((q**m+k,s[k]));m+=1
    return o
# U_t orbit; tau^T = U_{T-1} tau - U_{T-2}
for q,Tm in((3,242),(5,130)):
    L=2*Tm+9;c=Tm+4;U={-2:None};a=np.zeros((L,L),np.int16);b=a.copy();b[c,c]=1
    # keep window of last 5: Um2..Up1
    seq=[(-b)%q,a,b] # U_-2=-1,U_-1=0,U_0=1
    for _ in range(2): seq.append((S(seq[-1])-seq[-2])%q) # U_1,U_2
    N={k:[] for k in('d','1+t','1-t')};Y={k:[] for k in('1','dd','1+t','1-t')}
    for T in range(1,Tm+1):
        # seq = U_{T-3},U_{T-2},U_{T-1},U_T,U_{T+1}
        m3,m2,m1,u0,u1=seq
        # element tau^s=(U_{s-1}) tau -U_{s-2}
        t=lambda s:{1:(u0,m1),0:(m1,m2),-1:(m2,m3)}[s]
        cnt=lambda A,B,sg:int(np.count_nonzero(((A[0]+sg*B[0])%q)|((A[1]+sg*B[1])%q)))
        N['d'].append(cnt(t(1),t(-1),-1));N['1+t'].append(cnt(t(0),t(1),1));N['1-t'].append(cnt(t(0),t(1),-1))
        C0=(u0-m2)%q # C_T=U_T-U_{T-2}
        C1=(u1-m1)%q
        Y['1'].append(int(np.count_nonzero(C0)));Y['1+t'].append(int(np.count_nonzero((C0+C1)%q)));Y['1-t'].append(int(np.count_nonzero((C0-C1)%q)))
        # delta*(tau^T - tau^-T)=C_{T+1}-C_{T-1}
        Y['dd'].append(int(np.count_nonzero((u1-m1-m1+m3)%q)))
        seq=seq[1:]+[(S(seq[-1])-seq[-2])%q]
    for k in N: print('q',q,'full a=',k,blk(N[k],q))
    for k in Y: print('q',q,'fixed-slice',k,blk(Y[k],q))
