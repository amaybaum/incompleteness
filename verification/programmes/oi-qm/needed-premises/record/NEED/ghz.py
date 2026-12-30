# B's halves start even. Groups of fixed products (unsigned), acts: X,P of one half; XX,PP,XP,PX of two.
# contradiction: later separate X/P questions show products that no digits x_i,p_i fixed at the single halves can give.
import itertools as I,sys
def run(n,maxd,singles=True):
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
    def bad(G):
        el=signed(G); rows={}
        E=sorted([(a,s) for a,s in el.items() if a[0]&a[1]==0 and a!=(0,0)],key=lambda t:pc(t[0][0]|t[0][1]))
        for a,s in E:
            v=a[0]|a[1]<<n; 
            while v:
                h=v.bit_length()
                if h not in rows: rows[h]=(v,s); break
                w,t=rows[h]; v^=w; s^=t
            else:
                if s: return E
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
        hits=[(p,bad(G)) for G,p in new.items()]; hits=[h for h in hits if h[1]]
        print('halves',n,'acts of preparation',d,'new groups',len(new),'contradictory',len(hits),flush=True)
        if hits:
            nm=lambda a:''.join('IXPY'[(a[0]>>i&1)+2*(a[1]>>i&1)] for i in range(n))
            for p,E in hits[:3]: print('  ',p,[nm(a)+'+-'[s] for a,s in E])
            # fewest questions: smallest set of halves whose restricted elements already contradict
            return
        lay=new
        if not new: print('  all groups reached: none'); return
run(int(sys.argv[1]),int(sys.argv[2]))
