# B's halves start even. Groups of fixed products (unsigned), acts: X,P of one half; XX,PP,XP,PX of two.
# contradiction: later separate X/P questions show products that no digits x_i,p_i fixed at the single halves can give.
import itertools as I,sys
def run(n,maxd,T,singles=True):
    m=(1<<n)-1
    acts={}
    for i in range(n):
        if singles: acts['X%d'%(i+1)]=(1<<i,0); acts['P%d'%(i+1)]=(0,1<<i)
    for i,j in I.combinations(range(n),2):
        acts['XX%d%d'%(i+1,j+1)]=(1<<i|1<<j,0); acts['PP%d%d'%(i+1,j+1)]=(0,1<<i|1<<j)
        acts['XP%d%d'%(i+1,j+1)]=(1<<i,1<<j); acts['PX%d%d'%(i+1,j+1)]=(1<<j,1<<i)
    pc=lambda v:bin(v).count('1')
    com=lambda a,b:(pc(a[0]&b[1])+pc(a[1]&b[0]))%2==0
    # T(x,z)=i^{x.z}X^xZ^z ; T(a)T(b)=i^{k}T(a+b)
    def mul(a,sa,b,sb):
        c=(a[0]^b[0],a[1]^b[1]); k=pc(a[0]&a[1])+pc(b[0]&b[1])+2*pc(a[1]&b[0])-pc(c[0]&c[1])
        k%=4; assert k in(0,2); return c,sa^sb^(k//2)
    def signed(G):
        el={(0,0):0}
        for g in sorted(G):
            if g in el: continue
            for a,s in list(el.items()):
                c,t=mul(a,s,g,0); el[c]=t
        return el
    def parts(l):
        if not l: yield []; return
        f=l[0]
        for k in range(len(l)):
            for c in I.combinations(l[1:],k):
                for p in parts([x for x in l[1:] if x not in c]): yield [(f,)+c]+p
    PT=[p for p in parts(list(range(n))) if len(p)>1]
    cost={}      # fewest commuting acts inside a block whose product is this product
    for B in {b for p in PT for b in p}:
        bm=sum(1<<i for i in B); A=[a for a in acts.values() if (a[0]|a[1])&~bm==0]
        C={(0,0):0}
        for r in range(1,4):
            for cs in I.combinations(A,r):
                if all(com(x,y) for x,y in I.combinations(cs,2)):
                    t=(0,0)
                    for x in cs: t=(t[0]^x[0],t[1]^x[1])
                    C.setdefault(t,r)
        cost[B]=(bm,C)
    def bad(G,left):
        el=signed(G)
        for p in PT:
            rows={}; E=[]
            for a,s in el.items():
                c=0; key=[]
                for B in p:
                    bm,C=cost[B]; t=(a[0]&bm,a[1]&bm)
                    if t not in C: break
                    c+=C[t]; 
                    if C[t]: key.append(t)
                else:
                    if 0<c<=left: E.append((c,a,s,frozenset(key)))
            for c,a,s,v in sorted(E,key=lambda t:t[0]):
                while v:
                    h=max(v)
                    if h not in rows: rows[h]=(v,s); break
                    w,t=rows[h]; v=v^w; s^=t
                else:
                    if s: return p,[(e[1],e[2]) for e in E]
        return None
    def act(G,a):
        H={g for g in G if com(g,a)}
        return frozenset(H|{(g[0]^a[0],g[1]^a[1]) for g in H})
    lay={frozenset({(0,0)}):()}; seen=dict(lay)
    for d in range(1,maxd+1):
        new={}
        for G,p in lay.items():
            for k,a in acts.items():
                H=act(G,a)
                if H not in seen: seen[H]=new[H]=p+(k,)
        hits=[(p,bad(G,T-d)) for G,p in new.items()] if T>d else []; hits=[h for h in hits if h[1]]
        print('halves',n,'acts of preparation',d,'new groups',len(new),'total acts allowed',T,'contradictory',len(hits),flush=True)
        if hits:
            nm=lambda a:''.join('IXPY'[(a[0]>>i&1)+2*(a[1]>>i&1)] for i in range(n))
            for p,E in hits[:3]: print('  ',p,'blocks',E[0],[nm(a)+'+-'[s] for a,s in E[1]])
            # fewest questions: smallest set of halves whose restricted elements already contradict
            return
        lay=new
        if not new: print('  all groups reached: none'); return
run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]))
