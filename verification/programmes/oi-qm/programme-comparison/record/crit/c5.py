from dev import *
from collections import Counter
hx=lambda s:' '.join('%04X'%x for x in s)
bits=lambda f:[i for i in range(9) if f>>i&1]
d=load()[0]
C=d['C'];CT=T(C,3)
print('F(C,D) undamaged fires cubes',bits(F(C,d['D'])))
g=defaultdict(list)
for p in range(16): g[tuple(bits(F(C^1<<p,d['D'])))].append(p)
for k,v in g.items(): print('  flips',v,'-> cubes',k)
for name,(l,r) in dict(none=(C,CT),f0=(C^1,CT),f10=(C^1<<10,CT),f3=(C^8,CT),f9=(C^1<<9,CT),f1=(C^2,CT)).items():
    st=start(d);tr=[hx(st)]
    for a,b in [(l,r)]+idles(d):
        st,_=inner(st,a,b);tr.append(hx(st))
    print(name,' | '.join(tr[:5]+tr[-1:]))
# the 'mixed' cases: what are they?
for d in load()[:2]:
  home,_=boot(d,0,d['FL'][0])
  for sl in range(4):
    for b in range(16):
      s=list(home);s[sl]^=1<<b;s=tuple(s)
      o={(x,y):cyc(d,s,x,y)[1] for x in(0,1) for y in(0,1)}
      if all(o[k]!=k[1] for k in o):
        seen={s};todo=[s];tab=set()
        while todo:
          q=todo.pop()
          t=tuple(cyc(d,q,0,y)[1] for y in(0,1));tab.add((q,t))
          for x in(0,1):
            for y in(0,1):
              n,_=cyc(d,q,x,y)
              if n not in seen:seen.add(n);todo.append(n)
        print('start',d['n'],'slice',sl,'bit',b,'states',len(seen),'output tables (for bit 0,1)',Counter(t for _,t in tab), 'home',hx(home),'other',{hx(q) for q in seen if q!=s})
