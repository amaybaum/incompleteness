"""Raw one-step interventions. Run from common with python3 -B use.py."""
import sys
from pathlib import Path
sys.path[:0]=[str(Path(__file__).parent), str(Path(__file__).parents[1]/"A"/"depth")]
from wait import run, D, N, move, O
import numpy as np
import recovery

def scan(t,orig,get):
    """For every context, change just one input across its active alphabet."""
    v=get(t,O)
    alpha=sorted(set(v))
    tables=[]
    for j,s in enumerate(N):
        old=get(t-1,s)
        h=1+sum(get(t,move(s,d)) for d in N)-v
        z=get(t+1,s)
        assert np.array_equal(((h+v)//3-old)%8,z)
        y=np.array([((h+a)//3-old)%8 for a in alpha]).T
        tables.append(y)
        relation=[set(r) for r in y.T]
        adj=[{k for k,w in enumerate(relation) if w&r} for r in relation]
        for k in range(len(adj)):
            for r in adj:
                if k in r:r.update(adj[k])
        # connected components give the finest common coarse reading
        cls=[min(r) for r in adj]
        eff=sum(len(set(r))>1 for r in y)
        print(orig,t,j,''.join(map(str,alpha)),len(set(map(tuple,y))),eff,
              ''.join(map(str,cls)),''.join(map(str,z)))
        if len(set(cls))>1:
            for a,b in zip(alpha,relation):
                print('   ',a,list(map(int,sorted(b))))

    # Additional test. Combine neighbours, still at exactly one time.
    def components(mask):
        r=[set() for a in alpha]
        for a in range(len(alpha)):
            r[a]={tuple(tab[z,a] for j,tab in enumerate(tables) if mask>>j&1) for z in range(len(v))}
        rep=list(range(len(alpha)))
        for j,x in enumerate(r):
            for k,y in enumerate(r):
                if x&y:
                    u,b=rep[j],rep[k]
                    rep=[min(u,b) if z in (u,b) else z for z in rep]
        return ''.join(map(str,rep))
    words={mask:components(mask) for mask in range(1,64)}
    for n in (2,len(alpha)):
        ok=sorted((m.bit_count(),m,c) for m,c in words.items() if len(set(c))>=n)
        print('combine',orig,t,n,len(ok),ok[:3])
    assert not any(len(set(words[1<<j]))>1 for j in range(6))

if __name__=='__main__':
    _,w=run([(0,1)],D,[None],17,detail=True)
    for t in (4,6,10,12,16):
        scan(t,'W',lambda i,s:w[i][(slice(None),)+s])
    g=recovery.Grid(80)
    for r in (0,1):
        u=[g.run(recovery.fixed(None,(*d,r),p),-54,33) for p in D for d in D]
        scan(32,'A'+str(r),lambda i,s:np.array([g.digit(h[i],s[2],s[0],s[1]) for h in u]))
