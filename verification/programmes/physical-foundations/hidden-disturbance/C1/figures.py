"""Numbers quoted in REPORT.md.  Exact."""
import itertools as I
from fractions import Fraction as F
import worlds as M
from worlds import PAIRS,AX,ask,other,coins
def avg(d,ix):
    s=F(0)
    for o,v in d.items():
        x=v
        for i in ix: x*=o[i]
        s+=x
    return s
def subs(ix): return [c for r in range(len(ix)+1) for c in I.combinations(ix,r)]
def size(w,rule):
    """largest error of one rule, measured as in Three.lean"""
    st=w.states(); e=F(0)
    if rule=='start': return max(1-avg(w.single(w.start,('X',)*3),(b,)) for b in range(3))
    for s in st:
        if rule in('sum','product','silent'):
            for p in PAIRS:
                for q in AX:
                    d=w.full(s,p,q)
                    if rule=='product': e=max(e,1-w.sg[p]*avg(d,(0,1,2)))
                    if rule=='silent':
                        d2=w.full(s,p,'Z'); e=max([e]+[abs(avg(d,(*c,*n))-avg(d2,(*c,*n))) for c in ((),(0,),(1,),(2,)) for n in subs((4,5))])
                    if rule=='sum':
                        for i,A in enumerate(AX):
                            b=w.single(s,ask(p,A,q))
                            for c in subs((3,4,5)):
                                e=max(e,abs(avg(d,(i,)+c)-avg(b,p+tuple({3:other(p),4:3,5:4}[x] for x in c))))
        if rule in('gentle pair','gentle overlap','repeatable'):
            for k,p in ((0,(0,1)),(1,(1,2))):
                v=w.read(k,s)
                for q in AX:
                    if rule=='repeatable': e=max(e,1-avg(w.full(v,p,q),(2,4+k)))
                    if rule=='gentle pair': e=max([e]+[abs(avg(w.full(v,p,q),c+n)-avg(w.full(s,p,q),c+n)) for c in ((),(0,),(1,),(2,)) for n in subs((3,5-k))])
                    if rule=='gentle overlap': Q=ask(p,'Z',q); e=max([e]+[abs(avg(w.single(v,Q),c)-avg(w.single(s,Q),c)) for c in subs((0,1,2,4-k))])
        if rule=='turn':
            v=w.turn(s,0)
            for q in I.product(AX,repeat=3):
                a,g=M.BACK[q[0]]
                for c in subs((0,1,2,3,4)): e=max(e,abs(avg(w.single(v,q),c)-(g if 0 in c else 1)*avg(w.single(s,(a,)+q[1:]),c)))
    return e
ws={w.name:w for w in M.ws}
q=ws['quantum bodies']; two=q.read(1,q.read(0,q.start))
d=q.single(two,('X',)*3); zz=[avg(q.full(two,p,'Z'),c) for p,c in zip(PAIRS,((2,4),(2,4,5),(2,5)))]
print('quantum, after both readings: XXX',avg(d,(0,1,2)),' ZZ with notes',zz,' sum 2XXX+ZZ+ZZ+ZZ in the runs noted +,+:',2+sum(zz))
t=q.turn(two,0)
for s in (two,t):
    print('  even full comparison of 12 on it: least chance',min(M.full_from_singles(q.single,M.EVEN)(s,(0,1),'Y').values()),'(in runs of one pair of notes: times 4)')
sizes={}
for n,r in [('settled answers X, Y, Z','product'),('settled bits, Y = XZ','turn'),('only Z can be made sure','start'),('labels','sum'),('comparison by two single readings','gentle pair'),('fresh links','gentle overlap'),('worthless notes','repeatable'),('meddling question','silent')]:
    sizes[r]=size(ws[n],r)
print('size of the one broken rule:',{k:str(v) for k,v in sizes.items()})
e=1/sum(1/v for v in sizes.values())
print('mixing these eight even worlds: every rule off by at most',e,'=',round(float(e),4),'; theorem: some rule off by at least 2/41 =',round(2/41,4))
w=ws['fresh links']; best=max(2*avg(w.single(s,('X',)*3),(0,1,2))+sum(avg(w.full(s,p,'Z'),(2,)) for p in PAIRS) for s in w.states())
print('fresh links: largest 2XXX+ZZ+ZZ+ZZ over reached preparations, unsorted:',best)
# two bodies: renaming Y of body 1 turns every odd world into an even one (sign of Y flipped, quarter turn run backwards)
# four bodies: swap.  Links 12 and 34, full comparison of 23: each letter of 14 is the product of the three
print('swap: sign of 14 for like bodies:',{s:{(x12*x23*x34)*(y12*y23*y34)*(s*x12*y12*s*x23*y23*s*x34*y34) for x12,y12,x23,y23,x34,y34 in coins(6)} for s in (1,-1)})
