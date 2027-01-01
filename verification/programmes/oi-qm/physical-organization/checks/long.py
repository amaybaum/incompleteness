"""Independent dense implementation of the reflecting instrument (no packet imports).
Run with python3 -IB checks/long.py. The guarded computational window is not a wall.
"""
from itertools import product
import json
import numpy as np

def oscillator(w,t):
    out = np.zeros_like(w)
    for site,sign in [(0,1),(30,1),(31,-1),(35,1)]:
        out[w==site] = sign * (1 if ((t-site)%4)<2 else -1)
    return out

w = np.arange(-2000,1501,dtype=np.int16)
def pulse(z,t,L):
    n=3*z-t+L-2
    return (2*(t%2)-1)*((n==0)*1-2*(n==2)+2*(n==4)-(n==6))
def train(t,T,m):
    return sum(pulse(w,t-T,d) for d in (0,360+6*m,500))
def idle(t,mode):
    return (int(mode!='noSource')*oscillator(w,t)
            +int(mode!='noMirror')*oscillator(-300-w,t+2))
def use(row,T,m,q):
    # Full raw alphabet in a 15-cube with the readout at x=1. Four updates.
    u,v,z=np.mgrid[-7:8,-7:8,-7:8]
    sample=list(product(range(2),repeat=4))
    h,x,y,j=np.array(sample).T
    def plane(t):
        base=3+(u+v==0)*(1-2*(v%2))*row[T+1650+t][z-327-w[0]]
        return np.broadcast_to(base,(16,15,15,15)).copy()
    def inc(f,i,j,k,val):
        pos=(slice(None),7+i,7+j,7+k)
        f[pos]=(f[pos]+val)%8
    a,b=plane(-3),plane(-2)
    inc(a,1,1,0,1-h)
    inc(b,2,0,1,-x)
    inc(b,1,1,-1,-y)
    for step in range(-1,3):
        n=sum(np.roll(b,shift,axis) for axis in range(1,4) for shift in [-1,1])
        a,b=b,((n+1)//3-a)%8
        if step==0:
            inc(b,-1,0,0,q)
            inc(b,1,0,2,1-j)
            inc(b,1,0,-2,j)
        if step==1:control=b[:,7,7,7].copy()
    return sample,control,b[:,8,7,7]
def test(mode,D=0):
    pairs=list(product(range(4),range(2),range(2) if D else [0]))
    stop={0:2001,201:2017,1857:3825}[D]
    def initial(t):
        return np.stack([idle(t,mode)+train(t,T,m)+(train(t,T+D,n) if D==201 else 0)
                         for T,m,n in pairs])
    a,b=initial(-41),initial(-40)
    save={u for T,m,n in pairs for d in ([0,D] if D else [0]) for u in
          [T+d+1526,T+d+1616,T+d+1748,T+d+1330,T+d+1647,T+d+1648]}
    save.update([740,741,1816,1817,stop-1,stop])
    frames={}
    peaks=0
    for t in range(-39,stop+1):
        new=-a
        new[:,1:-1]+=(b[:,:-2]+b[:,2:]+1)//3
        if D==1857 and t in (1816,1817):
            check=(((w>=-12)&(w<=40))|((w>=-340)&(w<=-288)))
            if t==1816:
                free=-b
                free[:,1:-1]+=(new[:,:-2]+new[:,2:]+1)//3
                assert (new[:,check]==idle(t,mode)[check]).all()
                assert (free[:,check]==idle(t+1,mode)[check]).all()
            value=np.stack([train(t,T+D,n) for T,m,n in pairs])
            if t==1817:
                prev=np.stack([train(t-1,T+D,n) for T,m,n in pairs])
                value[:,1:-1]-=(prev[:,2:]+prev[:,:-2]+1)//3
            new+=value
            if t==1817:
                assert (new==free+np.stack([train(t,T+D,n) for T,m,n in pairs])).all()
        a,b=b,new
        assert not b[:,[0,1,-2,-1]].any(),(mode,D,t)
        peaks=max(int(np.abs(b).max()),peaks)
        if t in save:frames[t]=b.copy()
    assert peaks<=3
    if mode=='full':
        for t in (stop-1,stop):
            near=(((w>=-12)&(w<=40))|((w>=-340)&(w<=-288)))
            assert (frames[t][:,near]==idle(t,mode)[near]).all()
    readings=[0]*4
    scores={k:[0,0] for k in ('aligned','inverted','independent','noProbe')}
    for i,(T,m,n) in enumerate(pairs):
        row={s:a[i] for s,a in frames.items()}
        for offset,bit in ([(0,m),(D,n)] if D else [(0,m)]):
            for k,(pos,delay) in enumerate([(-296,1330),(-296,1526),(-326,1616),(-296,1748)]):
                code=row[T+offset+delay][pos-w[0]]
                readings[k]+=int(code==bit)
                if k>0:assert code==(bit if mode=='full' else 0)
        if D: continue
        if mode=='full':
            for t in (740,741):
                lags=[(-12,348,488),(-12,468,590),(280,374,518),(280,494,620)][2*(T//2)+m]
                assert (row[t]==idle(t,mode)+sum(pulse(-w,t-T,d) for d in lags)).all()
        for q in range(2):
            runs,act,read=use(row,T,m,q)
            for (h,x,y,j),action,result in zip(runs,act,read):
                expected=3+(x,y)[j]
                if mode=='full':
                    assert action==3+m*q
                    if q:assert result==3+(m+1-h+(x,y)[j]+1)//3
                if q:
                    scores['independent'][j]+=int(result==expected)
                    scores['aligned' if m==h else 'inverted'][j]+=int(result==expected)
                elif m==h:scores['noProbe'][j]+=int(result==expected)
    if not D and mode=='full':
        assert scores=={'aligned':[32,32],'independent':[48,48],'inverted':[16,16],'noProbe':[24,24]}
    return dict(mode=mode,spacing=D,launches=len(pairs),reads=readings,peak=peaks,
                scores=scores if not D else None)
if __name__=='__main__':
    out=[test(k) for k in ['full','noSource','noMirror']]+[test('full',d) for d in (201,1857)]
    print(json.dumps(out,sort_keys=True,indent=2))
