# four families of unknown start on stripes, equal mean density; records at fixed sites and fixed 3x3x3 regions
import subprocess,numpy as np,os,sys
RHO=float(sys.argv[1]) if len(sys.argv)>1 else .001; T=int(.6/RHO); L=64; Z=(2*T+128+1023)//1024*1024; n=4
fams=[('indep',0),('pairs',0),('clumps',0),('columns',.1),('word',64),('word',256),('lattice',round(1/(32*RHO))),('decay',.5),('decay',1.5)]
h=lambda p:0 if p<=0 or p>=1 else -(p*np.log(p)+(1-p)*np.log(1-p))
for fam,par in fams:
    ac={0:[],1:[]}; dd={0:[],1:[]}; fh=[]; zc=[]; xc=[]; be={0:[],1:[]}; cv=[]
    for s in range(n):
        f='rec_%s.bin'%fam
        subprocess.run(['nice','-n','5','./sim','stripes',fam,str(RHO),str(T),str(L),str(Z),str(s+1),'9',f,str(par)],stdout=subprocess.DEVNULL)
        R=np.fromfile(f,np.uint8).reshape(T+1,4,L,L); os.remove(f)
        for w,(a,b) in enumerate(((int(.03/RHO),int(.2/RHO)),(int(.45/RHO),int(.6/RHO)))):
            D=(R[a:b]&1).astype(np.float32); m=D.mean(); dd[w].append(m); q=D-m; v=(q*q).mean()
            ac[w].append([(q[k:]*q[:len(q)-k]).mean()/v for k in (1,2,3,4,6,8,12,24,32,64)])
            if w==0:
                u=(R[a:b]>>1&1).astype(np.float32); zc.append((((q[:-1])*(u[1:]-m)).mean()/v)); xc.append(max(((q[j:]*np.roll(q,1,2)[:len(q)-j]).mean()/v) for j in(0,1,2)))
                cnt=D.sum(0).ravel(); cv.append(cnt.var()/cnt.mean())
            B=(R[a:a+(b-a)//10*10]&1).reshape((b-a)//10,10,-1); code=(B*(1<<np.arange(10))[None,:,None]).sum(1).ravel(); p=np.bincount(code,minlength=1024)/code.size; p=p[p>0]; be[w].append(-(p*np.log(p)).sum()/10)
        # first hit of 3x3x3 regions
        W=(R>0); W=W|np.roll(W,-1,2)|np.roll(W,-2,2); W=W|np.roll(W,-1,3)|np.roll(W,-2,3); W=W[:,:,::4,::4].reshape(T+1,-1); fh.append([ (~W[2:t].any(0)).mean() for t in (int(.02/RHO),int(.05/RHO),int(.1/RHO),int(.2/RHO))])
    M=lambda x:np.mean(x,0); E=lambda x:np.std(x,0,ddof=1)/n**.5
    print("%-8s par %-6g rate/rho early %.2f+-%.2f late %.2f+-%.2f | never hit by rho t=.02,.05,.1,.2: %s | mover copy z,t: %.2f side corr %.3f | count variance/mean %.2f"%(fam,par,M(dd[0])/RHO,E(dd[0])/RHO,M(dd[1])/RHO,E(dd[1])/RHO," ".join("%.3f"%x for x in M(fh)),M(zc),M(xc),M(cv)))
    print("    autocorrelation lags 1,2,3,4,6,8,12,24,32,64 early "+" ".join("%.3f"%x for x in M(ac[0]))+" (se<%.3f) late "%E(ac[0]).max()+" ".join("%.3f"%x for x in M(ac[1])))
    print("    entropy per tick from 10-tick blocks / entropy of independent errors of the same rate: early %.2f late %.2f"%(M(be[0])/h(M(dd[0])),M(be[1])/h(M(dd[1]))))
