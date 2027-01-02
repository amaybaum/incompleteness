from probe import *
from use import solve

transducer,logic=solve()


def combine(mode,hold=0):
    assert hold%4==0 and hold>=0
    base,d,h=modes[mode]
    rows={t:r.copy() for t,r in base.items() if t<=22}
    want={0:-1,4:-int(any(x>0 for x in d[22][4]))}
    adjust={z:want.get(z,0)-h[22].get(z,0) for z in range(-4,9)}
    rows[22]={z:d+rows[22].get(z,0) for z,d in adjust.items()}
    rows[23]={3:1}
    for i,r in transducer.items():
        rows[i+24+hold]=r
    rows[50+hold]={z:-d for z,d in adjust.items()}
    for t in range(23,35):
        rows[t+28+hold]=base[t].copy()
    rows[51+hold][3]=rows[51+hold].get(3,0)-1
    return {t:{z:d for z,d in row.items() if d} for t,row in rows.items()}


def base_events(k,a,b,s=1,hold=0):
    e=defaultdict(list)
    install(e,None,a,b,s)
    for t,row in combine(k,hold).items():
        for z,x in row.items():
            put(e,t,s*z,x)
    return e


def check():
    for k in range(3):
        print('k',k)
        for a,b in PAIRS:
            e=base_events(k,a,b)
            r=run(e,120)
            f=(a,b,a^b)[k]
            ref=defaultdict(list)
            install(ref,k,a,b)
            r0=run(ref,92)
            for t in (21,22,23,24,25,29,30,31,47,48,49,50,51):
                assert all((i+j)%4==0 for i,j,z in r[t]),(t,r[t])
            assert r[47]==r[23],(r[47],r[23])
            assert r[48]=={q:v for q,v in r[24].items() if q[2]<6 or q[2]==6}
            for t in range(50,121):
                assert r[t]==r0[t-28],(k,a,b,t,r[t],r0[t-28])
            assert r[31].get(p(3),0)==f
            for u,v in PAIRS:
                cut=r[9].copy()
                cut[p(1)]=-u
                cut[p(3)]=1-v
                rr=run(e,31,10,r[8],cut)
                g=(u,v,u^v)[k]
                for t,z,s in ((21,1,1),(22,2,1),(24,2,-1),(31,3,1)):
                    assert rr[t].get(p(z),0)==s*g,(k,a,b,u,v,t,z,s*g,rr[t])
                for z in (0,1):
                    for clamp in (False,True):
                        pre=rr[23].copy()
                        if clamp:
                            pre[p(1)]=0
                        cur=rr[24].copy()
                        cur[p(2)]=-z
                        for t in range(25,32):
                            pre,cur=cur,step(pre,cur,e[t])
                            if clamp:
                                cur[p(1)]=0
                        assert cur.get(p(3),0)==z,(k,a,b,u,v,t,z,cur)
    print('good')

if __name__=='__main__':
    print(transducer[0])
    check()
