# general form of Source II: two wires r_i, u_i = r_i + d (any lattice path), each cell reacting exactly to its two wire neighbours,
# contacts between the wires only r_i - u_i, every other cell balanced under all flips of wire cells next to it.
import sys,collections,itertools
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda p,q:(p[0]+q[0],p[1]+q[1],p[2]+q[2]); sub=lambda p,q:(p[0]-q[0],p[1]-q[1],p[2]-q[2])
def ana(V,lat,s):
    a,b,c,d,e,f=lat
    def cid(p):
        x,y,z=p;k=z//f;z-=k*f;x-=k*d;y-=k*e;k=y//c;y-=k*c;x-=k*b;return (z*c+y)*a+x%a
    col=lambda p:s>>cid(p)&1
    cells=[(x,y,z) for z in range(f) for y in range(c) for x in range(a)]
    I={}
    for p in cells:
        v=[col(add(p,n)) for n in N];S=sum(v)
        if not 2<=S<=4: return 'not balanced'
        I[cid(p)]=[] if S==3 else [n for n,x in zip(N,v) if x==(S==2)]
    inp=lambda p:[add(p,n) for n in I[cid(p)]]
    straight=False;res=set()
    for p in cells:
        if not inp(p): continue
        # follow the wire both ways, 3V steps
        def walk(q,prev,n):
            L=[]
            for _ in range(n):
                L.append(q);w=inp(q)
                if len(w)!=2 or prev not in w: return None
                prev,q=q,[x for x in w if x!=prev][0]
            return L
        n=2*V+4;w=inp(p);A=walk(w[0],p,n);B=walk(w[1],p,n)
        if A is None or B is None: continue
        W=A[::-1]+[p]+B
        if len(set(W))<len(W): res.add('loop');continue
        if W[0]==W[-1]: continue
        st=all(sub(W[i+1],W[i])==sub(W[1],W[0]) for i in range(len(W)-1))
        for dd in N:
            U=[add(q,dd) for q in W]
            if set(U)&set(W): continue
            if any(set(inp(U[i]))!={U[i-1],U[i+1]} for i in range(1,len(W)-1)): continue
            wi={q:i for i,q in enumerate(W)};ui={q:i for i,q in enumerate(U)}
            ok=all(ui.get(add(W[i],m),i)==i for i in range(len(W)) for m in N)
            ok=ok and all(wi.get(add(W[i],m),i-1) in(i-1,i+1) for i in range(len(W)) for m in N)
            if not ok: continue
            core=[q for q in W[4:-4]+U[4:-4]];ok=True
            for v in {add(q,m) for q in core for m in N}-set(W)-set(U):
                h=[add(v,m) for m in N if add(v,m) in wi or add(v,m) in ui]
                S=sum(col(add(v,m)) for m in N)
                o=sum(col(x) for x in h);zz=len(h)-o
                if S-o<2 or S+zz>4: ok=False;break
            if ok: res.add('straight pair' if st else 'bent pair')
        res.add('straight wire' if st else 'bent wire')
    return '+'.join(sorted(res)) or 'no wire'
for fn in sys.argv[1:]:
    C=collections.Counter()
    for l in open(fn):
        w=list(map(int,l.split()));C[ana(w[0],w[1:7],w[7])]+=1
    print(fn,dict(C))
