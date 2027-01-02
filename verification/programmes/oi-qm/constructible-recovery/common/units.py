"""Raw single change, spare-free. Check long delay, displacement, reuse, fault sensitivity."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).parent))
from wait import D,N,Q

def move(a,b):
    return tuple((i+j)%d for i,j,d in zip(a,b,(4,4,128)))
import numpy as np
from itertools import product

def field(initial=-6,delta=-1,before=None,after=False):
    tasks=list(product([before],D,Q if after else [None]))
    drives={}
    def site(t,i,j,w,d):
        drives.setdefault(t,[]).append((i,j,w,d))
    def frame(t,x,y,q):
        for k,d in ((-3,x),(3,y)):
            for j in range(4):
                s=(-1)**j
                for z in [1,-1]:
                    site(t-4,-j,j,k+z,s)
                    site(t,-j,j,k+z,s*(-z)*(1-2*q))
                site(t-3,-j,j,k,s*(1-d))
    site(initial,2,2,0,delta)
    if before is not None:frame(-48,*before)
    labels=np.array([t[1] for t in tasks])
    frame(0,*labels.T,0)
    if after:
        nxt=np.array([t[2] for t in tasks])
        frame(48,*nxt.T)
    a=b=np.full((len(tasks),4,4,128),3,np.int16)
    history={}
    for t in range(min(-54,initial),53 if after else 44):
        total=sum(np.roll(b,j,k) for k in range(1,4) for j in (-1,1))
        v=((total+1)//3-a)%8
        for i,j,w,d in drives.get(t,()):v[:,i,j,w]=(v[:,i,j,w]+d)%8
        assert (v[:,:,:,63:66]==3).all()
        history[t]=v
        a,b=b,v
    port=lambda t:history[t][:,1,3,-3]
    x,y=labels.T
    score=np.array([history[4][:,0,0,0]==4-x,history[4][:,0,0,6]==4-y,
                    port(29)==3+y,port(33)==4-(x^y),port(41)==4-x])
    if before is not None:
        old=history[-44][:,0,0,0]==4-before[before[2]]
    else:old=np.ones(len(tasks),bool)
    if after:
        ans=np.array([t[q] for t in nxt for q in [t[2]]])
        print('next deadline',int(sum(history[52][:,0,0,0]==4-ans)),len(ans))
    word=[''.join(map(str,h)) for h in (port(29),port(33),port(41))]
    return word,score,old,history

def main():
    for prev in [None]+Q:
        for lead in (-6,-10,-14,-18,-22,-26,-30,-34,-38,-42,-46,-50,-54,-102):
            v,s,q,h=field(lead,before=prev)
            if prev is None or lead==-6:
                assert v==['3434','4334','4433'] and s.all() and q.all()
    print('14 early installs on quiet material and 8 previous uses with late install passed')
    for lead in (-6,-10,-14,-18,-22,-26,-30,-34,-38,-42,-46,-50,-54,-102):
        a=b=c=0
        for prev in Q:
            v,s,q,h=field(lead,before=prev)
            a+=int(q.all());b+=int(s.all());c+=int(q.all() and s.all())
        print('lead',lead,'/8',a,b,c)
    for d in range(-3,5):
        v,s,q,h=field(delta=d)
        print('offset',d,v,s.sum(axis=1).tolist())
    v,s,q,h=field(after=True)
    assert s.all()

    print('local effects across all on-code alternatives, including untouched')
    for t in (29,33,41):
        n=(1,3,-3)
        old=h[t][(slice(None),)+n]
        for d in N:
            k=move(n,d)
            y0=h[t-1][(slice(None),)+k]
            z=h[t+1][(slice(None),)+k]
            r=1+sum(h[t][(slice(None),)+move(k,j)] for j in N)-old
            assert np.array_equal(z,((r+old)//3-y0)%8)
            alt=((r+(7-old))//3-y0)%8
            print(t,d,''.join(map(str,z[::8])),''.join(map(str,alt[::8])))

if __name__=='__main__':main()
