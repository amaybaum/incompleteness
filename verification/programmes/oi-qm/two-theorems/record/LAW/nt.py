exec(open('eight.py').read().split("T=[(['C12'")[0])
for ask,start,w in (('PPX','PXX','C12 C13 C23'),('PXX','PXP','C12 C13 C12'),('XPX','XPX','C21 C31 C21'),('YXX','YYX','C12 T1 C12')):
    print(w,'start',start,'ask',ask,terms(list(reversed(w.split())),ask,start))
# two alike cells, contacts in both directions, no turn: which of the 16 sign choices pass (closed set of tables)
K=[a+b for a in N for b in N]
def tables(val,gens):
    seen=set(); st=[]
    for a in 'XPY':
        for b in 'XPY':
            for s in (1,-1):
                for t in (1,-1): st.append(tuple({'II':1,a+'I':s,'I'+b:t,a+b:s*t}.get(k,0) for k in K))
    seen=set(st)
    for t in st:
        d=dict(zip(K,t))
        for a in 'XPY':
            for b in 'XPY':
                for s in (1,-1):
                    for r in (1,-1):
                        if 1+s*d[a+'I']+r*d['I'+b]+s*r*d[a+b]<0: return 0
        for g in gens:
            n=[]
            for k in K:
                q,s=act(g,k,()); x=d[q]
                for c in s: x*=val[c]
                n.append(x)
            n=tuple(n)
            if n not in seen: seen.add(n); st.append(n)
    return len(seen)
for g in (['C12','C21'],['C12','C21','T1','T2']):
    r=[]
    for v in itertools.product((1,-1),repeat=5 if len(g)>2 else 4):
        val=dict(zip('abuve',v)); n=tables(val,g)
        if n: r.append((v,n))
    print(g,len(r),r)
