# x + sum(w u0) from two disjoint regions, all u0 outside the record known, v0 unknown. Infinite lattice, exact.
import itertools, random, sys, time
from collections import defaultdict
def nb(n):
    for i in range(len(n)):
        for s in (1,-1): yield n[:i]+(n[i]+s,)+n[i+1:]
def A(w,q):
    o=defaultdict(int)
    for n,c in w.items():
        for m in nb(n): o[m]+=c
    return {n:c%q for n,c in o.items() if c%q}
def sub(a,b,q):
    o=defaultdict(int,a)
    for n,c in b.items(): o[n]-=c
    return {n:c%q for n,c in o.items() if c%q}
def pair(w,t,q):           # (f_t, f_{t-1}) with f_0=0, f_1=w, same law
    a,b=dict(w),{}
    for _ in range(t-1): a,b=sub(A(a,q),b,q),a
    return a,b
def solve(rows,target,q):  # w with w.row=0 for all rows and w[target]=1, or None
    piv={}
    for r in rows:
        r=dict(r)
        while r:
            k=max(r,key=lambda n:(n!=target,n))      # target is eliminated last
            if k in piv:
                c=r[k]
                for n,v in piv[k].items():
                    x=(r.get(n,0)-c*v)%q
                    if x: r[n]=x
                    else: r.pop(n,None)
            else:
                i=pow(r[k],-1,q); piv[k]={n:v*i%q for n,v in r.items()}; break
        if target in piv: return None
    w={target:1}; todo=sorted(piv)
    for k in todo:                                    # each row: k is its largest cell
        s=sum(v*w.get(n,0) for n,v in piv[k].items() if n!=k)%q
        if s: w[k]=(-s)%q
    return w
def search(d,q,t,tries,rng,R=2):
    r=(0,)*d; base={}
    def row(n,s):
        if (s,n) not in base:
            z=pair({n:1},s,q)[0] if s>0 else {}
            base[(s,n)]=z
        return base[(s,n)]
    near=[n for n in itertools.product(range(-R,R+1),repeat=d) if sum(map(abs,n))<=R and sum(n)%2==0 and n!=r]
    for k in range(tries):
        w2={r:1}
        if k:
            for n in rng.sample(near,min(len(near),rng.randint(1,8))): w2[n]=rng.randrange(1,q)
        a,b=pair(w2,t,q); B2=set(a)|set(b)
        w1=solve([z for n in B2 for z in (row(n,t),row(n,t-1)) if z],r,q)
        if w1:
            a1,b1=pair(w1,t,q)
            assert w1[r]==1 and not ((set(a1)|set(b1))&B2)
            return k,w2,w1,len(B2),len(set(a1)|set(b1))
    return None
if __name__=="__main__":
    rng=random.Random(4)
    for d in (1,2,3):
        for q in (2,3,5):
            for t in (2,3,4,5):
                t0=time.process_time(); z=search(d,q,t,{1:300,2:200,3:60}[d] if t<5 else 25,rng)
                print("d",d,"q",q,"step",t,"none found" if z is None else ("FOUND try",z[0],"w2",z[1] if len(z[1])<10 else len(z[1]),"w1 size",len(z[2]),z[2] if len(z[2])<12 else "","cells",z[3],z[4]),round(time.process_time()-t0,2),flush=True)
