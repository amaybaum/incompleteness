import sys,json;sys.path.insert(0,'SEC');from leave import *
for f in ('2_2_4','2_4_6','3_4_4','4_4_4'):
    d=json.load(open(f'SEC/tube_{f}.json'));m=Med(d);w=d['w'];D0={tuple(c) for c in d['Dcells']};D=set(D0)
    for t in range(4): D=m.step(D,t)
    fr=0;L=d['CR'][0]
    out=[(x,y) for x in range(L) for y in range(L) if not(x<w and y<w)]
    lv=0
    for q in D0:
        for tf in range(4):
            X=set();
            for t in range(tf): X=m.step(X,t)
            X^={q};t=tf
            while t<24: X=m.step(X,t);t+=1
            r=escape(m,X,24,box(D0),8) if len(X)<60 else None; lv+=bool(r)
    print(f,'A returns',not m.ret,'B returns',D==D0,'cells differing',len(D0),'flips of A that leave as pulses',lv,'of',4*len(D0))
