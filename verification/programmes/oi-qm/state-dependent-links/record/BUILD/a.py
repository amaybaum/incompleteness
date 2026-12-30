# part a: ring rule of SM 3.1 and two variants. Digits (u=before,v=now); record = site 0, reader = other sites (all digits)
import itertools,sys
def g(a,b): return b if a==0 else a
def step(u,v,q,L,rule):
    w=[]
    for i in range(L):
        l,r,r2,l2=v[i-1],v[(i+1)%L],v[(i+2)%L],v[i-2]
        if rule=='SM': f=l+g(r,r2)
        elif rule=='sym': f=g(l,l2)+g(r,r2)            # mirror-symmetric version
        else: f=l+r+l*l2+r*r2+l*r                       # from an energy: sum v_i v_{i+1}+v_i v_{i+1} v_{i+2} (fully reciprocal)
        w.append((f-u[i])%q)
    return v,tuple(w)
def run(rule,q,L,T):
    # sector join: single flips of now-value v_j change w_i with i-j even?
    join=False
    for s in itertools.product(range(q),repeat=L):
        w=step((0,)*L,s,q,L,rule)[1]
        for j in range(L):
            t=list(s);t[j]=(t[j]+1)%q
            w2=step((0,)*L,tuple(t),q,L,rule)[1]
            if any(w[i]!=w2[i] and min((i-j)%L,(j-i)%L)==2 for i in range(L)): join=True
        if join:break
    # known surroundings: for how many of them do the other sites hold (x,p) at time t<=T ; single two sites enough?
    full=0;n=0;first={};sep=0
    for o in itertools.product(range(q),repeat=2*(L-1)):
        n+=1;S={(x,p):((p,)+o[:L-1],(x,)+o[L-1:]) for x in range(q) for p in range(q)}
        ok=False;sp=False
        for t in range(1,T+1):
            S={k:step(*s,q,L,rule) for k,s in S.items()}
            if len({(s[0][1:],s[1][1:]) for s in S.values()})==q*q:
                if not ok: first[t]=first.get(t,0)+1
                ok=True
            # two separate sites, one certain of x, another certain of p
            hx=[i for i in range(1,L) if all((S[a][0][i],S[a][1][i])!=(S[b][0][i],S[b][1][i]) for a in S for b in S if a[0]!=b[0])]
            hp=[i for i in range(1,L) if all((S[a][0][i],S[a][1][i])!=(S[b][0][i],S[b][1][i]) for a in S for b in S if a[1]!=b[1])]
            if any(i!=j for i in hx for j in hp): sp=True
        full+=ok;sep+=sp
    # half-known: each outside site has v known (uniform u) or u known (uniform v); all such starts; ask whether outside determines x, p, both
    best=dict(x=0,p=0,both=0,sepboth=0);cnt=0
    for pat in itertools.product((0,1),repeat=L-1):
      for kn in itertools.product(range(q),repeat=L-1):
        cnt+=1
        St=[]
        for hid in itertools.product(range(q),repeat=L-1):
            u=tuple(kn[i] if pat[i] else hid[i] for i in range(L-1)); v=tuple(hid[i] if pat[i] else kn[i] for i in range(L-1))
            for x in range(q):
                for p in range(q): St.append(((x,p),((p,)+u,(x,)+v)))
        fl=dict(x=0,p=0,both=0,sepboth=0)
        for t in range(1,T+1):
            St=[(k,step(*s,q,L,rule)) for k,s in St]
            d={}
            for k,s in St: d.setdefault((s[0][1:],s[1][1:]),set()).add(k)
            if all(len({a for a,b in z})==1 for z in d.values()): fl['x']=1
            if all(len({b for a,b in z})==1 for z in d.values()): fl['p']=1
            if all(len(z)==1 for z in d.values()): fl['both']=1
            hx=[];hp=[]
            for i in range(1,L):
                e={}
                for k,s in St: e.setdefault((s[0][i],s[1][i]),set()).add(k)
                if all(len({a for a,b in z})==1 for z in e.values()): hx.append(i)
                if all(len({b for a,b in z})==1 for z in e.values()): hp.append(i)
            if any(i!=j for i in hx for j in hp): fl['sepboth']=1
        for k in fl: best[k]+=fl[k]
    print(rule,'q',q,'L',L,'T',T,'joins sectors',join,'| known starts',n,'one reader has both',full,'first tick',first,'two separate sites x and p',sep,'| half-known starts',cnt,best,flush=True)
for r in ('SM','sym','energy'):
    run(r,2,5,4)
run('SM',2,6,4); run('SM',3,4,3)
