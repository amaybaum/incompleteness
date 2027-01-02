"""Adverse checks for the blank detector and its proposed physical clock."""
from certified import warm, controls, N, L, ports, side
from autonomous import seeds, switch, ref0
from material import stationary, val, word, expected, K, M, responses, step, guard, np, product


def schedule(t):
    a,s,b=controls[t]
    pulses=list(warm[t])
    pulses.extend((t,p,c) for p,c in zip(ports,a) if c)
    pulses.extend((t+1,p,c) for p,c in zip([N]+side,[s]+list(b)) if c)
    return pulses


def station(t,a,b,e):
    out=[]
    for r,x in ((-3,a),(3,b)):
        for z in (-1,1):
            out.extend([(t-4,r+z,1),(t,r+z,-z*e)])
        out.append((t-3,r,1-x))
    return out


def apply(v,p,c,repeat):
    i,j,w=p
    for a,b in product(range(0,v.shape[-2] if repeat else 4,4),repeat=2):
        idx=(...,a+i,b+j,w)
        v[idx]=(v[idx]+c)%8


def perform(t,base,charges,hand=1,repeated=True):
    # One batch has all loads. Branches at contact test source replacements
    # with everything else held fixed.
    def here(p):
        return (p[0],p[1],hand*p[2])
    x,y=base[t-5],base[t-4]
    # Keep the full initial prefix in base. In this test only use nominal
    # timing for interventions. Off-time events are covered by natural().
    h={}
    for u in range(t-3,t+3):
        # A next ordinary launch or other supplied drives can overlap.
        extra=(base[u]-step(base[u-2],base[u-1]))%8
        v=(step(x,y)+extra)%8
        if u==t:
            h['contact']=word(val(v,here(K)))
            v=np.stack([v]*3)
            for z in (3,4):
                v[z-2][(...,)+here(K)]=z
        for k,p,c in charges:
            if k==u:
                apply(v,here(p),c,repeated)
        guard(v)
        if u in (t-1,t):
            h[u]=word(val(v if u<t else v[0],here(N)))
        if u==t+1:
            h['mem']=val(v,here(N)).copy()
            h['old']=y
            h['current']=v
        if u==t+2:
            h['act']=val(v,here(L)).copy()
        x,y=y,v
    yes=h['contact']==expected[t]
    blank=h[t-1]==h[t]=='3333'
    m=h['mem']
    code=set(m[1])<={0,1} and set(m[2])<={6,7}
    act=h['act']
    correct=np.array([int(v)==(4 if t==29 else 3) for v in expected[t]])
    n=int(np.sum((act[0]<4)==correct))
    causal=bool(np.all((act[1]<4)==(t!=29))
                                                   and np.all((act[2]<4)==(t==29)))
    uses=0
    for v in (0,1,6,7):
        x=h['old'].copy()
        y=h['current'].copy()
        x[(...,)+here(K)]=3
        y[(...,)+here(K)]=3
        y[(...,)+here(N)]=v
        z=step(x,y)
        uses+=int(np.sum((val(z[1:],here(L))<4)==((v>=6)==(t==29))))
    return h['contact'],word(m[0]),word(act[0]),n,uses,yes and blank and code and causal and uses==32 and n==4


def install(end,prior=None,nextword=None,hand=1,wide=4,defects=True,anticipate=0,as_drives=False):
    t0=-54 if prior else -8
    old=new=np.full((4,wide,wide,128),3,dtype=np.int16)
    rows=np.array(list(product((0,1),repeat=2)))
    x,y=rows.T
    pulses=station(0,x,y,1)
    if prior:
        pulses+=station(-48,*prior)
    if nextword:
        pulses+=station(48,*nextword)
    h={}
    for t in range(t0,end+1):
        v=step(old,new)
        extra=[]
        if anticipate and t in (-8,-7):
            assert prior is None
            if not as_drives:
                v.fill(3)
            extra=list(seeds[anticipate][t+8].items())
        if t==-6:
            apply(v,(2,2,0),-1,defects)
        for w,c in [(w,c) for u,w,c in pulses if t==u]+extra:
            for j in range(4):
                apply(v,((-j)%4,j,hand*w),c*(-1)**j,True)
        guard(v)
        old,new=new,v
        h[t]=v
    return h


def natural(base,t,delay=0,hand=1,erase=-1,end=52):
    # Observe L at its contracted deadline even when apparatus timing slips.
    x,y=base[22],base[23]
    h={}
    for u in range(24,end+1):
        v=(step(x,y)+base[u]-step(base[u-2],base[u-1]))%8
        for j,(k,p,c) in enumerate(schedule(t)):
            if j!=erase and u==k+delay:
                apply(v,(p[0],p[1],p[2]*hand),c,True)
        guard(v)
        h[u]=v
        x,y=y,v
    return h


def verify():
    h=install(52)
    history=list(product((0,1),(0,1),(1,-1)))
    for t in expected:
        charges=schedule(t)
        a=perform(t,h,charges)
        assert a[-1]
        print(t,'ordinary',a)
        for q in expected:
            clock=install(t+2,anticipate=q)
            from autonomous import reference
            check=reference(stationary(),q)
            assert all(np.array_equal(clock[u],check[u]) for u in range(-8,t+3))
            print(' plus pulse',q,perform(t,clock,charges))
            if q==t:
                wrong=install(t+2,anticipate=q,as_drives=True)
                print(' extra drives',q,perform(t,wrong,charges))
        prior=[]
        reuse=[]
        for v in history:
            prior.append(perform(t,install(t+2,prior=v),charges))
            u=install(52,nextword=v)
            outcome=perform(t,u,charges)
            trial=natural(u,t)
            assert word(val(trial[t+2],L))==outcome[2]
            reuse.append((int(outcome[5]),int(sum(val(trial[52],(0,0,0))==4-v[int(v[2]<0)]))))
        print(' previous',sum(x[-1] for x in prior),'of 8',sum(x[3] for x in prior),'of 32')
        print(' reuse',reuse,'totals',tuple(map(int,np.sum(reuse,axis=0))))
        mirrored=perform(t,install(t+2,hand=-1),charges,hand=-1)
        assert mirrored==a
        print(' mirror',mirrored)
        for sign in (-1,0,1):
            v=natural(h,t,sign)
            print(' phase',sign,word(val(v[t+2],L)),word(val(v[t+2+sign],L)))
        errors=[]
        for j in range(len(charges)):
            v=perform(t,h,charges[:j]+charges[j+1:])
            errors.append((v[3],v[4],int(v[5])))
        print(' dropped',errors)
        for k,rep in ((True,True),(True,False),(False,False)):
            v=install(t+2,wide=8,defects=k)
            print(' larger',k,rep,perform(t,v,charges,repeated=rep))


if __name__=='__main__':
    verify()
