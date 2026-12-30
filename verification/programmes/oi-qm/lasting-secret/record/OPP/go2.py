from layer import *
W2=start(4,[link(4,0,2,'q'),link(4,1,3,'q')]); w=Layer(4,W2,16); T=lambda a:('t',a); C_=lambda a,b:('c',a,b)
row=[[T(0),T(1)],[],[T(1),C_(0,1),T(1),T(0),T(1)]]; col=[[T(2)],[T(3)],[C_(2,3),T(2)]]
def sheet(w,r,order):
    C=collections.Counter()
    for h in w.start():
        for o in r: h=w.act(h,o)
        R=()
        for c in order:
            for o in col[c]: h=w.act(h,o)
            R+=w.shown(h)[2:]
            for o in col[c][::-1]: h=w.act(h,o)
        C[R]+=1/16
    return C
for nm,v in(('layer',w),('ordinary',Ordinary(4,[(0,2),(1,3)]))):
    v.__dict__.setdefault('N',16)
    print(nm,'outside notes, all columns with undoing: signal between rows',[[round(tv(sheet(v,row[a],o),sheet(v,row[b],o)),3) for a,b in((0,1),(0,2),(1,2))] for o in((0,1,2),(1,2,0),(2,1,0))])
# decide, far acts, decide back
Ws=start(4,[link(4,0,2,'s4'),blank(4,1),blank(4,3)]); Wq=start(4,[link(4,0,2,'q'),blank(4,1),blank(4,3)])
for nm,W in(('quantum',Wq),('S=4',Ws)):
    v=Layer(4,W,16)
    for back in(1,0):
        rng=random.Random(3); wr=sg=0;N=300
        for _ in range(N):
            g=lambda cs,k:[rng.choice([T(rng.choice(cs)),('f',rng.choice(cs)),C_(*cs),C_(*cs[::-1])]) for _ in range(k)]
            c,a=rng.choice([(2,3),(3,2)]); f=rng.choice([T(a),T(a)]); pre=g((2,3),3); far=g((0,1),3); post=g((2,3),3)
            pl=pre+[('d',c,f)]+far+([('d',c,f)] if back else [])+[T(c)]+post
            r=run(v,pl); wr+=tv(r,exact(4,W,pl))>1e-7
            own=pre+[('d',c,f)]+([('d',c,f)] if back else [])+[T(c)]+post
            sg+=tv(marg(r,(2,3)),marg(run(v,own),(2,3)))>1e-9
        print(nm,'decided back' if back else 'CONTROL not decided back',': wrong',wr,'signals',sg,'of',N)
