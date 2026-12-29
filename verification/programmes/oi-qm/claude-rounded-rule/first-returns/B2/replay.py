import sys
def go(cnf,sol):
    true=set()
    for l in open(sol):
        if l.startswith('v'):
            true.update(int(a) for a in l[1:].split())
    m=open(cnf+'.map').read().split('\n'); h=list(map(int,m[0].split())); wx,wy,wz,T,dx,dy,dz,sg,M,q,c,V=h
    bg=c if q else M
    sl=[{},{}]
    for l in m[1:]:
        if not l: continue
        a=list(map(int,l.split())); v=sum(1 for k in a[4:] if k in true)
        if v!=bg: sl[a[0]][tuple(a[1:4])]=v-bg
    if T==1: pass
    a,b=sl; a0,b0=dict(a),dict(b)
    if len(sys.argv)>3:
        with open(sys.argv[3],'w') as g:
            g.write(f'{T} {dx} {dy} {dz} {sg} {q} {c}\n')
            for t,u in ((0,a0),(1,b0)):
                for p,v in sorted(u.items()): g.write(f'{t} {p[0]} {p[1]} {p[2]} {v}\n')

    nb=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
    ok=True;mx=0;ev=0;base=c if q else 0
    for n in range(1,20*T+1):
        cells=set(a)
        for p in b:
            for e in nb: cells.add((p[0]+e[0],p[1]+e[1],p[2]+e[2]))
        o={}
        for p in cells:
            S=sum(b.get((p[0]+e[0],p[1]+e[1],p[2]+e[2]),0) for e in nb)+6*base
            if not q and abs(S)>1: ev+=1
            v=(S+1)//3-(a.get(p,0)+base)
            if q: v%=q
            v-=base
            if v: o[p]=v
        a,b=b,o
        if b: mx=max(mx,max(abs(v) for v in b.values()))
        if n%T==0:
            k=n//T; s=sg**k if sg<0 else 1
            sh=lambda u:{(p[0]+k*dx,p[1]+k*dy,p[2]+k*dz):s*v for p,v in u.items()}
            if a!=sh(a0) or b!=sh(b0): ok=False;break
    print('REPLAY 20 periods',ok,'max|u|',mx,'|S|>=2 events',ev,'cells',len(a0),len(b0))
if __name__=='__main__': go(sys.argv[1],sys.argv[2])
