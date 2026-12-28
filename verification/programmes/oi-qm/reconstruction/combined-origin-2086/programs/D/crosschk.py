import itertools,sys
from collections import Counter
U={'E':(1,0),'W':(-1,0),'N':(0,1),'S':(0,-1)};OP=dict(E='W',W='E',N='S',S='N')
def tick(mv,s,n=None,law='true'):
    at={}
    for x,y,d in mv: at.setdefault((x,y),set()).add(d)
    s=set(s);out=set()
    for v,D in at.items():
        f=(('E'in D)!=('W'in D))and(('N'in D)!=('S'in D))
        if f:
            if law!='noflip': s^={v}
        elif v in s and law!='nobounce': D={OP[d] for d in D}
        for d in D:
            x,y=v[0]+U[d][0],v[1]+U[d][1]
            if n:x%=n;y%=n
            out.add((x,y,d))
    return out,s
def back(mv,s):                       # inverse: step back, then the same site map (involution)
    at={}
    for x,y,d in mv: at.setdefault((x-U[d][0],y-U[d][1]),set()).add(d)
    s=set(s);out=set()
    for v,D in at.items():
        f=(('E'in D)!=('W'in D))and(('N'in D)!=('S'in D))
        if f:s^={v}
        elif v in s:D={OP[d] for d in D}
        out|={v+(d,) for d in D}
    return out,s
T0=-8
def lib(D,dirs):
    b4,b8,d7,d9,ra,rm=dirs;m,v,a,b,d=(0,0),(0,-1),(0,-2),(D,-2),(D,0)
    P=[('a-clock',a,'N',0),('a-read1',a,'W',1),('b-clock1',b,b4,1+D),('b-pass1',b,'N',2+D),('d-clock1',d,d7,4+D),
       ('a-read2',a,'W',5),('b-pass2',b,'N',4+D),('b-clock2',b,b8,5+D),('d-clock2',d,d9,6+D),('m-clock',m,'S',5+2*D),
       ('a-reset',a,ra,8+2*D),('m-reset',m,rm,9+2*D)]
    data={'j':(a,'E',0),'h':(m,'E',5),'r':(d,'W',5+D)}
    return P,data
MIR=[((0,-1),'E',-4),((0,-1),'N',-4)]
def start(D,dirs,runs,per,omit=None,shift={},n=None,mir=True):
    P,data=lib(D,dirs);L=[]
    def put(site,d,t):
        x,y=site[0]-U[d][0]*(t-T0),site[1]-U[d][1]*(t-T0)
        if n:x%=n;y%=n
        L.append((x,y,d))
    if mir:
        for p in MIR:put(*p)
    for k,q in enumerate(runs):
        for nm,site,d,t in P:
            if nm!=omit:put(site,d,t+shift.get(nm,0)+k*per)
        for c in 'hjr':
            if q[c]:site,d,t=data[c];put(site,d,t+k*per)
    return (set(L),set()) if len(set(L))==len(L) else None
Q=[dict(zip('hjr',z)) for z in itertools.product((0,1),repeat=3)]
def good(D,dirs,runs,per,law='true',n=None,strict=True,**kw):
    st=start(D,dirs,runs,per,n=n,**kw)
    if st is None:return False
    mv,s=st;m,a=(0,0),(0,-2)
    if n:a=(0,n-2)
    v=(0,-1%n) if n else (0,-1)
    e=2*D+9
    for t in range(T0,len(runs)*per+4+e-per):
        for k,q in enumerate(runs):          # before the site map of tick t
            if t==k*per+7 and ((a in s)!=bool(q['j'])):return False
            if t==k*per+6+2*D and ((m in s)!=bool(q['r'] if q['j'] else q['h'])):return False
        mv,s=tick(mv,s,n,law)
    return s=={v}
