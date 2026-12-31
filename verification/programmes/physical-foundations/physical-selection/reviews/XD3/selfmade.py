"""Write and read on a body that formed by itself from a disordered start.  Only the pulses come from outside.  The body is found, the box is shifted (by multiples of 4) so that the body is in the middle."""
from form import *
from dev import dens
def centre(b):
    r=[]
    for a in range(3): p=b.sum(tuple(x for x in range(3) if x!=a));z=(p*np.exp(2j*np.pi*np.arange(24)/24)).sum();r.append(int(round((np.angle(z)/(2*np.pi)*24)%24)))
    return r
def go(w,sd,writes=3):
    W=start(24,.15,.2,.02,3000+sd,w);L.seed(sd+77);W.run(9996,open_=2);b,_=clusters(W);c=centre(b);sh=[4*round((12-x)/4) for x in c]
    for v in 'msrgpc': setattr(W,v,np.roll(getattr(W,v),sh,(0,1,2)))
    n=dens(.27,w);full=(0,24,0,24);mid=(8,16,8,16);q=[];s0=state(W);bit=int(s0['mag']<0)
    for _ in range(writes):
        W.feed(500,n,w,[(0,1.,bit,full)]);W.feed(500,n,w);s=state(W);t=[]
        for col in(1,0): t.append(int(W.feed(20,n,w,[(0,1.,col,mid)],count=[(0,mid)])[0,col]+W.feed(44,n,w,count=[(0,mid)])[0,col]));W.feed(100,n,w)
        q.append((bit,s['mag'],t,int((s['mag']>0)==bit and abs(s['mag'])>=.5),int((t[0]>t[1])==bit)));bit=1-bit
    return s0,q
if __name__=='__main__':
    for w in(0.,.15):
        A=B_=0
        for sd in range(10):
            s0,q=go(w,sd);A+=sum(x[3] for x in q);B_+=sum(x[4] for x in q);print(w,sd,s0,q,flush=True)
        print('SELF-FORMED BODY w',w,'written and held 500 ticks',A,'read right (up against down pulse)',B_,'of 30',flush=True)
