from check import rd,can
from split import step
R=rd('m3.txt')
for i in (14,15,21,22,25):
    T,d,a,b=R[i]
    with open(f'n{i}.txt','w') as f:
        f.write(f'{T} {d[0]} {d[1]} {d[2]} 1 0 0\n')
        for t,u in((0,a),(1,b)):
            for p,v in sorted(u.items()): f.write(f'{t} {p[0]} {p[1]} {p[2]} {v}\n')
T,d,a,b=R[15];k0=can(a,b);x,y=a,b;mx=0;best=None;cs=[]
for t in range(1,T+1):
    n=len(x)+len(y);cs.append(n)
    if best is None or n<best[0]:best=(n,t-1,x,y)
    x,y=step(x,y)
    if can(x,y)==k0:print('same shape (turned/mirrored/sign) after',t,'d',[min(p[q] for p in list(x)+list(y))-min(p[q] for p in list(a)+list(b)) for q in range(3)])
print('cells per tick',cs);print('smallest phase',best)
