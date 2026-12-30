# Which chains of products about the start can really be reached (any plan length)? Then test one rule in words on all of them.
import sys; sys.argv=[sys.argv[0],'3']
exec(open('BUILD/chain.py').read().split("if __name__=='__main__'")[0])
def start(): return (frozenset([0]),tuple((g,frozenset([g])) for g in range(L)),(frozenset([0]),))
def act(st,a):
    K,ph,ch=st; phi=dict(ph)
    if a in K: return st
    k=next((k for k in K if not com[k,a]),None)
    if k is None:
        S=ch[-1]; co=phi[a]; g=next(iter(co)); S2=S|frozenset(mul[g,s] for s in S)
        K2=K|frozenset(mul[a,z] for z in K); ph2={}
        for h,c in phi.items():
            if all(com[h,z] for z in K2): r=next(iter(c)); ph2[h]=frozenset(mul[r,s] for s in S2)
        return (K2,tuple(sorted(ph2.items(),key=lambda t:t[0])),ch+(S2,))
    K0=frozenset(z for z in K if com[z,a]); K2=K0|frozenset(mul[a,z] for z in K0); ph2={}
    for h in range(L):
        if all(com[h,z] for z in K2): ph2[h]=phi[h] if h in phi else phi[mul[h,a]]
    return (K2,tuple(sorted(ph2.items(),key=lambda t:t[0])),ch)
def reach():
    seen={start():0}; fr=[start()]; lev=0
    while fr:
        nx=[]; lev+=1
        for s in fr:
            for a in M:
                z=act(s,a)
                if z not in seen: seen[z]=lev; nx.append(z)
        fr=nx
    return seen,lev
if __name__=='__main__':
    seen,lev=reach(); chains={}
    for s,l in seen.items(): chains.setdefault(s[2],l)
    from collections import Counter
    print('frames',len(seen),'longest shortest plan',lev-1,'chains',Counter(map(len,chains)))
    c3=[c for c in chains if len(c)==4]; tot=0
    bads=set(); sec=set()
    for c in chains:
        if len(c)>=3: sec.add((c[1],c[2]))
    import collections
    thirds=collections.defaultdict(set)
    for c in c3: thirds[c[1],c[2]].add(c[3])
    no=[]
    for (S1,S2) in sec:
        g1=max(S1); b=min(S2-S1); E2=ext({0:one,g1:one},b)
        ok=[e for e in E2 if all(ext(e,min(S3-S2)) for S3 in thirds[S1,S2])]
        if not ok: no.append((names[g1],[names[z] for z in sorted(S2-S1)],len(E2),len(thirds[S1,S2])))
    print('second steps',len(sec),'full chains',len(c3),'second steps with no function that serves all thirds:',len(no),no[:6])
    pickle=__import__('pickle'); pickle.dump((chains,),open('BUILD/chains.pkl','wb'))
    print('cpu',time.process_time()-t0)
