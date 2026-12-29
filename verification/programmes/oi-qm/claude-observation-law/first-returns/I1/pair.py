import itertools,sys
from collections import Counter,defaultdict
sg=lambda a:(a>0)-(a<0)
def orbits(R):
    good={}
    orb=[]
    B=2*R+4
    for r in range(-R,R+1):
        for w in range(-B,B+1):
            if (r,w) in good: continue
            s=(r,w);path=[]
            while abs(s[0])<=R and s not in path:
                path.append(s); w2=s[1]-2*sg(s[0]); s=(s[0]+w2,w2)
            if s==(r,w) and path:
                for p in path: good[p]=len(orb)
                orb.append(path)
    return good,orb
def step(xs,vs,R,on=1):
    F=[sum(sg(y-x) for y in xs if 1<=abs(y-x)<=R)*on for x in xs]
    vs=[v+f for v,f in zip(vs,F)]
    return [x+v for x,v in zip(xs,vs)],vs
if __name__=="__main__":
    for R in range(1,9):
        g,o=orbits(R)
        print("R",R,"bound states",len(g),"orbits",len(o),"periods",sorted(Counter(len(p) for p in o).items()),"max|w|",max(abs(s[1]) for s in g),"even w",sum(1 for s in g if s[1]%2==0))
    R=3; g,o=orbits(R)
    print("R=3 orbits:",[ (i,p) for i,p in enumerate(o)])
    # control i, iv
    print("F=0 pair from r=1,w=1 after 20:",end=" ")
    xs,vs=[1,0],[1,0]
    for _ in range(20): xs,vs=step(xs,vs,R,0)
    print(xs[0]-xs[1])
    bad=0;held=0;tot=0
    for (r,w) in g:
        for dl in range(-8,9):
            xs,vs=[r,0],[w+dl,0]
            m=0
            for _ in range(300):
                xs,vs=step(xs,vs,R); m=max(m,abs(xs[0]-xs[1]))
            tot+=1; h=(m<=R); held+=h
            if h!=((r,w+dl) in g): bad+=1
    print("kick control: tested",tot,"held",held,"mismatch",bad)
    # collisions
    def split(xs,vs):
        # returns (lone, pair) if separated and receding
        for k in range(3):
            i,j=[q for q in range(3) if q!=k]
            if abs(xs[i]-xs[j])<=R and (xs[i]-xs[j],vs[i]-vs[j]) in g:
                d=2*xs[k]-xs[i]-xs[j]; rel=2*vs[k]-vs[i]-vs[j]
                if abs(d)>6*R and d*rel>0: return k,(i,j)
        s=sorted(range(3),key=lambda q:xs[q])
        a,b,c=s
        if xs[b]-xs[a]>R and xs[c]-xs[b]>R and vs[a]<=vs[b]<=vs[c]: return 'free',None
        return None
    print("u P | n same_elastic same_velchanged other_orbit exchange free undecided | survive% maxT distinct_out")
    allout=Counter()
    for P in (0,1):
        for u in range(1,9):
            C=Counter();mt=0;outs=Counter();n=0
            for (r,w),oi in g.items():
                if (w-P)%2: continue
                per=len(o[oi]); v2=(P-w)//2; v1=v2+w
                for off in range(u*per):
                    xs=[0,r,-(4*R+2)-off]; vs=[v2,v1,u]
                    if 2*u<=P: continue
                    # particle0 at 0 with v2, particle1 at r with v1
                    n+=1; t=0
                    while True:
                        res=split(xs,vs) if t>0 else None
                        if res and t>2: break
                        if t>5000: res=('und',None);break
                        xs,vs=step(xs,vs,R); t+=1
                    assert sum(vs)==P+u
                    mt=max(mt,t)
                    k,pr=res
                    if k in('und','free'): C[k]+=1
                    elif k==2:
                        i,j=1,0
                        o2=g[(xs[1]-xs[0],vs[1]-vs[0])]
                        if o2==oi: C['same_el' if vs[2]==u else 'same_vel']+=1
                        else: C['other']+=1
                        outs[(o2,vs[2])]+=1
                    else:
                        C['exch']+=1; i,j=pr
                        outs[('x',g[(xs[i]-xs[j],vs[i]-vs[j])],vs[k])]+=1
            if n:
                sv=n-C['free']-C['und']
                print(u,P,"|",n,C['same_el'],C['same_vel'],C['other'],C['exch'],C['free'],C['und'],"| %.1f"%(100*sv/n),mt,len(outs))
                allout.update(C)
    print("total",dict(allout))
    # cell law control
    m=31;Lr=400;h=m//2
    def cellstep(n):
        rho=Counter(x for x,v in n)
        out=set()
        for x,v in n:
            F=sum((rho[(x+k)%Lr]-rho[(x-k)%Lr]) for k in range(1,R+1))
            v2=(v+F+h)%m-h
            out.add(((x+v2)%Lr,v2))
        assert len(out)==len(n); return out
    def cellinv(n):
        a=[((x-v)%Lr,v) for x,v in n]; rho=Counter(x for x,v in a); out=set()
        for x,v in a:
            F=sum((rho[(x+k)%Lr]-rho[(x-k)%Lr]) for k in range(1,R+1)); out.add((x,(v-F+h)%m-h))
        return out
    bad=0;c=0
    for (r,w) in list(g):
        for u in (2,5):
            v2=(w%2-w)//2; xs=[100,100+r,60];vs=[v2,v2+w,u]
            if len(set(zip(xs,vs)))<3: continue
            n0=n=set(zip(xs,vs));c+=1
            for _ in range(40): n=cellstep(n); xs,vs=step(xs,vs,R)
            if n!=set((x%Lr,v) for x,v in zip(xs,vs)): bad+=1
            for _ in range(40): n=cellinv(n)
            if n!=n0: bad+=1
    print("cell-law control: runs",c,"mismatches",bad)
