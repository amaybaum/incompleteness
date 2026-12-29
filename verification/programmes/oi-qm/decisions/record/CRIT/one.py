import itertools, random, collections, sys
random.seed(11)
def setup(q,n):
    pts=list(itertools.product(range(q),repeat=2*n));ix={p:i for i,p in enumerate(pts)}
    w=lambda a,b:sum(a[2*i]*b[2*i+1]-a[2*i+1]*b[2*i] for i in range(n))%q
    def span(vs):
        s={tuple([0]*(2*n))}
        for v in vs: s={tuple((a+k*b)%q for a,b in zip(x,v)) for x in s for k in range(q)}
        return frozenset(s)
    def iso(k):
        lev={span([])}
        for _ in range(k):
            new=set()
            for s in lev:
                for v in pts:
                    if v not in s and all(w(v,b)==0 for b in s): new.add(span_add(s,v))
            lev=new
        return lev
    def span_add(s,v): return frozenset(tuple((a+k*b)%q for a,b in zip(x,v)) for x in s for k in range(q))
    Rs=iso(n-1);Ls=iso(n)
    test=[]                                   # per R: label of coset of R^perp, label of coset of R
    for R in Rs:
        perp=[v for v in pts if all(w(v,b)==0 for b in R)]
        def lab(S):
            l=[-1]*len(pts);c=0
            for i,p in enumerate(pts):
                if l[i]<0:
                    for s in S:l[ix[tuple((a+b)%q for a,b in zip(p,s))]]=c
                    c+=1
            return l
        test.append((lab(perp),lab(R)))
    lag=[]
    for L in Ls:
        done=set()
        for p in pts:
            if p not in done:
                c=[tuple((a+b)%q for a,b in zip(p,s)) for s in L];done.update(c);lag.append(frozenset(ix[x] for x in c))
    return pts,ix,w,test,lag
def opens(X,test):
    """some history (outcome R^perp-coset ... ) in which the content (coset of R) is one single value"""
    for a,b in test:
        d={}
        for x in X: d.setdefault(a[x],set()).add(b[x])
        if min(map(len,d.values()))==1: return True
    return False
if __name__=='__main__':
    pts,ix,w,test,lag=setup(2,2);LS=set(lag)
    res=[frozenset(X) for X in itertools.combinations(range(16),4) if not opens(X,test)]
    print('q2 n2: sets resisting',len(res),'of 1820; Lagrangian planes',len(LS),'same',set(res)==LS)
    def affsp(g):
        return all(frozenset(g[x] for x in L) in LS for L in lag)
    C=collections.Counter()
    for k in range(4000):
        g=list(range(16))
        if k%2: random.shuffle(g)
        else:
            for _ in range(random.randint(1,3)): i,j=random.sample(range(16),2);g[i],g[j]=g[j],g[i]
        C[(affsp(g),any(opens([g[x] for x in L],test) for L in lag))]+=1
    print('q2 n2 random g (keeps Lagrangians, one use opens):',dict(C))
    pts,ix,w,test,lag=setup(2,3);LS=set(lag);C=collections.Counter()
    print('q2 n3: R',len(test),'Lagrangian planes',len(lag),'control resist:',all(not opens(X,test) for X in random.sample(lag,60)))
    for k in range(6000):
        X=set(random.choice(lag)) if k%3 else set(random.sample(range(64),8))
        if k%3:
            for _ in range(k%3+ (k//3)%2): X.remove(random.choice(sorted(X)));X.add(random.choice([i for i in range(64) if i not in X]))
        C[(frozenset(X) in LS,opens(X,test))]+=1
    print('   sets (Lagrangian, opens):',dict(C))
    for q,m in((3,300),(5,6)):
        pts,ix,w,test,lag=setup(q,2);N=len(pts);C=collections.Counter()
        print('q',q,'n2 control resist:',all(not opens(X,test) for X in random.sample(lag,20)))
        C2=collections.Counter()
        for k in range(m):
            X=random.sample(range(N),q*q);C[opens(X,test)]+=1
        for k in range(m//3):
            g=list(range(N));i,j=random.sample(range(N),2);g[i],g[j]=j,i
            C2[any(opens([g[x] for x in L],test) for L in lag)]+=1
        print('   random sets of q^2 points opened:',dict(C),'; laws = one single exchange of two states, one use opens:',dict(C2))
