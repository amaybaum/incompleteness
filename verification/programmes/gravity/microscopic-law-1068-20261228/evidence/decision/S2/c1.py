import sys
def kernels(q,d,t):
    # forms: x_s(0) = sum A_s(n) x_0(n) + sum B_s(n) x_{-1}(n)
    def step(a,b):
        r={}
        for n,c in a.items():
            for i in range(d):
                for e in(1,-1):
                    k=list(n);k[i]+=e;k=tuple(k);r[k]=(r.get(k,0)+c)%q
        for n,c in b.items(): r[n]=(r.get(n,0)-c)%q
        return {k:v for k,v in r.items() if v}
    o=(0,)*d
    A=[{}, {o:1}]; B=[{o:1},{}]      # ticks -1,0
    for s in range(t):
        A.append(step(A[-1],A[-2])); B.append(step(B[-1],B[-2]))
    return A[1:],B[1:]
class Basis:
    def __init__(s,q): s.q=q; s.p={}; s.r=0
    def add(s,v):
        q=s.q
        v=dict(v)
        while v:
            k=max(v)
            if k not in s.p:
                inv=pow(v[k],-1,q); s.p[k]={a:c*inv%q for a,c in v.items()}; s.r+=1; return True
            c=v[k]
            for a,x in s.p[k].items():
                y=(v.get(a,0)-c*x)%q
                if y: v[a]=y
                else: v.pop(a,None)
        return False
class Basis2:
    def __init__(s): s.p={}; s.r=0
    def add(s,v):
        while v:
            k=v.bit_length()
            w=s.p.get(k)
            if w is None: s.p[k]=v; s.r+=1; return True
            v^=w
        return False
def form(K,s,n,q,N,d):
    A,B=K; out={}
    for src,off in((A[s],0),(B[s],1)):
        for k,c in src.items():
            idx=0
            for i in range(d): idx=idx*N+(k[i]+n[i]+N//2)
            out[2*idx+off]=c
    if q==2:
        v=0
        for a in out: v|=1<<a
        return v
    return out
def rank(cells,t,q,K,N,d,basis=None):
    b=Basis2() if q==2 else Basis(q)
    if basis: b.p=dict(basis.p); b.r=basis.r
    for s in range(t+1):
        for n in cells: b.add(form(K,s,n,q,N,d))
    return b
def box(W,m,d):
    if d==1: return[(m[0]+i,) for i in range(W)]
    return[(m[0]+i,m[1]+j) for i in range(W) for j in range(W)]
def dep(W,m,t,q,K,d):
    N=2*(t+W+max(abs(x) for x in m))+5
    b0=rank(box(W,(0,)*d,d),t,q,K,N,d)
    b=rank(box(W,m,d),t,q,K,N,d,b0)
    return 2*b0.r-b.r
if __name__=="__main__":
    q=int(sys.argv[1]); mode=sys.argv[2]
    if mode=="ctl":
        K=kernels(q,1,14); print("d=1 q",q,[(m,dep(2,(m,),14,q,K,1)) for m in(4,8,12)],flush=True)
        for P in(2,3,4):
            K=kernels(q,2,2*P+2);N=6*P+9
            c=[(0,0),(P,0),(-P,0),(0,P),(0,-P)]
            r=rank(c,2*P,q,K,N,2).r; r1=rank(c[:1],2*P,q,K,N,2).r
            print("five cells q",q,"P",P,"deficit",5*r1-r,flush=True)
    else:
        W=int(sys.argv[3])
        for t in map(int,sys.argv[4].split(",")):
            K=kernels(q,2,t); L=[]
            ms=[(a,b) for a in range(max(1,W-1),2*W+2) for b in range(a+1)]
            if W==2: ms+=[(12,0),(12,5),(12,12)]
            for m in ms:
                x=dep(W,m,t,q,K,2)
                if x: L.append((m,x))
            print("q",q,"W",W,"t",t,"tested",len(ms),"max m1 tested",max(a for a,b in ms),"dependent:",L,flush=True)
