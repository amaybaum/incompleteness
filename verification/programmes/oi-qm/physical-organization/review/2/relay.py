"""Raw octal evolution of both plane colors. No author imports."""
from itertools import product
from collections import Counter
import numpy as np
from time import process_time
start=process_time()
W=768
w=np.arange(-W,W+1)
def idle(t):
    z=np.zeros(w.size,dtype=np.int16)
    for site,sign in ((0,1),(30,1),(31,-1),(35,1)):
        z[W+site]=sign*(-1)**(((t-site)%4)//2)
        z[W-300-site]=sign*(-1)**(((t+2-site)%4)//2)
    return z
def pulse(t,c,fwd=True):
    z=np.zeros(w.size,dtype=np.int16)
    for d,amp in [(0,1),(2,-2),(4,2),(6,-1)]:
        k=d+t+2-c
        if k%3==0:
            assert -W < k//3 < W
            z[W+(k//3 if fwd else -(k//3))]=(-1)**((t+1)%2)*amp
    return z
def dump(T,m,n,mode,t):
    if mode=='original':
        return idle(t)+sum(pulse(t-T,c) for c in (0,360+6*m,500))
    tags=(((-12,348,488),(-12,468,590)),((280,374,518),(280,494,620)))[T//2]
    lags=tags[m][:2]+tags[n][2:]
    return idle(t)+sum(pulse(t-T,c,False) for i,c in enumerate(lags) if (mode>>i)&1)
def colors(d):
    return np.stack((3+d,3-d),axis=1)
def clean(wave):
    assert np.all(wave[:,0]+wave[:,1]==6)  # Two neighbors of every adjacent off-plane site
    assert np.all(wave[:,:,[0,1,-2,-1]]==3)
    assert wave.max()<=6 and wave.min()>=0
def evolve(a,b):
    c=np.full_like(a,3)
    c[:,:,1:-1]=(((13+b[:,:,:-2]+b[:,:,2:])//3)-a[:,:,1:-1])%8
    return c
def batch(cases,t0,tfinal):
    def launch(t):
        return colors(np.array([dump(*case,t) for case in cases]))
    a,b=launch(t0),launch(t0+1)
    clean(a); clean(b)
    record={}
    for t in range(t0+2,tfinal+1):
        a,b=b,evolve(a,b)
        clean(b)
        if t in {740,741,2000,2001} or 1645<=t<=1653 or 356<=t<=364 or 429<=t<=434 or 2020<=t<=2060:
            record[t]=b
        if 1330<=t<=1333 or 1526<=t<=1529 or 1616<=t<=1619 or 1748<=t<=1751:
            record[t]=b
    return record
def rails(R,i,T):
    return tuple(R[t+T][i,0,W+z]-3 for t,z in [(1330,-296),(1526,-296),(1616,-326),(1748,-296)])
if __name__=="__main__":
    runs=[(T,m,m,'original') for T,m in product(range(4),range(2))]
    R=batch(runs,-41,2060)
    for i,(T,m,n,_) in enumerate(runs):
        assert rails(R,i,T)==(0,m,m,m)
        for t in (740,741):
            assert np.all(R[t][i,0]==3+dump(T,m,m,7,t))
        for t in (2000,2001):
            region=((w>=-12)&(w<=40))|((w>=-340)&(w<=-288))
            assert np.all(R[t][i,0,region]==3+idle(t)[region])
        zone=(w>=-12)&(w<=40)
        echo=next(t for t in range(2020,2061) if np.any(R[t][i,0,zone]!=3+idle(t)[zone]))
        print('T,m',T,m,'echo in window',echo-T)
        if not m:
            for u in (360,361,430,431):
                t=T+u
                diff=w[R[t][i,0]!=R[t][i+1,0]]
                print('   ',u,diff)
                if u<400:assert min(diff)>=-10 and max(diff)<=2
    print('original runtime',process_time()-start)
def end(R,i,T,m,profile=False,score=False):
    # full x,y,z propagation, padded cube for O(t+1), P(t+1,2,3)
    S=7
    samples=list(product(range(2),repeat=5))
    h,x,y,j,q=[np.asarray(v,dtype=np.int16) for v in zip(*samples)]
    def cube(t):
        r=np.full((len(h),2*S+1,2*S+1,2*S+1),3,dtype=np.int16)
        for l in range(-S,S+1):
            r[:,S-l,S+l,:]=R[t+1650+T][i,l%2,W-327-S:W-327+S+1]
        return r
    a,b=cube(-3),cube(-2)
    a[:,S+1,S+1,S]+=1-h
    b[:,S+2,S,S+1]-=x
    b[:,S+1,S+1,S-1]-=y
    acc={}
    for t in range(-1,4):
        nb=sum(np.roll(b,d,axis=v) for v in [1,2,3] for d in [-1,1])
        a,b=b,((nb+1)//3-a)%8
        if t==0:
            b[:,S-1,S,S]+=q
            b[:,S+1,S,S+2]+=1-j
            b[:,S+1,S,S-2]+=j
        if t==1:
            act=b[:,S,S,S]-3
            if not profile and not score:
                return tuple(sorted(set(zip(q.tolist(),act.tolist()))))
            if profile:
                assert np.all(act==m*q)
                terms=np.stack((act,b[:,S+1,S-1,S]-3,b[:,S+1,S,S-1]-3,b[:,S+1,S,S+1]-3,b[:,S+1,S+1,S]-3,b[:,S+2,S,S]-3))
                assert np.array_equal(terms,np.stack((m*q,0*q,y*j,x*(1-j),1-h,0*q)))
                assert np.all(a[:,S+1,S,S]==3)
                # Compare all octal O interventions with the same fixed neighbors and old digit.
                for r in range(8):
                    out=((sum(terms[1:])+r+16)//3-3)%8
                    assert np.all(out==((3+(r-3+1-h+np.where(j,y,x)+1)//3)%8))
        if t>=1:
            fresh=np.where(j,y,x)
            if t==2 and score:
                hit=(b[:,S+1,S,S]==3+fresh)
                return np.array([[int(sum(hit&(j==choice)&event)) for choice in (0,1)] for event in ((q==1)&(m==h),(q==1),(q==1)&(m!=h),(q==0)&(m==h))])
            if t==2:
                assert np.all(b[:,S+1,S,S]==3+(m*q+1-h+fresh+1)//3)
            acc[t]=sum((h==m)&(q==1)&(b[:,S+1,S,S]==3+fresh))
    return [int(acc[t]) for t in (1,2,3)]
if __name__=="__main__":
    print('aligned all commands; t+1 to t+3',sum(np.array(end(R,i,T,m,True)) for i,(T,m,_,_) in enumerate(runs)))
    for mode in (7,4,6,5,3):
        cases=[(T,m,n,mode) for T,m,n in product(range(4),range(2),range(2))]
        test=batch(cases,740,2001 if mode==7 else 1751)
        if mode==7:
            mask=((w>=-12)&(w<=40))|((w>=-340)&(w<=-288))
            for t in [2000,2001]:
                for i,case in enumerate(cases):
                    diff=test[t][i,0]-3-idle(t)
                    out=[(int(z),int(diff[W+z])) for z in w[mask&(diff!=0)]]
                    if out:print("HYBRID reset difference",case,t,out)
        print('emitted mask',mode,'three site hits out of 16',sum(np.array(rails(test,i,T)[1:])==n for i,(T,m,n,_) in enumerate(cases)))
        counts=Counter()
        for i,(T,m,n,_) in enumerate(cases):
            res=end(test,i,T,m)
            counts[n,res]+=1
            if mode==7:assert res==((0,0),(1,n))
        print(counts)
    print('cpu',process_time()-start)
