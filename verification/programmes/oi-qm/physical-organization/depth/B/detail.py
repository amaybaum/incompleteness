from pair import *
for v in Q:
    for b in (0,1):
        c=Counter()
        for h,u in product((0,1),Q):
            R=run(h,u,v,b)
            F=(R[3][L],tuple(R[4][w] if w!=A else 3+b for w in around(L)),R[5][L])
            c[F]+=1
        print(v,b,sorted(c.items()))
