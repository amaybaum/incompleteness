# largest S of a link (one simple question per choice) that contacts can make from given independent cells, both laws
import itertools, numpy as np
L='IXPY'; V={'I':(0,0),'X':(1,0),'P':(0,1),'Y':(1,1)}; inv={v:k for k,v in V.items()}
def mul(a,b,law):          # sign and product; None if not askable together
    f=0;r=[]
    for u,v in zip(a,b):
        r.append(inv[tuple((s+t)%2 for s,t in zip(V[u],V[v]))])
        if 'I' in(u,v) or u==v: continue
        f+=1 if (u,v) in(('X','P'),('P','Y'),('Y','X')) else -1
    if f%2: return None
    return tuple(r),(-1 if law=='quantum' and f%4 else 1)
def best(cells,law):
    n=len(cells); G=[g for g in itertools.product(L,repeat=n) if set(g)!={'I'}]
    val={g:np.prod([dict(I=1,X=c[0],P=c[1],Y=c[2])[u] for u,c in zip(g,cells)]) for g in G}; pr={}
    com={(a,b):mul(a,b,law) for a in G for b in G}; b_=(0,)
    for a in G:
        for b in G:
            if a<b and com[a,b]: pr.setdefault(com[a,b][0],[]).append((a,b,com[a,b][1]))
    for h,ps in pr.items():
        for (a,b,s),(c,d,t) in itertools.combinations(ps,2):
            if com[a,c] or com[a,d] or com[b,c] or com[b,d]: continue
            # XX*PP = m1*YY, XP*PX = m2*YY: relative sign of the products is -1 (quantum), +1 (ordinary); renaming answers can't change it
            rel=s*t       # sign found for these four questions
            e=[val[a],val[b],val[c],val[d]]
            S=0; need=rel*(-1 if law=='quantum' else 1)
            for f in itertools.product((1,-1),repeat=4):   # renaming x,p on both sides can't change the product of the four signs
                if np.prod(f)==need: q=[x*y for x,y in zip(e,f)]; S=max(S,max(abs(sum(q)-2*x) for x in q))
            if S>b_[0]+1e-9: b_=(S,a,b,c,d,rel)
    return b_
bl=(1,0,0); q=2**-.5
for law in('quantum','ordinary'):
    for nm,cs in(('blank+blank',[bl,bl]),('strong r=1 + blank',[(1,1,0),bl]),('r=0.707 + blank',[(q,q,0),bl]),('two r=0.707',[(q,q,0)]*2),('strong + 2 blank',[(1,1,0),bl,bl]),('x=p=1,y=-1 + blank',[(1,1,-1),bl]),('definite x=p=y=1 + blank',[(1,1,1),bl]),('three r=0.63',[(.63,.63,0)]*3)):
        b=best(cs,law); print(law,nm,'S =',round(b[0],4),b[1:])
