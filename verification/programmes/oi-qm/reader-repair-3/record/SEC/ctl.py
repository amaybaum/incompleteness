import sys;sys.path.insert(0,'SEC')
from r4 import *
for con in ((0,),(1,),(0,1)):
    r=[0,0];ex=None
    for k in (1,2,3,4):
        for S in shapes(k):
            cl,s=stat(S,2,con)
            with Cadical153(bootstrap_with=cl) as so:
                a=so.solve();r[a]+=1
                if a and k==3 and not ex: ex=S
    print('exit demanded in contents',con,'possible',r[1],'impossible',r[0],ex)
# theorem says more: no single cell q of S may have exits in both contents
r=[0,0]
for k in (1,2,3,4):
    for S in shapes(k):
        for q in S:
            cl,s=stat(S,2,());n=max(abs(x) for c in cl for x in c)
            for sg in (0,1):
                val=lambda c:s[c]*(-1 if sg and c in S else 1); big=[]
                for e in N6:
                    p=add(q,e);oth=[val(add(p,f)) for f in N6 if add(p,f)!=q]
                    for z in (1,-1):
                        n+=1;o=n;big.append(o);cl.append([-o,-z*val(q)]);cl.append([-o]+[z*x for x in oth])
                        for a,b in itertools.combinations(oth,2): cl.append([-o,-z*a,-z*b])
                cl.append(big)
            with Cadical153(bootstrap_with=cl) as so: r[so.solve()]+=1
print('one named cell with exits in both contents: possible',r[1],'impossible',r[0])
sys.argv=['x'];src=open('SEC/rest.py').read().split('for L in')[0];exec(src)
for L in (3,4): print('straight steps',L,solve([(i,0,0) for i in range(L+1)],3,range(1,L)))
