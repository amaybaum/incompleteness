import sys;sys.path.insert(0,'my2')
from w import *;import pickle,random,time
# search one parity half: u on even cells, v on odd cells of a 4x4 box, <=4 cells, values +-1,+-2, E=8
cells=[(0,x,y) for x in range(4) for y in range(4) if (x+y)%2==0]+[(1,x,y) for x in range(4) for y in range(4) if (x+y)%2]
seen=set();G={};stand={};n=0
for k in(1,2,3,4):
    for c in itertools.combinations(cells,k):
        for vals in itertools.product((1,-1,2,-2),repeat=k):
            if 2*sum(a*a for a in vals)>16+0 and k<3:continue
            if sum(a*a for a in vals)>8:continue
            st=({},{})
            for (i,x,y),a in zip(c,vals):st[i][x,y]=a
            e=E(st)
            if e>8:continue
            p0,k0=norm(st)
            if k0 in seen:continue
            seen.add(k0);n+=1;s=st
            for t in range(1,9):
                s=step(s)
                if len(s[0])+len(s[1])>8:break
                p,k1=norm(s)
                if k1==k0:
                    d=(p[0]-p0[0],p[1]-p0[1])
                    (G if d!=(0,0) else stand).setdefault((e,t,d),[]).append(k0);break
print('states tried',n);print('movers',{k:len(v) for k,v in G.items()});print('standing',{k:len(v) for k,v in stand.items()})
for k in G:print(k,G[k][:3])
print([ (k,v[:2]) for k,v in stand.items() if k[0]<=3])
pickle.dump((G,stand),open('my2/g.pkl','wb'))
# reversibility, energy on random states
R=random.Random(1);ok=True
for _ in range(200):
    s=({(x,y):R.randint(-4,4) for x in range(4) for y in range(4)},{(x,y):R.randint(-4,4) for x in range(4) for y in range(4)});s=add(s);e=E(s);q=s
    for t in range(12):q=step(q);ok&=E(q)==e
    q=(q[1],q[0])
    for t in range(12):q=step(q)
    ok&=(q[1],q[0])==s
print('F1 reversible+energy',ok)
