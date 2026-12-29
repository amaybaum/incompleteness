from traj import *
a,b=start(3,1,[.5*pi]*3)
for t in range(20):a,b=step(a,b)
a={p:v for p,v in a.items() if p!=(1,1,1)};b={p:v for p,v in b.items() if p!=(1,1,1)}
m=[min(p[q] for p in list(a)+list(b)) for q in range(3)]
sh=lambda u:{(p[0]-m[0],p[1]-m[1],p[2]-m[2]):v for p,v in u.items()}
a,b=sh(a),sh(b);a0,b0=a,b
for t in range(21):
    print(t,'E %.2f'%E(a,b),'u(t-1)',sorted(a.items()));a,b=step(a,b)
    for d in range(-6,7):
        for s in (1,-1):
            f=lambda u:{(p[0]+d,p[1]+d,p[2]+d):s*v for p,v in u.items()}
            if a==f(a0) and b==f(b0):print('   repeats after',t+1,'shift',d,'sign',s)
T,d=10,-2
open('pat/diag.txt','w').write('10 -2 -2 -2 1 0 0\n'+''.join(f'{t} {p[0]} {p[1]} {p[2]} {v}\n' for t,u in((0,a0),(1,b0)) for p,v in u.items()))
