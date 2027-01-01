"""Check the fixed-shift correction on full raw triples and unused replies."""
from fractions import Fraction as F
from itertools import product
import json
from frontier import S,add,sumto,tv,glue,law,scripts,c,D,s,gap

def build(shift):
    if shift<=gap:
        return scripts(shift/gap)[0]
    # Fill the unused remote reply with an independent fair sign.
    def emit(y,table):
        p={}
        for (i,j,w),weight in table.items():
            for r,spare in product(S,repeat=2):
                z,x=(w,spare) if y==0 else (spare,-r*w)
                add(p,(r,i,j,z,x),weight/4)
        assert sum(p.values())==1
        return p
    z={}
    frac=min(F(1),(shift-gap)/(1-c))
    for (i,j,w),wt in glue(0,c,D*s).items():
        add(z,(i,j,w),(1-frac)*wt)
        add(z,(i,i,w),frac*wt)
    x={}
    agree=min(F(16,25),1-shift)
    for w in S:
        add(x,(1,1,w),agree/2)
        add(x,(w,-w,w),(1-agree)/2)
    return emit(0,z),emit(1,x)

def run(t):
    p=build(t)
    raw=[tv(law(u,y),sumto(p[y],lambda r,i,j,k,l:(r,i if u==1 else j,k if y==0 else l)))
         for u,y in product(S,range(2))]
    flag=[sum(w for (r,i,j,k,l),w in row.items() if i!=j) for row in p]
    assert flag[1]-flag[0]==t
    assert max(raw)==max(0,(gap-t)/4,(t-F(9,25))/2)
    return str(max(raw))

if __name__=='__main__':
    trials=[run(F(j,400)) for j in range(401)]
    print(json.dumps(dict(checked=len(trials),tv_at_0_16_36_100_percent=[trials[i] for i in [0,64,144,400]]),sort_keys=True))
