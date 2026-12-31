# lateral spread of one endless source in stripes with density rho: columns with >4 % wrong near the middle, with source minus without
import subprocess,numpy as np
for rho,n in((.002,16),(.001,16),(.0005,12)):
    T=int(.6/rho); Z=(2*T+128)//64*64; D={}
    for fam,sg in(('source',1),('nosource',-1)):
        for s in range(n):
            out=subprocess.run(['nice','-n','5','./sim','stripes',fam,str(rho),str(T),'32',str(Z),str(100+s),'1.1','-'] ,capture_output=True,text=True).stdout.split('\n')[1:]
            for l in out:
                if l: t,w,a=l.split(); D.setdefault(int(t),{}).setdefault(sg,[]).append(int(a))
    print("rho",rho," rho*t: extra active columns (without source)"," | ".join("%.2f: %.1f+-%.1f (%.1f)"%(rho*t,np.mean(d[1])-np.mean(d[-1]),np.std(np.array(d[1])-np.array(d[-1]))/n**.5,np.mean(d[-1])) for t,d in sorted(D.items()) if rho*t>.08 ))
