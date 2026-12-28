from cross import *
B=list(product((0,1),repeat=3)); P=15
box=lambda H,t:(frozenset(m for m in H[t][0] if -1<=m[0]<=D+1 and -3<=m[1]<=1),frozenset(H[t][1]))
g=[{},{},{}]
for x in product(B,repeat=3):
    H=play(list(x),P,2*P+3)
    for i in range(3): g[i].setdefault(x[i],set()).add(box(H,i*P+2))
print("box at phase 2 a function of current data only:",[all(len(v)==1 for v in f.values()) for f in g],"run2=run3:",g[1]==g[2])
# movers that leave the box never come back: lanes cross only inside the box
print("lane crossings:",sorted((x,y) for x in(0,D) for y in(0,-1,-2)))
mv,_,_=build(list(B),P); print("supply lanes:",sorted({(d,m[1] if d in'EW' else m[0]) for *m,d in mv}))
