import random,itertools
import v4
from v4 import *
from v5 import rnd
multi=[0,0]
def inv(g,a,t,m):
    f=(g.key(),tuple(g.x),t,m);h=g.copy();h.turn(a,0,0);hit=[]
    for xa,t0,m0 in itertools.product((0,1),repeat=3):
        k=h.copy();k.x=g.x[:];k.x[a]=xa;y=k.copy();r=y.turn(a,t0,m0)
        if (y.key(),tuple(y.x),*r)==f: hit.append((k,t0,m0))
    multi[0]+=1;multi[1]+=len(hit)!=1
    return hit[0]
class BI(BW):
    def untouch(w,r,l):
        class G:                      # same contacts, true inverse of the turn
            def __getattr__(s,n): return getattr(w.g,n)
            def turn(s,a,t,m): w.g,t,m=inv(w.g,a,t,m);return t,m
        w0=w.g;g=G()
        for e,h in ((w.c[l],w.c[r]),(w.c[r],w.c[l])):
            K,H=e['kind'],h['kind']
            if K=='T' and H=='C' and e['listen'] and e['listen']==h['lab']: e['u']^=w.g.x[h['i']]
            if K=='C' and H=='N' and e['mask']>>h['lab']&1: w.g.add(h['i'],e['i'])
            if K=='S' and H=='R' and e['lab']==h['lab']: w.g.add(e['i'],h['i'])
            if H in 'RS' and e['mask']>>h['lab']&1:
                if K=='T' and e['u']: e['t'],e['m']=g.turn(h['i'],e['t'],e['m'])
                elif K=='P': [w.g.shift(h['i']) for _ in range(3)]
                elif K=='N': w.g.add(h['i'],e['i'])
random.seed(7);bad=ch=b=0
for t in range(3000):
    w=BI(6)
    for K in random.choices('SRTTNCMMRP',k=7): w.cell(K,random.randrange(6),random.choice((1,-1)),lab=random.randrange(3),mask=random.randrange(8),u=random.randrange(2),t=random.randrange(2),listen=random.randrange(3))
    for q in w.c: q['m']=random.randrange(2)
    w.start()
    if w.g.n: w.g=rnd(w.g.n)
    z=w.snap();v0=[c['v'] for c in w.c];w.step();b+=v0!=[c['v'] for c in w.c];w.back();bad+=w.snap()!=z
print('whole step and true inverse: 3000 random states, not restored',bad,'; with a bounce',b,'; turns undone',multi[0],'without exactly one predecessor',multi[1])
