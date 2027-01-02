import numpy as np
N,T=4,14; n=1<<(N+T); i=np.arange(n)
for name in('zero feed','unknown feed'):
    S=i%16; F=i>>4; hid=np.zeros(n,int); wr=[]
    for t in range(T):
        w=S&1; c=np.zeros((hid.max()+1,2),int); np.add.at(c,(hid,w),1); wr.append(1-c.max(1).sum()/n)
        f=(F>>t)&1 if name[0]=='u' else 0
        S=(S>>1)|(f*8 if name[0]=='u' else 0); hid=np.unique(hid*2+w,return_inverse=True)[1]
    print(name,'histories',hid.max()+1,'wrong share by tick',[round(float(x),2) for x in wr])
