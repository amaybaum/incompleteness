# D21: all characters in a W-box at once, q=2, one bit per character (cells hold big integers)
import itertools,sys
def run(d,W,T):
    B=list(itertools.product(range(W),repeat=d));n=len(B);K=1<<2*n;full=(1<<K)-1;var=[]
    for i in range(2*n): # truth table of bit i
        b=1<<i;pat=((1<<b)-1)<<b;s=2*b
        while s<K:pat|=pat<<s;s*=2
        var.append(pat)
    u=dict(zip(B,var[:n]));v=dict(zip(B,var[n:]));only_y=full
    for a in var[:n]:only_y&=~a          # characters of the present field alone (u=0)
    nonzero=full&~1;out=[];sl=[]
    for t in range(T+1):
        ins=nonzero
        for ax in range(d):
            r={}
            for f in(u,v):
                for c,z in f.items():r[c[ax]]=r.get(c[ax],0)|z
            lo,hi=min(r),max(r);ok=0
            for a in range(lo,hi-W+2):
                o=0
                for j,z in r.items():
                    if not a<=j<a+W:o|=z
                ok|=full&~o
            ins&=ok
        out.append(bin(ins).count('1'))
        o=0
        for z in u.values():o|=z
        sl.append(bin(only_y&nonzero&~o).count('1')) # still a function of the field alone
        w=dict(u)
        for c,z in v.items():
            if z:
                for ax in range(d):
                    for s in(1,-1):
                        e=c[:ax]+(c[ax]+s,)+c[ax+1:];w[e]=w.get(e,0)^z
        u,v=v,w
    print("d",d,"W",W,"characters inside a W-box by tick",out,"| field-only",sl,flush=True)
run(2,2,8);run(2,3,10);run(3,2,7);run(1,3,12)
