from core import *
# timing ceiling: is it a property of the port or of launching analyser and source together?
C=np.array([2,1,1,0]); F=lambda v:(2*v-(v%4)+8*C[v%4])%48
t=np.arange(-200,260)
def hist(s,T,T0,mode):
    u=t-T; win=(u>=0)&(u<48)
    if mode=='together': return np.where(win,(-u-8*s+F(u)),0)%48        # analyser train launched with the source
    if mode=='always':   return (F(t-T0)+np.where(win,-u-8*s,0))%48     # analyser train runs all the time
def test(mode,use):
    red=(lambda h:h) if use=='raw' else (lambda h:(h<24).astype(int))
    T0s=range(24) if mode=='always' else (0,)
    Ts=range(-24,25)
    Aset=[set(),set()]
    for T0 in T0s:
        for s in (0,2):
            for T in range(-60,61):
                h=red(hist(s,T,T0,mode))
                for p in (0,1): Aset[p].add(h[(t%2)==p].tobytes())
    res={}
    for s in (1,4):
        good=n=0
        for T0 in T0s:
            for T in Ts:
                h=red(hist(s,T,T0,mode)); n+=1
                good+=any(h[(t%2)==p].tobytes() not in Aset[p] for p in (0,1))
        res[s]=(good,n)
    succ=.5+.5*(.75*res[1][0]/res[1][1]+.25*res[4][0]/res[4][1])
    return res,round(succ,4)
for mode in ('together','always'):
    for use in ('raw','clicks'):
        print(mode,use,test(mode,use),flush=True)
