from strong import *
for v in bits:
    cuts=Counter()
    for h,u in product((0,1),bits):
        R=run(h,u,v)
        a=tuple((w,R[3][w]) for w in dom[5] if R[3][w]!=3)
        b=tuple((w,R[4][w]) for w in dom[4] if w!=left and R[4][w]!=3)
        cuts[(a,b)]+=1
    print('triple',v,'distinct',len(cuts))
    for state,count in cuts.items():print(count,state)
