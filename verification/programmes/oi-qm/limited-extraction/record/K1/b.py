from itertools import product,permutations
from fractions import Fraction as F
from functools import lru_cache
# 1. Theorem G at d=2,3: cells (a,u0,u1), W_s exchanges a with u_s; decision "a==0 flips a clean kept cell". All adaptive plans.
def G(d,full=False,L=6,keepA=True):
    @lru_cache(None)
    def V(bel,pos,l): # bel=possible (a0,u0,u1) starts, pos: where each start value now sits; count of successes
        f=(lambda b:b[pos[0]]) if keepA else (lambda b:0)
        best=len({f(b) for b in bel})
        if l==0 or best==len(bel): return best
        for s in (1,2):
            p=list(pos);p[0],p[s]=p[s],p[0]; best=max(best,V(bel,tuple(p),l-1))
        parts={}
        for b in bel: v=b[pos[0]];parts.setdefault(v if full else v==0,[]).append(b)
        if len(parts)>1: best=max(best,sum(V(tuple(q),pos,l-1) for q in parts.values()))
        return best
    bel=tuple((0,)+u for u in product(range(d),repeat=2)); return F(V(bel,(0,1,2),L),len(bel))
print("G: d=2",G(2),"| d=3, decision 'a=0?'",G(3),"L=9:",G(3,L=9),"| record put back, only kept outcomes:",G(3,keepA=False),"| control, decision telling all values:",G(3,True))
# 2. gentle contacts only (record never changed), c clean and r unknown cells; contacts cell+=u_s, cell+=cell; all words (closure)
def dirt(c,r):
    n=c+r; ins=list(product((0,1),repeat=2+r)); st=tuple((0,)*c+i[2:] for i in ins); seen={st};q=[st];best=0
    while q:
        s=q.pop(); cnt={}
        for i,z in zip(ins,s): cnt.setdefault(z,{}).setdefault(i[:2],0);cnt[z][i[:2]]+=1
        best=max(best,F(sum(max(v.values()) for v in cnt.values()),len(ins)))
        for j in range(n):
            nx=[tuple(tuple(v^(i[t] if m==j else 0) for m,v in enumerate(z)) for i,z in zip(ins,s)) for t in (0,1)]
            nx+=[tuple(tuple(v^(z[t] if m==j else 0) for m,v in enumerate(z)) for z in s) for t in range(n) if t!=j]
            for y in nx:
                if y not in seen: seen.add(y);q.append(y)
    return best,len(seen)
print("gentle world: 0 clean+2 unknown",dirt(0,2),"1 clean+2 unknown",dirt(1,2),"control 2 clean+1 unknown",dirt(2,1))
# 3. wind law from its text, n=2 k=2 d=2, clean wind; all adaptive plans; payoffs (c) string and (d) sum, transcript only
def wind(L,kind,ret=False):
    @lru_cache(None)
    def V(bel,l):
        t=0
        for s in product((0,1),repeat=2):
            c={}
            for (u,X) in bel:
                z=(u[s[0]],u[2+s[1]]); z=z if kind=='c' else sum(z)%2; c[z]=c.get(z,0)+1
            t+=max(c.values())
        best=F(t,4)
        if l:
            for i in (0,1):
                for s in (0,1):
                    br={}
                    for (u,X) in bel:
                        Y=list(X); 
                        if not ret: Y[2*i+1-s]=0
                        br.setdefault(X[2*i+s],[]).append((u,tuple(Y)))
                    best=max(best,sum(V(tuple(sorted(b)),l-1) for b in br.values()))
        return best
    bel=tuple((u,u) for u in product((0,1),repeat=4)); return V(bel,L)/16
print("wind (c)",[str(wind(L,'c')) for L in range(5)],"formula",F(3,4)**2,"(d)",[str(wind(L,'d')) for L in range(5)],"formula",F(1,2)+F(1,2)/4,"control no exchange",wind(4,'c',True))
