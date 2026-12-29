from itertools import product
q=3;base=[(1,0),(0,1),(0,2),(2,0),(0,0)]
K={k:[base[(j-k)%5] for j in range(5)] for k in range(4)};K['X']=[(1,0)]*5;K['P']=[(0,1)]*5
val=lambda g,c:sum(u*x+v*p for (u,v),(x,p) in zip(g,c))%q
words=[c for v in product(range(3),repeat=10) for c in [tuple(zip(v[::2],v[1::2]))] if all(val(K[k],c)==0 for k in range(4))]
T={}
for j in range(5):
    for e in product(range(3),repeat=2):
        c=[(0,0)]*5;c[j]=e;T[tuple(val(K[k],c) for k in range(4))]=(j,e)
def play(c,plan,count=True): # plan: kind boarding at each step (or None); returns shown sums
    m=[0]*5;on=[None]*5;shown=[]
    for k in list(plan)+[None]*5:
        if on[4]: shown.append((on[4][0],on[4][1] if on[4][2]==5 else 'hidden'))
        on=[None if k is None else [k,0,0]]+on[:4]
        for j in range(5):
            if on[j]:
                r=on[j]
                if m[j]==0: u,v=K[r[0]][j];r[1]=(r[1]+u*c[j][0]+v*c[j][1])%q;r[2]+=1
                if r[0] in('X','P') and count: m[j]+=1
    return tuple(shown)
bad=n=0
for w in words:
    for j in range(5):
        for e in product(range(3),repeat=2):
            c=list(w);c[j]=((c[j][0]+e[0])%3,(c[j][1]+e[1])%3)
            i,f=T[tuple(s[1] for s in play(c,range(4)))];c[i]=((c[i][0]-f[0])%3,(c[i][1]-f[1])%3)
            for a in 'XP': n+=1;bad+=play(c,[a])!=((a,val(K[a],w)),)
print("RAIL-S repair + late question: cases",n,"wrong",bad)
spare={}
for w in words: spare.setdefault((w[0],w[1],w[2])if 0 else None,[]) # known spares: take one codeword per U
rep={}
for w in words: rep.setdefault((val(K['X'],w),val(K['P'],w)),w)
print("different U",len(rep))
for cnt in(True,False):
    mx=0
    for plan in product([None,0,2,'X','P'],repeat=4): mx=max(mx,len({play(rep[u],plan,cnt) for u in rep}))
    print("everything known except U, all 625 boarding plans of 4 steps:" if cnt else "CONTROL cells don't count visits:","U separated into at most",mx,"classes (limit 3)")
