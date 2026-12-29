exec(open('a2.py').read().split('print("states E')[0])
tot=0; neg=0; cases=0; both=0
Ps={mom(w) for x in T for w in W[3]}
for E in range(-4,4):
    for P in Ps:
        e=[]
        for x,E2 in list(T):
            if E2!=E: continue
        # moves y->x between linked triples
        rem={(x,w) for x,w in F[E] if mom(w)==P}; tot+=len(rem)
        if not rem: continue
        cases+=1
        for x in TR:
            for w in W[3]:
                if mom(w)!=P: continue
                y=go(x,w,-1)
                if ok(y) and len(groups(y))==1 and E>=ke(w)-2*min(nb(x),nb(y)):
                    a,c=canon(y),x
                    e.append((c,a,-1) if (x,w) in rem else (a,c,1))
        d={x:0 for x in TR}
        for it_ in range(len(TR)+1):
            ch=False
            for a,c,q in e:
                if d[a]+q<d[c]: d[c]=d[a]+q; ch=True
            if not ch: break
        neg+=ch
print("P,E cases with removals",cases,"removed total",tot,"not minimal (negative cycle)",neg)
c=co.Counter()
for (x,E),s in T.items():
    for w in s: c[E,'bonded' if nb(x) else 'free','P=0' if mom(w)==(0,0) else 'P!=0']+=1
g=co.Counter()
for x in TR:
    for w in W[3]:
        if ok(go(x,w,-1)):
            for E in range(-4,4): g[E,'bonded' if nb(x) else 'free','P=0' if mom(w)==(0,0) else 'P!=0']+= E>=ke(w)-2*nb(x)
for E in range(-4,4): print(E,{q[1:]:(g[q],c[q]) for q in sorted(g) if q[0]==E and g[q]})
