"""raw rule in 3-D (dict of excited cells), 4-cell device: which functions of (a,b) are copied, at which tick, by which cut"""
import itertools as I
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(p,c,add=False):
    n={}
    for r in c:
        for d in D: s=(r[0]+d[0],r[1]+d[1],r[2]+d[2]); n[s]=n.get(s,0)+1
    f=(lambda m:m%2) if add else (lambda m:(m+1)//3%2)
    return c,frozenset({s for s,m in n.items() if f(m)}^set(p))
def run(P,C,T,add=False):
    out=[(frozenset(P),frozenset(C))]
    for _ in range(T): out.append(step(*out[-1],add))
    return out
FUN={'a':lambda a,b:a,'b':lambda a,b:b,'parity':lambda a,b:a^b,'both':lambda a,b:(a,b)}
def device(n,src,known,first,T,add=False):
    """row 0..n-1, one world: cell x holds its newer slot at tick 0 if (x+first) even, else older. src=(i,j), known={cell:value}"""
    W={}
    for a,b in I.product((0,1),repeat=2):
        v=dict(known); v[src[0]]=a; v[src[1]]=b
        P=[(x,0,0) for x in v if v[x] and (x+first)%2]; C=[(x,0,0) for x in v if v[x] and not (x+first)%2]
        W[a,b]=run(P,C,T,add)
    return W
def copied(W,cells,T):
    res={k:[] for k in FUN}
    for t in range(T):
        for m in range(1,2**len(cells)//2):
            sd=[[c for i,c in enumerate(cells) if (m>>i&1)==s] for s in (0,1)]
            for k,f in FUN.items():
                ok=True
                for part in sd:
                    seen={}
                    for ab,w in W.items():
                        vw=tuple((c in w[t][0],c in w[t][1]) for c in part)
                        if seen.setdefault(vw,f(*ab))!=f(*ab): ok=False
                if ok: res[k].append((t,sd))
    return res
if __name__=='__main__':
    W=device(4,(0,3),{1:1,2:1},0,14); cells=[(x,0,0) for x in range(4)]
    print('period 12:',all(w[12]==w[0] for w in W.values()),'confined:',all(set(p|c)<=set(cells) for w in W.values() for p,c in w))
    for ab,w in W.items(): print(ab,[''.join(str(int((x,0,0) in w[t][(x+t+1)%2 and 0 if (x+t)%2 else 1])) for x in range(4)) for t in range(13)])
    r=copied(W,cells,12)
    for k in r: print(k,len(r[k]),[(t,[[c[0] for c in s] for s in sd]) for t,sd in r[k][:6]])
    W=device(5,(0,4),{1:1,2:1,3:1},0,14); r=copied(W,[(x,0,0) for x in range(5)],12)
    print('five cells: period 12',all(w[12]==w[0] for w in W.values()),{k:len(v) for k,v in r.items()},[(t,[[c[0] for c in s] for s in sd]) for t,sd in r['both'][:4]])
