"""48^3: do a body, a vacuum and a spin direction form?  argv: open T seed"""
from form import *
import sys,time
def bodies(W,least=50):
    m=W.m>0;N=m.size;lab=np.where(m,np.arange(N).reshape(m.shape),N)
    while True:
        l=lab.copy()
        for a in range(3):
            for s in(1,-1): l=np.minimum(l,np.roll(lab,s,a))
        l=np.where(m,l,N);l2=np.append(l.ravel(),N)[l]
        if (l2==lab).all(): break
        lab=l2
    v,c=np.unique(lab[m],return_counts=True);o=np.argsort(-c)
    return [(int(c[i]),round(float(2*W.s[lab==v[i]].mean()-1),2)) for i in o if c[i]>=least]
def share(W):
    cnt=np.array([bin(i).count('1') for i in range(64)]);return round(float(cnt[W.c&W.p].sum()/cnt[W.p].sum()),3)
if __name__=='__main__':
    op,T,sd=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]);t0=time.time();L.seed(sd+5);W=start(48,.15,.2,.1,sd);print('open',op,'start',state(W),share(W),flush=True)
    for q in range(T//10000): W.run(10000,open_=op);print(W.t,state(W),'signals up',share(W),'bodies',bodies(W),round(time.time()-t0),flush=True)
