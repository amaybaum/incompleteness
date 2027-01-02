"""Shortest way from a pointer to a dangerous combination, for the contacts that are safe with two balls."""
from orbit import *
nm=lambda f:'+'.join([['0','60','120','t'][i] for i in range(4) if f>>i&1]) or '-'
for qt in(0,1):
    ok,r=extensions(qt)
    good=[im for im in r if not any(bad(F,2) for F in orbit(im,2))]
    for im in good[:6]:
        n=3; G=gates(im,n); T=[table(g,n) for g in G]; par={1<<(4*b+i):None for b in range(n) for i in range(3)}; lev=list(par); hit=None
        while lev and not hit:
            nx=[]
            for F in lev:
                for g,t in zip(G,T):
                    x=t(F)
                    if x not in par:
                        par[x]=(F,g); nx.append(x)
                        if bad(x,n): hit=x; break
                if hit: break
            lev=nx
        w=[]; F=hit
        while par[F]:
            G0,g=par[F]; k=[j for j in range(3) if gates(im,n)[j*6][2]==g[2]][0]; w.append(f"contact({g[0]} by {g[1]}, {[60,120,0][k]})"); F=G0
        print("Q(t)",qt,{['s0','s60','s120','t'][k%4]+("x'" if k<4 else "y'"):'x:'+nm(v&15)+' y:'+nm(v>>4) for k,v in sorted(im.items())})
        print("   shows",[nm(hit>>(4*b)&15) for b in range(n)],"by",w,"then pointer",[nm(F>>(4*b)&15) for b in range(n)])
