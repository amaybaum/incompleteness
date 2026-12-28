from cross import *
import cross, random
random.seed(2); q=sites(D); B=list(product((0,1),repeat=3)); P=15
box=lambda H,t:(frozenset(m for m in H[t][0] if -1<=m[0]<=D+1 and -3<=m[1]<=1),frozenset(H[t][1]))
g=[{},{},{}]
for x in product(B,repeat=3):
    H=play(list(x),P,2*P+3)
    for i in range(3): g[i].setdefault(x[i],set()).add(box(H,i*P+2))
print("A. box at phase 2 = one fixed function of the current data, same in runs 1,2,3:",all(len(v)==1 for f in g for v in f.values()) and g[0]==g[1]==g[2])
xs=[random.choice(B) for _ in range(40)]; print("   forty random runs correct:",good(xs,P))
print("B. finite ring, supply that fits")
for L,K in((45,1),(60,2),(61,2),(90,4),(91,4),(150,8),(151,8)):
    res=[]
    for _ in range(6):
        runs=[random.choice(B) for _ in range(K)]
        mv,st,t=build(runs,P,t0=-12); mv={(x%L,y%L,d) for x,y,d in mv}; st=set(); v=(0,L-1);gone=None;ok=0;ready=0;alive=True
        while t<6*L:
            if t>=0:
                i,ph=divmod(t,P)
                if ph==2 and i>=K and alive:
                    if st-{(0,L-2)}=={v}: ready+=1
                    else: alive=False
                if ph==2*D+7 and i<K:
                    j,h,r=runs[i]; ok+=((0,L-2) in st)==bool(j) and ((0,0) in st)==bool(r if j else h)
                if gone is None and v not in st: gone=t
            mv,st=step(mv,st,size=L);t+=1
        res.append((ok,ready,gone))
    print("  ring",L,"runs",K,"-> (correct, later cycles that start clean, tick at which the mirror is destroyed):",res)
print("C. extra mirror standing ahead at (D+4,0), extra clock at m at 2D+13: second record")
for x in B:
    mv,st,t=build([x],P); 
    k=2*D+13-t; mv.add((0,k,'S')); st={(D+4,0)}; h=[]
    while t<2*D+15:
        if t in(2*D+7,2*D+14): h.append(int((0,0) in st))
        mv,st=step(mv,st); t+=1
    print("  j,h,r=",x,"first record",h[0],"second record",h[1])
print("D. longer memory: resets later by 2k")
for k in(0,1,5,20):
    print("  k",k,sum(good(list(x),P+2*k,shift=dict(reset_a=2*k,reset_m=2*k)) for x in product(B,repeat=2)),"of 64; m kept for",4+2*k,"ticks")
print("E. without the reading pulse, using the passing copy (11 pulses):",sum(good(list(x),P,drop=('read_a1',),shift={'set_b':-1}) for x in product(B,repeat=2)),"of 64")
