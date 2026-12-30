# Coordinator's own check. Two cells, 15 products of questions; a contact sends every product to a product, up to sign.
# States: start cells have one definite question each: three entries +-1 (i0, 0j, ij), all others 0.
# Allowed: no joint question (k,l) has a negative chance. Then all words of the contact, turns and exchange of the cells.
import itertools, sys, collections
L=[(a,b) for a in range(4) for b in range(4) if (a,b)!=(0,0)]   # 0=1, 1=x, 2=p, 3=y
def good(st):                     # st: dict label->sign
    for k in (1,2,3):
        for l in (1,2,3):
            u,v,w=st.get((k,0),0),st.get((0,l),0),st.get((k,l),0)
            n=(u!=0)+(v!=0)+(w!=0)
            if n==2 or (n==3 and u*v*w!=1): return False
    return True
trip=[((i,0),(0,j),(i,j)) for i in (1,2,3) for j in (1,2,3)]
def lineok(T):
    T=set(T); return all(len(T&{(k,0),(0,l),(k,l)})!=2 for k in (1,2,3) for l in (1,2,3))
def perms(fixed):
    rest=[l for l in L if l not in fixed]
    order=sorted(rest,key=lambda l:(l[0]!=0 and l[1]!=0, l)); out=[]
    byl=collections.defaultdict(list)
    for t in trip:
        for l in t: byl[l].append(t)
    def rec(k,s,used):
        if k==len(order): out.append(dict(s)); return
        l=order[k]
        for m in L:
            if m in used: continue
            s[l]=m
            if all(any(q not in s for q in t) or lineok([s[q] for q in t]) for t in byl[l]): rec(k+1,s,used|{m})
            del s[l]
    rec(0,dict(fixed),set(fixed.values())); return out
def signs(s,fixed):
    free=[l for l in L if l not in fixed]; g0={l:1 for l in fixed}
    def ok(g,t): return any(q not in g for q in t) or all(good({s[t[0]]:a*g[t[0]],s[t[1]]:b*g[t[1]],s[t[2]]:a*b*g[t[2]]}) for a in (1,-1) for b in (1,-1))
    def rec(k,g):
        if k==len(free): yield dict(g); return
        for e in (1,-1):
            g[free[k]]=e
            if all(ok(g,t) for t in trip if free[k] in t): yield from rec(k+1,g)
            del g[free[k]]
    yield from rec(0,g0)
def turn(cell,ey):
    ex={0:0,1:2,2:1,3:3}
    return ({(a,b):((ex[a],b) if cell==0 else (a,ex[b])) for a,b in L},{(a,b):(ey if (a if cell==0 else b)==3 else 1) for a,b in L})
swap=({(a,b):(b,a) for a,b in L},{l:1 for l in L})
start=[frozenset({t[0]:a,t[1]:b,t[2]:a*b}.items()) for t in trip for a in (1,-1) for b in (1,-1)]
def orbit(gens,cap=200000):
    seen=set(start); todo=list(start)
    while todo:
        st=todo.pop()
        for s,g in gens:
            n=frozenset((s[l],g[l]*v) for l,v in st)
            if n not in seen:
                if not good(dict(n)): return None
                seen.add(n); todo.append(n)
    return len(seen)
X={(1,0):(1,0),(0,1):(1,1),(1,1):(0,1)}
Z={**X,(0,2):(0,2),(2,0):(2,2),(2,2):(2,0)}
for name,fixed in ((("X and Z1",Z),) if len(sys.argv)<2 else (("X only",X),)):
    ps=perms(fixed); n1=0; res=collections.Counter()
    print(name,"bijections with allowed lines:",len(ps),flush=True)
    if len(ps)>3000: continue
    for s in ps:
        for g in signs(s,fixed):
            n1+=1
            for ey in (1,-1):
                o=orbit([(s,g),turn(0,ey),turn(1,ey)]); o2=orbit([(s,g),turn(0,ey),turn(1,ey),swap]) if o else None
                if o:
                    res[(ey,o,o2)]+=1
                    if name!="X only": print("turn y",ey,"orbit",o,"with exchange",o2, {("1xpy"[a]+"1xpy"[b]):("-" if g[(a,b)]<0 else "")+"1xpy"[s[(a,b)][0]]+"1xpy"[s[(a,b)][1]] for a,b in L if (a,b) not in fixed})
    print(name,"one step allowed:",n1,"all words:",dict(res),flush=True)
