from itertools import permutations,product
import random
def outcomes(im,q,dirs):  # im: list of (R',K') contents as numbers x*q+p ; one digit of each, second direction may depend on the first answer
    f=[[ (a*(v//q)+b*(v%q))%q for v in range(q*q)] for a,b in dirs];best=0
    for o in(0,1):
        for g in f:
            cl={}
            for pt in im: cl.setdefault(g[pt[o]],[]).append(pt[1-o])
            best=max(best,sum(max(len({h[v] for v in c}) for h in f) for c in cl.values()))
    return best
D={2:[(1,0),(0,1),(1,1)],3:[(1,0),(0,1),(1,1),(1,2)]}
pts=list(product(range(4),repeat=2))
for dirs in(D[2],D[2][:2]):
    n=h=hc=0;mn=9
    for im in permutations(pts,4):
        n+=1;k=outcomes(im,2,dirs);const=len({a for a,_ in im})==1 or len({b for _,b in im})==1
        if k<=2:h+=1;hc+=const
        if not const:mn=min(mn,k)
    print("q=2, questions",len(dirs),": ways",n,"within the limit",h,"of these all-in-one-particle",hc,"| least number of outcomes otherwise",mn,"(limit 2)")
R=random.Random(4)
for dirs in(D[3],D[3][:2]):
    mn=99;cnt=0;ex=None
    for t in range(60000):
        a,b=R.randint(2,9),R.randint(2,9)
        if a*b<9: continue
        A,B=R.sample(range(9),a),R.sample(range(9),b);P=[(x,y) for x in A for y in B];im=R.sample(P,9)
        if len({x for x,_ in im})==1 or len({y for _,y in im})==1: continue
        cnt+=1;k=outcomes(im,3,dirs)
        if k<mn:mn=k;ex=im
    print("q=3, questions",len(dirs),": samples",cnt,"least number of outcomes",mn,"(limit 3)")
