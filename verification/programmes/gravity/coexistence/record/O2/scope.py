# which harmless-singles patterns with a travelling single error satisfy the hypotheses of the two Lean theorems (one parity half; gauge-free form)?
import sys,collections
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda p,q:(p[0]+q[0],p[1]+q[1],p[2]+q[2])
def ana(V,lat,s,P):
    a,b,c,d,e,f=lat
    def col(p,mem={}):
        x,y,z=p;k=z//f;z-=k*f;x-=k*d;y-=k*e;k=y//c;y-=k*c;x-=k*b;return s>>((z*c+y)*a+x%a)&1
    cells=[(x,y,z) for z in range(f) for y in range(c) for x in range(a)]
    bal=lambda p,fl=():2<=sum(col(add(p,n))^(add(p,n) in fl) for n in N)<=4
    if not all(bal(p) for p in cells): return ('not balanced',)
    r=set();line=False;stair=False
    for p in cells:
        for ax in range(3):
            E=N[2*ax];sd=[n for i,n in enumerate(N) if i//2!=ax]
            pt=lambda k:(p[0]+k*E[0],p[1]+k*E[1],p[2]+k*E[2])
            def isline(q):
                for k in range(2*V):
                    g=(q[0]+k*E[0],q[1]+k*E[1],q[2]+k*E[2]);A=col(add(g,E))
                    if col(add(g,tuple(-t for t in E)))!=A or any(col(add(g,n))==A for n in sd): return False
                return True
            if not isline(p): continue
            line=True
            on=lambda q,o:all(q[i]==o[i] for i in range(3) if i!=ax)
            for n in sd:
                u=add(p,n)
                # Clear for u: cells next to the line or to u, off the line
                ok=True
                per=range(-1,2*V)
                cand=[add(pt(k),m) for k in per for m in sd]+[add(u,m) for m in N]
                for v in cand:
                    if on(v,p): continue
                    L=[add(v,m) for m in N if on(add(v,m),p)];U=[u] if sum(abs(v[i]-u[i]) for i in range(3))==1 else []
                    if not(bal(v,L) and bal(v,U) and bal(v,L+U)): ok=False;break
                if ok: r.add('I')
                if isline(u):
                    ok=True
                    for v in [add(pt(k),m) for k in per for m in sd]+[add(add(pt(k),n),m) for k in per for m in sd]:
                        if on(v,p) or on(v,u): continue
                        L=[add(v,m) for m in N if on(add(v,m),p)];U=[add(v,m) for m in N if on(add(v,m),u)]
                        if not(bal(v,L) and bal(v,U) and bal(v,L+U)): ok=False;break
                    if ok: r.add('II')
    return ('straight line' if line else 'no straight line','+'.join(sorted(r)) or 'neither theorem')
if __name__=='__main__':
    for fn in sys.argv[1:]:
        C=collections.Counter()
        for l in open(fn):
            w=list(map(int,l.split()))
            C[ana(w[0],w[1:7],w[7],w[8])]+=1
        print(fn,dict(C))
