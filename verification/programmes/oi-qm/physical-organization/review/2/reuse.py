from relay import *
cases=list(product(range(4),range(2),range(2)))
area=((w>=-12)&(w<=40))|((w>=-340)&(w<=-288))
def pair(D):
    short=D<1800
    def both(t):
        return colors(np.array([dump(T,m,m,'original',t)+(sum(pulse(t-T-D,c) for c in (0,360+6*n,500)) if D==201 else 0) for T,m,n in cases]))
    a,b=both(-41),both(-40)
    # Independent additive drive into a previously empty train. Check splicing onto running stock.
    inj={}; first={}
    for i,(T,m,n) in enumerate(cases):
        if D==201:continue
        Q=T+D
        for c in [0,360+6*n,500]:
            t=Q-300+c if short else D-41
            for u in [t,t+1]:
                if u not in inj:
                    inj[u]=np.zeros_like(a)
                d=pulse(u-Q,c)
                if t not in first: first[t]=np.zeros_like(a)
                if t==u:
                    first[t][i,0]+=d
                    first[t][i,1]-=d
                inj[u][i,0]+=d
                inj[u][i,1]-=d
    R={};ok=np.ones(16,dtype=bool)
    ends=Counter(); marks={}
    for t in range(-39,2018 if D==201 else 3301 if short else 3826):
        a,b=b,evolve(a,b)
        if t in inj:
            if t-1 in first:
                # response solely from the first increment, on empty background
                drift=evolve(np.full_like(a,3),3+first[t-1])-3
                assert np.array_equal(b-drift,evolve(R[t-2],a-first[t-1]))
                b=b-drift
            if not short:
                assert np.all(b[:,0,area]==3+idle(t)[area])
            assert not np.any((inj[t]!=0)&(b!=3))
            b=b+inj[t]
        assert np.all(b[:,:,[0,1,-2,-1]]==3)
        newok=(np.all(b[:,0]+b[:,1]==6,axis=1)&(b.min((1,2))>=0)&(b.max((1,2))<=6))
        if np.any(ok&(~newok)):
            ends[t]+=int(np.sum(ok&(~newok)))
        ok=ok&newok
        R[t]=b
        if t-4 in R and not (1526<=t-4<=1752 or D+1526<=t-4<=D+1752):
            del R[t-4]
        if t in [740,741,2000,2001,2016,2017,3824,3825,D+740,D+741,D+2000,D+2001]:
            idleflag=ok&np.all(b[:,0,area]==3+idle(t)[area],axis=1)
            marks[t]=idleflag
            if t-1 in [740,2000,2016,3824,D+740,D+2000]: print(D,'idle',t-1,int((marks[t-1]&idleflag).sum()))
    for use in [0,1]:
        print(D,'hits',use,[sum(int(R[T+use*D+t][i,0,W+pos]==3+[m,n][use]) for i,(T,m,n) in enumerate(cases)) for t,pos in [(1526,-296),(1616,-326),(1748,-296)]])
    print(D,'first uncertified',ends)
for d in (201,1260,1261,1262,1263,1857):
    pair(d)
print('cpu',process_time()-start)