if __name__=='__main__':
    ok=[]
    for dirs in itertools.product('NS','NS','EW','EW','EW','EW'):
        if all(good(3,dirs,[q],15) for q in Q) and all(good(3,dirs,p,15) for p in itertools.product(Q,repeat=2)): ok.append(dirs)
    print('direction choices that pass 8 data and 64 pairs:',len(ok),'of 64',ok[:3])
    d=ok[0]
    print('periods with all 64 pairs right:',[p for p in range(1,18) if all(good(3,d,x,p) for x in itertools.product(Q,repeat=2))])
    print('any choice right at a shorter period:',[(p,x) for p in range(1,15) for x in ok if all(good(3,x,z,p) for z in itertools.product(Q,repeat=2))])
    print('triples',sum(good(3,d,x,15) for x in itertools.product(Q,repeat=3)))
    import random;random.seed(5)
    print('random series of 40 runs:',sum(good(3,d,[random.choice(Q) for _ in range(40)],15) for _ in range(12)),'of 12')
    for nm in [p[0] for p in lib(3,d)[0]]:
        pr=list(itertools.product(Q,repeat=2))
        print(' leave out',nm,sum(good(3,d,x,15,omit=nm) for x in pr),'shift +1:',sum(good(3,d,x,15,shift={nm:1}) for x in pr),'-1:',sum(good(3,d,x,15,shift={nm:-1}) for x in pr))
    for law in('noflip','nobounce'):print(' law',law,sum(good(3,d,[q],15,law=law) for q in Q),'of 8')
    # box induction: whole box at phase 2 (all state with -1<=x<=4,-3<=y<=1) as function of current data, runs 2 and 3
    f=[{},{}]
    good_ind=True
    for z in itertools.product(range(8),repeat=3):
        mv,s=start(3,d,[Q[i] for i in z]+[Q[0]],15)
        for t in range(T0,33):
            if t in(17,32):
                k=t//15; B=(frozenset(q for q in mv if -1<=q[0]<=4 and -3<=q[1]<=1),frozenset(s))
                # movers in the box heading out on their own line do not come back: keep all
                good_ind&=f[k-1].setdefault(z[k],B)==B
            mv,s=tick(mv,s)
    print('box at phase 2 is a function of current data; same in runs 2,3:',good_ind,f[0]==f[1])
    # inversion
    st=start(3,d,[Q[5],Q[3],Q[6]],15);x=st
    for t in range(60):x=tick(*x)
    y=x
    for t in range(60):y=back(*y)
    print('inversion',y==st)
    # route, D=6
    D=6
    for region,R in(('three sites',lambda x,y:x==0 and -2<=y<=0),('box |x|<=1',lambda x,y:abs(x)<=1 and -3<=y<=1)):
        for j in(0,1):
            o=set()
            for r in(0,1):
                A,B=[start(D,d,[dict(h=h,j=j,r=r)],21) for h in(0,1)]
                T=set()
                for t in range(T0,21):
                    c=[(frozenset(q for q in X[0] if R(q[0],q[1])),frozenset(q for q in X[1] if R(*q))) for X in(A,B)]
                    if c[0]!=c[1]:T.add(t)
                    A,B=tick(*A),tick(*B)
                o.add(tuple(sorted(T)))
            print(' flip h, D=6,',region,'j',j,'ticks at which it differs',o)
    res=Counter()
    for q in Q:
        for act in('none','flip s_a','toggle copy','both'):
            mv,s=start(D,d,[q],21)
            for t in range(T0,D*2+7):
                if t==1:
                    if act in('flip s_a','both'):s^={(0,-2)}
                    if act in('toggle copy','both'):mv^={(1,-2,'E')}
                if t==D*2+6:w=(0,0) in s
                mv,s=tick(mv,s)
            res[act,'follows j' if w==bool(q['r'] if q['j'] else q['h']) else 'x', 'follows 1-j' if w==bool(q['h'] if q['j'] else q['r']) else 'x']+=1
    print(res)
    # rings
    for n in(45,61,101):
        out=[]
        for K in(1,2,3,5,8):
            out.append((K,all(good(3,d,[Q[(i+7*k)%8] for k in range(K)],15,n=n) for i in range(8))))
        mv,s=start(3,d,[Q[0]],15,n=n);hist=[]
        for t in range(T0,n+3):
            if ((0,n-1) in s)!=(hist[-1][1] if hist else False):hist.append((t-1,(0,n-1) in s))
            mv,s=tick(mv,s,n)
        print('ring',n,out,'mirror made/destroyed at tick',hist)
    # movers present before the start and apparatus ahead of h
    q=dict(h=1,j=1,r=0);mv,s=start(3,d,[q],15);s|={(7,0)};rec=[]
    for t in range(T0,30):
        mv,s=tick(mv,s)
        if (0,0,'W') in mv or (1,0,'W') in mv: rec.append(t+1)
    print('mirror at (7,0), j=1,h=1,r=0: a W-mover near m at ticks',rec)
