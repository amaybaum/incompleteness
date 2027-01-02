import itertools, random, collections, sys
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(A,B,bg,S):
    u,v=bg; h=(6*v in S); c=collections.Counter((x+a,y+b,z+d) for x,y,z in B for a,b,d in E)
    C=set(A)
    for r,m in c.items():
        if ((6-m if v else m) in S)!=h: C^={r}
    return B,frozenset(C),(v,u^h)
def evo(A,B,bg,S,T,cap=300):
    A,B=frozenset(A),frozenset(B)
    for t in range(T):
        A,B,bg=step(A,B,bg,S)
        if len(A)+len(B)>cap: return None
    return A,B
def mv(s,w): return frozenset((x+w[0],y+w[1],z+w[2]) for x,y,z in s)
def bodies(S,bg,P=36,K=3,box=3):
    "smallest exactly recurrent unmoved bodies in one parity world"
    out=[];cells=list(itertools.product(range(box),repeat=3));seen=set()
    for k in range(1,K+1):
        for s in itertools.combinations(cells,k):
            m=tuple(min(c[i] for c in s) for i in range(3))
            if m!=(0,0,0): continue
            for par in (0,1):
                a=frozenset(c for c in s if (sum(c)+par)%2); b=frozenset(s)-a
                A,B,g=a,b,bg
                for t in range(1,P+1):
                    A,B,g=step(A,B,g,S)
                    if len(A)+len(B)>150: break
                    if (A,B,g)==(a,b,bg): out.append((a,b,t));break
    return out
def test(S,bg,M,w,p,T=60,n=10,maxb=12,seed=3):
    rng=random.Random(seed); bs=bodies(S,bg); print("S",S,"recurrent bodies with <=3 cells in a 3-cube:",len(bs),"periods",dict(collections.Counter(t for _,_,t in bs)),flush=True)
    if not bs: return
    rng.shuffle(bs); res=collections.Counter(); exs={}
    par=sum(M[1][0])%2 # current-slice parity of mover
    for a,b,t in bs[:maxb]:
        for tr in itertools.product(range(-2,3),repeat=3):
            # mover starts k periods before
            k=3; sh=tuple(tr[i]-k*w[i] for i in range(3))
            Ma,Mb=mv(M[0],sh),mv(M[1],sh)
            q=next(iter(b)) if b else None
            pb=(sum(q)%2) if q else (sum(next(iter(a)))+1)%2
            if (sum(next(iter(Mb)))%2)!=pb: continue
            if (Ma|Mb)&(a|b): continue
            # must be separate at the start: distance >2
            if min(sum(abs(i-j) for i,j in zip(c,e)) for c in Ma|Mb for e in a|b)<=2: continue
            r=evo(Ma|a,Mb|b,bg,S,T); f1=evo(Ma,Mb,bg,S,T); f2=evo(a,b,bg,S,T)
            if r is None: kind="grows"
            elif r==(f1[0]^f2[0],f1[1]^f2[1]): kind="no effect"
            else:
                body=f2[0]<=r[0] and f2[1]<=r[1]
                kind="changed, finite" + (", body intact" if body else "")
                exs.setdefault(kind,(sorted(a),sorted(b),t,tr,len(r[0])+len(r[1])))
            res[kind]+=1
    print("   collisions after",T,"ticks:",dict(res)); 
    for k,v in exs.items(): print("     e.g.",k,v)
if __name__=="__main__":
    T1=([(0,1,0),(1,1,1),(1,2,0)],[(1,1,0)])
    import raw
    test((0,1,5),(0,1),raw.A015,(1,-1,-1),3)
    test((0,1,4,5),(0,1),([(1,0,0),(1,1,1),(2,0,1)],[(1,0,1)]),(-1,-1,1),3)
    test((0,1,3,5),(0,1),raw.A0135,(0,0,-2),6)
    test((0,1,3,4,5),(0,1),([(0,0,1),(0,2,1),(1,1,1)],[(0,1,1)]),(-2,0,0),6)
