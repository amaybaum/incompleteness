# A: additive rule on ring of 5 (odd: worlds joined) and of 6; class H, all choices of known line per outside cell
# B: rounded rule, q=2, cubic lattice, explicit joint procedure; unknown digits tracked exactly
import itertools, sys
def rank(rows,q):
    rows=[list(r) for r in rows]; rk=0
    if not rows: return 0
    for c in range(len(rows[0])):
        p=next((i for i in range(rk,len(rows)) if rows[i][c]%q),None)
        if p is None: continue
        rows[rk],rows[p]=rows[p],rows[rk]; inv=pow(rows[rk][c],-1,q)
        rows[rk]=[v*inv%q for v in rows[rk]]
        for i in range(len(rows)):
            if i!=rk and rows[i][c]%q:
                f=rows[i][c]; rows[i]=[(a-f*b)%q for a,b in zip(rows[i],rows[rk])]
        rk+=1
    return rk
def inspan(rows,v,q): return rank(rows,q)==rank(rows+[v],q)
def ring(L,q,T,known,joint_only=False):
    N=2*L; e=lambda i:[int(j==i) for j in range(N)]
    now=[e(i) for i in range(L)]; bef=[e(L+i) for i in range(L)]
    x,p=e(0),e(L); fx=fp=fj=split=0
    for t in range(1,T+1):
        now,bef=[[(a+b-c)%q for a,b,c in zip(now[i-1],now[(i+1)%L],bef[i])] for i in range(L)],now
        for m in range(2**(L-1)):   # partitions C|D, cell L-1 in D
            C=[i for i in range(L) if m>>i&1]; D=[i for i in range(L) if not m>>i&1]
            r=lambda S:[now[i] for i in S]+[bef[i] for i in S]+known
            c,d=r(C),r(D)
            xc,xd,pc,pd=inspan(c,x,q),inspan(d,x,q),inspan(c,p,q),inspan(d,p,q)
            fx|=xc and xd; fp|=pc and pd; fj|=xc and xd and pc and pd
            split|=(xc and pd) or (pc and xd)
    return fx,fp,fj,split
for L,q in ((5,2),(5,3),(6,2)):
    N=2*L; tot=[0]*4; n=0
    lines=[(1,b) for b in range(q)]+[(0,1)]
    for ch in itertools.product(lines,repeat=L-1):
        if q==3 and n>=60 : break
        K=[]
        for i,(a,b) in enumerate(ch,1):
            v=[0]*N; v[i]=a; v[L+i]=b; K.append(v)
        s=ring(L,q,6,K); tot=[a+int(b) for a,b in zip(tot,s)]; n+=1
    full=[[int(j==i) for j in range(N)] for i in range(N) if i%L]
    print('additive ring',L,'q',q,'starts',n,'x fact, p fact, joint fact, x|p split:',tot,' control all known:',[int(v) for v in ring(L,q,6,full)])

def add(a,b): return tuple(i+j for i,j in zip(a,b))
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def test(rule,q=2):
    # world 1 known for n1>=1, world 2 known for n1<=0; everything else unknown (None)
    res={}
    def start(x,p,U,ph):
        def g(n,t):
            if n==(0,0,0): return x if t==0 else p
            if n==(1,0,0) and t==0: return U
            w1=(sum(n)+t)%2==0
            if (n[0]>=1)!=w1: return None
            return ph.get((n,t),0)
        memo={}
        def u(n,t):
            if t<=0: return g(n,t)
            if (n,t) in memo: return memo[n,t]
            v=[u(add(n,e),t-1) for e in E]; b=u(n,t-2)
            r=None if b is None or None in v else ((sum(v)+1)//3-b)%q if rule=='R' else (sum(v)-b)%q
            memo[n,t]=r; return r
        return u
    # phases: neighbours of e1 sum to 1; of 2e1 at time 1 sum to 1; of -e1 at time 1 sum to 1; of r at time 0: s=0
    best=None
    for a,b,c,d in itertools.product((0,1),repeat=4):
        ph={((2,0,0),0):1,((3,0,0),-1):a,((-2,0,0),-1):b,((0,1,0),0):c,((0,-1,0),0):d}
        tab={}
        for x,p,U in itertools.product(range(q),repeat=3):
            u=start(x,p,U,ph)
            tab[x,p,U]=(u((1,0,0),1),u((2,0,0),2),u((0,0,0),1),u((-1,0,0),2))
        def det(cols,f):
            m={}
            for (x,p,U),o in tab.items():
                k=tuple(o[i] for i in cols)
                if None in k: return False
                if m.setdefault(k,(x,p)[f])!=(x,p)[f]: return False
            return True
        s=(det([0],0),det([1],0),det([2],1),det([3],1))
        if best is None or sum(s)>sum(best[0]): best=(s,(a,b,c,d),tab)
    print(rule,'q',q,'x in cell e1, x in cell 2e1, p in cell r, p in cell -e1:',best[0],'phases',best[1])
    if rule=='R' and all(best[0]): print('  table (x,p,U)->',best[2])
test('R'); test('A')
