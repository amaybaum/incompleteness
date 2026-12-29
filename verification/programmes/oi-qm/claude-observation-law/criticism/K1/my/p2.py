import itertools,random
def step(S,r,K):
    # S dict cell->frozenset dirs
    occ=set(S);seen=set();new={}
    for c in S:
        if c in seen: continue
        g=[c];seen.add(c)
        for z in g:
            for d in((1,0),(-1,0),(0,1),(0,-1)):
                for j in range(1,r+1):
                    y=(z[0]+j*d[0],z[1]+j*d[1])
                    if y in occ and y not in seen: seen.add(y);g.append(y)
        X=min(z[0] for z in g)+max(z[0] for z in g);Y=min(z[1] for z in g)+max(z[1] for z in g)
        mir=lambda z:(X-z[0],Y-z[1])
        if 2<=len(g)<=K:
            ok=all(mir(z) in S and mir(z) in g and len(S[mir(z)])==len(S[z]) for z in g)
            for z in g:new[z]=S[mir(z)] if ok else S[z]
        else:
            for z in g:
                s=S[z]
                if s==frozenset([(1,0),(-1,0)]): s=frozenset([(0,1),(0,-1)])
                elif s==frozenset([(0,1),(0,-1)]): s=frozenset([(1,0),(-1,0)])
                new[z]=s
    o={}
    for z,s in new.items():
        for d in s:o.setdefault((z[0]+d[0],z[1]+d[1]),set()).add(d)
    return {z:frozenset(s) for z,s in o.items()}
p,m=(1,0),(-1,0)
for nm,S,r,K,per in(('row',{(0,0):{p},(1,0):{p,m},(2,0):{p}},1,4,2),('gap',{(0,0):{p},(2,0):{p,m}},2,3,3)):
    S={k:frozenset(v) for k,v in S.items()};T=S
    for t in range(1,3*per+1):
        T=step(T,r,K)
        if t%per==0: print(nm,t,T=={(k[0]+t//per,k[1]):v for k,v in S.items()},end=' ')
    # one extra carrier shot at it, all offsets/directions/timings
    tot=surv=0
    for x in range(-6,10):
        for y in range(-6,7):
            for d in((1,0),(-1,0),(0,1),(0,-1)):
                if (x,y) in S: continue
                T=dict(S);T[(x,y)]=frozenset([d])
                for t in range(12*per): T=step(T,r,K)
                sh={(k[0],k[1]):v for k,v in S.items()};hit=False
                # was there any contact? compare with free superposition
                F={(k[0]+12,k[1]):v for k,v in S.items()};q=(x+12*per*d[0],y+12*per*d[1])
                free=dict(F);free[q]=free.get(q,frozenset())|{d}
                if T==free: continue
                tot+=1; al=any(all(T.get((k[0]+dx,k[1]+dy))==v for k,v in S.items()) for dx in range(-30,40) for dy in range(-30,31)); surv+=al
    print('| one carrier hits: changed runs',tot,'body still there',surv)
