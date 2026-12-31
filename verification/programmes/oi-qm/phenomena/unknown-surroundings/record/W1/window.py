# stripes, independent start: in which window are arrivals at one column independent?
import subprocess,numpy as np,os
for RHO,n in((.001,8),(.00025,3)):
    T=int(.5/RHO); L=64; Z=(2*T+128+1023)//1024*1024; W=[(8,.02/RHO),(.02/RHO,.05/RHO),(.05/RHO,.1/RHO),(.1/RHO,.2/RHO),(.2/RHO,.3/RHO),(.4/RHO,.5/RHO)]
    r=[[] for _ in W]; ac=[[] for _ in W]; fh=[]
    for s in range(n):
        subprocess.run(['nice','-n','5','./sim','stripes','indep',str(RHO),str(T),str(L),str(Z),str(50+s),'9','rec_w.bin'],stdout=subprocess.DEVNULL)
        R=np.fromfile('rec_w.bin',np.uint8).reshape(T+1,4,L,L); os.remove('rec_w.bin')
        for i,(a,b) in enumerate(W):
            D=(R[int(a):int(b)]&1).astype(np.float32); m=D.mean(); q=D-m; v=(q*q).mean(); r[i].append(m/RHO); ac[i].append([(q[k:]*q[:len(q)-k]).mean()/v for k in (1,2,3,4,5,6,7)])
        X=(R>0); X=X|np.roll(X,-1,2)|np.roll(X,-2,2); X=X|np.roll(X,-1,3)|np.roll(X,-2,3); X=X[:,:,::4,::4].reshape(T+1,-1)
        fh.append([(~X[8:8+int(u/RHO)].any(0)).mean() for u in(.01,.02,.03,.05,.07,.1,.15)])
    E=lambda x:np.std(x,0,ddof=1)/n**.5
    for i,(a,b) in enumerate(W): print("rho %g window rho t %.3f-%.3f: rate/rho %.3f+-%.3f, autocorr lags 1..7 %s (se %.3f)"%(RHO,a*RHO,b*RHO,np.mean(r[i]),E(r[i])," ".join("%.3f"%x for x in np.mean(ac[i],0)),E(ac[i]).max()))
    f=np.mean(fh,0); print("  region 3x3x3 not hit from tick 8 for rho t=.01,.02,.03,.05,.07,.1,.15: "+" ".join("%.4f"%x for x in f)+"  -ln/(rho t): "+" ".join("%.1f"%(-np.log(x)/u) for x,u in zip(f,(.01,.02,.03,.05,.07,.1,.15))), "se",np.round(E(fh),4))
