from dev import *
import random
# check fast slice rule against literal rule
random.seed(1);bad=0
for k in range(400):
    p=[0.3,0.6,0.8][k%3]
    w=[sum((random.random()<p)<<b for b in range(16)) for _ in range(6)]
    s=set().union(*[sites(w[x],x) for x in range(6)])
    n,fi=lit_step(s)
    st,c=inner(tuple(w[1:5]),w[0],w[5])
    if tuple(pack(n,x) for x in(1,2,3,4))!=st or c!=((2,1,1) in fi) or any(not(0<=x<6 and 0<=y<4 and 0<=z<4) for x,y,z in n):bad+=1
print('literal vs slice mismatches',bad)
for d in load()[:20]:
    res={}
    for side in(0,1,2):
        for pos in range(16) if side<2 else [0]:
            st,_=boot(d,side,pos);res[side,pos]=st
    r=[]
    for side in(0,1):
        good=[]
        for pos in range(16):
            # all reachable cycle-start states over all messages
            seen={res[side,pos]};todo=[res[side,pos]];ok=True
            while todo and ok:
                s=todo.pop()
                for bl in(0,1):
                    for br in(0,1):
                        n,o=cyc(d,s,bl,br); ok&=(o==(br if side==0 else bl))
                        if n not in seen:
                            seen.add(n);todo.append(n)
                if len(seen)>5000:ok=None;break
            if ok:good.append((pos,len(seen),res[side,pos]))
        r.append(good)
    st0=res[2,0]
    tab=[cyc(d,st0,a,b)[1] for a in(0,1) for b in(0,1)]
    if d['n']<=2 or len(r[0])>10 :
      print('start',d['n'],'claimed',d['FL'])
      for side in(0,1):print('  damaged',side,[g[0] for g in r[side]],'cycle states',{g[1] for g in r[side]},'state',{' '.join('%04X'%x for x in g[2]) for g in r[side]})
      print('  undamaged: outputs for (bl,br)=00,01,10,11',tab,'%04X %04X %04X %04X'%st0)
    else: print('start',d['n'],[ [g[0] for g in q] for q in r]==[d['FL'],d['FL']],tab)
