"""tfollow.py design.json : inside of a tube, both contents; every single flip in the region where they differ (at any tick) and of the store: what becomes of it. Exact, sparse."""
import sys,json,itertools as I
NB=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
class Tube:
    def __init__(s,d):
        s.d=d; s.wx,s.wy,s.o,s.pz=d['wx'],d['wy'],d['o'],d['pz']; s.f={tuple(w):v for w,v in d['phase']}; m={tuple(p) for p in d['medium']}
        s.M=[{(x,y,z):int((x,y,z) in m) for x in range(s.wx) for y in range(s.wy) for z in range(s.pz)}]
        for t in range(4): c=s.M[-1]; s.M.append({p:(v^(2<=sum(s.med((p[0]+a,p[1]+b,p[2]+e),t) for a,b,e in NB)<=4) if (sum(p)+t+s.o)%2 else v) for p,v in c.items()})
        s.ok=s.M[4]==s.M[0]; s.h=d['h']; st=[tuple(p) for p in d['store']]; s.store=st; s.H=[]
        lo=min([p[2] for c in d['contents'] for p in c]+[0])-0; 
        e=d.get('ext',4); reg=[(x,y,z) for x in range(s.wx) for y in range(s.wy) for z in range(-e,s.h+e)]
        zs=set(range(-d['E'],s.h+d['E'])) if 'E' in d else None
        for c in d['contents']:
            c={tuple(p) for p in c}; D=frozenset(p for p in ((x,y,z) for x in range(s.wx) for y in range(s.wy) for z in (zs if zs is not None else range(0,s.h))) if (p in c)!=bool(s.med(p,0))) if (zs is not None or not d.get('stonly')) else None
            h=[D]
            for t in range(4): h.append(s.step(h[-1],t))
            s.ok&=h[4]==h[0]; s.H.append(h)
    def med(s,p,t):
        if 0<=p[0]<s.wx and 0<=p[1]<s.wy: return s.M[t%4][p[0],p[1],p[2]%s.pz]
        t%=4; return s.f[p[0],p[1]]^((p[2]+sum((sum(p)+u+s.o)%2 for u in range(t)))%2)
    def ins(s,p): return 0<=p[0]<s.wx and 0<=p[1]<s.wy
    def step(s,D,t):
        cand={(p[0]+a,p[1]+b,p[2]+e) for p in D if (sum(p)+t+s.o)%2==0 for a,b,e in NB}; out=set(D)
        for p in cand:
            if not s.ins(p): continue
            a=b=0
            for q in NB: z=(p[0]+q[0],p[1]+q[1],p[2]+q[2]); v=s.med(z,t); b+=v; a+=v^(z in D)
            if (2<=a<=4)!=(2<=b<=4): out^={p}
        return frozenset(out)
    def follow(s,q,p,t0,N=120,cap=150):
        """changed cells: core (|z| small) and movers. leaves: two times t, t+P with all cells below z=-Z shifted by -P, all above by +P, nothing between, gap wide"""
        H=s.H[q]; D=H[t0]^{p}; hist={}; seen={}
        for t in range(t0,N):
            D=s.step(D,t); E=D^H[(t+1)%4]; hist[t+1]=E
            if len(E)>cap: return ('spreads',t+1,len(E))
            if (t+1)%4: continue
            for P in (4,8):
                old=hist.get(t+1-P)
                if old is None or P%s.pz: continue
                up=[c for c in old if c[2]>2*P+s.h+6]; dn=[c for c in old if c[2]<-(2*P+6)]; mid=old-set(up)-set(dn); 
                if len(up)+len(dn)+len(mid)==len(old) and {(a,b,z+P) for a,b,z in up}|{(a,b,z-P) for a,b,z in dn}|mid==E:
                    nearstore=any(-7-P<=c[2]<=s.h+6+P for c in up+dn)
                    if not nearstore: return ('leaves' if not mid else 'pulses, %d cells stay changed'%len(mid),t+1,(len(up),len(dn)),sorted({c[:2] for c in up+dn}))
            k=(t+1)%4,E
            if k in seen and seen[k]<t+1: return ('returns',t+1-seen[k],len(E))
            seen[k]=t+1
        return ('undecided',N,len(E))
def report(fn,ext):
    d=json.load(open(fn)); d['E']=ext; T=Tube(d); print(fn.split('/')[-1],'rests exactly:',T.ok); A,B=T.H
    dif=set().union(*[A[t]^B[t] for t in range(4)]); d0=A[0]^B[0]; print(' cells where A and B differ at tick 0:',len(d0),'at some tick:',len(dif)); reg=sorted(dif|set(T.store),key=lambda p:(p[2],p)); res={}
    for p in reg:
        rr=[]
        for q in (0,1):
            for t0 in range(4):
                if (sum(p)+t0+T.o)%2==0: rr.append(T.follow(q,p,t0))
        res[p]=rr
    return T,res
if __name__=='__main__':
    T,res=report(sys.argv[1],int(sys.argv[2]))
    for p,r in res.items(): print('  ',p,'STORE' if p in T.store else '',[x[0]+(' %s'%(x[2],) if x[0]!='leaves' else '') for x in r])
