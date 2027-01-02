# O3: what each fresh signal must satisfy; rubbish; exposure
from w import *
from collections import Counter,defaultdict
def bits(n,**k):
    "for bit 0/1: is the carrier right after every period (columns, exact ray); marks at end"
    o=[]
    for b in(0,1):
        w=world(b,n,**k);r=[]
        for j in range(1,n+1):
            c,ry,T=carrier(j);w.run(T-w.t);r.append(w.has(c,ry)==bool(b))
        w.run(30);o.append((''.join('.x'[not q] for q in r),len(w.marks())))
    return o
def main(out=print):
    n=6;J=1;res={}
    for nm,*_ in FRESH:
        row={}
        for lab,k in [('missing',dict(skip=[(J,nm)]))]+[('shift %+d'%s,dict(shift={(J,nm):s})) for s in(1,-1,2,-2,4,-4)]:
            row[lab]=bits(n,**k)
        res[nm]=row
        out(nm,{a:(b[0][0],b[1][0]) for a,b in row.items()})
    return res
def rubbish(n=6):
    out={}
    for b in(0,1):
        w=world(b,n);w.run(26*n+60);m=w.marks();o=w.marks(True)
        R=Counter();L=Counter()
        for x,y,z in m:
            if (x,y,z-1) in o:R[x,y]+=1
            elif (x,y,z+1) in o:L[x,y]+=1
            else:R['?']+=1
        out[b]=(R,L)
    return out
if __name__=='__main__':
    print('fresh signal of period 2 changed; string: periods 1..6, x = carrier wrong; (bit 0, bit 1)')
    main()
    for b,(R,L) in rubbish().items():
        print('bit',b,'right movers',sum(R.values()),'left movers',sum(L.values()));print(sorted(R.items(),key=lambda q:-q[0][1]));print(sorted(L.items(),key=lambda q:-q[0][1]))
    # columns used by period j that carry signals/rubbish of other periods
    use=defaultdict(set)
    n=6
    for j,nm,c,v in fresh(n):use[c].add(j)
    print('columns through which fresh signals of several periods fall',{c:s for c,s in use.items() if len(s)>1})
