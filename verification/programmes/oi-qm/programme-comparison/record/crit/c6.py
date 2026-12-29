from dev import *
from collections import Counter
hx=lambda s:' '.join('%04X'%x for x in s)
for d in load()[:2]:
    C=d['C'];CT=T(C,d['type'])
    def cen(l,r):
        st=start(d);o=[]
        for a,b in [(l,r)]+idles(d):
            o.append(F(st[1],st[2]));st,_=inner(st,a,b)
        return o,st
    base,_=cen(C,CT)
    print('start',d['n'],'first tick at which centre firing F(M,M\') differs from the undamaged run:')
    for p in range(16):
        o,_=cen(C^1<<p,CT);w=[i for i in range(10) if o[i]!=base[i]]
        print('   ',p,'ok ' if p in d['FL'] else 'FAIL',w[:3],['%03X'%x for x in o])
    print('    undamaged',['%03X'%x for x in base])
    # second disturbance at any tick of the cycle, inner slices and healthy outer slice; all message pairs (this cycle) 
    for side in(0,1):
        home,_=boot(d,side,d['FL'][0]);h=lambda bl,br:br if side==0 else bl
        for tick in range(5):
            cnt=Counter()
            for sl in range(6):
                for b in range(16):
                    ok=rt=True
                    for bl in(0,1):
                        for br in(0,1):
                            st=home;out=None
                            for i,(a,c) in enumerate(word(d,bl,br)):
                                if i==tick:
                                    if sl==0:a^=1<<b
                                    elif sl==5:c^=1<<b
                                    else: st=list(st);st[sl-1]^=1<<b;st=tuple(st)
                                st,o=inner(st,a,c)
                                if i==2:out=o
                            ok&=out==h(bl,br);rt&=st==home
                    kind='inner' if 1<=sl<=4 else 'damaged outer' if (sl==0)==(side==0) else 'healthy outer'
                    cnt[kind,'this output right' if ok else 'WRONG','returns' if rt else 'not home']+=1
            if side==0:print('   tick',tick,dict(cnt))
    # disturbance of the common start drives (healthy side / damaged side), one site one tick
    for side in(0,1):
        cnt=Counter()
        for tk in range(9):
            for sd in(0,1):
                for b in range(16):
                    ok=0
                    for p in d['FL']:
                        l,r=(C^1<<p,CT) if side==0 else (C,CT^1<<p)
                        st,_=inner(start(d),l,r)
                        for i,(a,c) in enumerate(idles(d)):
                            if i==tk:
                                if sd==0:a^=1<<b
                                else:c^=1<<b
                            st,_=inner(st,a,c)
                        ok+=st==boot(d,side,p)[0]
                    cnt['damaged side drive' if sd==side else 'healthy side drive',ok]+=1
        if side==0:print('   one wrong site in one start drive: how many of the 12 flips still work',dict(cnt))
d=load()[2]
print('start 3, damage left/right end states',[[hx(boot(d,s,p)[0]) for p in (1,2,3)] for s in(0,1)])
# number of set sites forced each tick
