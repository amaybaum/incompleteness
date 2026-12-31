import random,more,sys
d=tuple(map(int,sys.argv[1:4]));R=int(sys.argv[4]);T=int(sys.argv[5]);rnd=random.Random(int(sys.argv[6]));best=0
for it in range(int(sys.argv[7])):
    w=[(a:=rnd.randrange(3),{j for j in range(-2,d[a]+2) if rnd.random()<.5} or {0}) for _ in range(int(sys.argv[8]))]
    o,r=more.parts(d,w,R,T); s=min(r['y<z']+r['y>z'])
    if s>best: best=s;print(s,o,w,r,flush=True)
    if s==1<<(d[0]*d[1]*d[2]): break
