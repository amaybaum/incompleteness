from dev import *
from collections import Counter
for d in load()[:2]:
  names='D M N E'.split()
  for side in(0,1):
    home,_=boot(d,side,d['FL'][0]); cnt=Counter(); detail=defaultdict(list)
    for sl in range(4):
      for b in range(16):
        s=list(home);s[sl]^=1<<b;s=tuple(s)
        adj={};todo=[s];seen={s}
        while todo:
            q=todo.pop();adj[q]={}
            for bl in(0,1):
                for br in(0,1):
                    n,o=cyc(d,q,bl,br);adj[q][bl,br]=(n,o)
                    if n not in seen:seen.add(n);todo.append(n)
        h=lambda k:(k[1] if side==0 else k[0]); g=lambda k:(k[0] if side==0 else k[1])
        nxt=all(o==h(k) for k,(n,o) in adj[s].items())
        nright=sum(o==h(k) for k,(n,o) in adj[s].items())
        # return surely: every infinite message sequence reaches home = no cycle avoiding home
        ret=set([home]) if home in seen else set()
        ch=True
        while ch:
            ch=False
            for q in seen-ret:
                if all(n in ret for n,o in adj[q].values()):ret.add(q);ch=True
        first1=all(n==home for n,o in adj[s].values())
        may=home in seen
        deaf=all(o==0 for q in seen for n,o in adj[q].values()); one=all(o==1 for q in seen for n,o in adj[q].values())
        alw=all(o==h(k) for q in seen for k,(n,o) in adj[q].items())
        wrongside=all(o==g(k) for q in seen for k,(n,o) in adj[q].items())
        depH=any(adj[q][k][1]!=adj[q][(k[0],1-k[1]) if side==0 else (1-k[0],k[1])][1] for q in seen for k in adj[q])
        cls=('always right' if alw else 'silent for ever' if deaf else 'fires for ever' if one else 'follows damaged side' if wrongside else 'mixed')
        # does repeating the 9 idle drives bring back the home state?
        r=s
        for a,bb in idles(d): r,_=inner(r,a,bb)
        cnt['next right']+=nxt;cnt['next right count %d/4'%nright]+=1;cnt['home after 1 cycle']+=first1;cnt['home surely']+=(s in ret);cnt['home possible']+=may;cnt[cls]+=1;cnt['healthy bit never matters']+=(not depH);cnt['home after idle']+=(r==home)
        detail[(names[sl],'next ok' if nxt else 'next WRONG','home' if s in ret else 'maybe' if may else 'never home',cls)].append(b)
    print('start',d['n'],'damage side',side,dict(cnt))
    for k,v in sorted(detail.items()):print('   ',k,v)
  # both sides damaged once / flips at check of both sides / two flips on one side
  def verdict(st,side):
    seen={st};todo=[st];okL=okR=True;any1=False
    while todo:
        q=todo.pop()
        for bl in(0,1):
            for br in(0,1):
                n,o=cyc(d,q,bl,br);okL&=(o==bl);okR&=(o==br);any1|=bool(o)
                if n not in seen:seen.add(n);todo.append(n)
    return 'left' if okL else 'right' if okR else 'silent' if not any1 else 'mixed'
  def run(l,r):
    st=start(d);st,_=inner(st,l,r)
    for a,b in idles(d):st,_=inner(st,a,b)
    return st
  C=d['C'];CT=T(C,d['type'])
  print(' one flip each side:',Counter(verdict(run(C^1<<p,CT^1<<q),0) for p in range(16) for q in range(16)))
  print(' two flips left:',Counter(verdict(run(C^1<<p^1<<q,CT),0) for p in range(16) for q in range(p)))
  print(' failing positions, left/right:',[(p,verdict(run(C^1<<p,CT),0),verdict(run(C,CT^1<<p),0),'occupied' if C>>p&1 else 'empty') for p in range(16) if p not in d['FL']])
  print(' one flip in the inner slices at tick 0, no check flip:',Counter((i,verdict((lambda st:[st:=inner(st,a,b)[0] for a,b in [(C,CT)]+idles(d)][-1])(tuple(x^(1<<b) if j==i else x for j,x in enumerate(start(d)))),0)) for i in range(4) for b in range(16)))
