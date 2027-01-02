# separate dense check of a design file, from the four points of the task; everything that must not matter is random
import numpy as np,json,sys
for f in sys.argv[1:]:
    d=json.load(open(f)); a=d['a']; T=d['T']; o=d['o']; opt=d.get('options',[]); R=next((int(x[2:]) for x in opt if x[:2]=='R='),2)
    if set(opt)&{'nofault','noexch'}: print(f,'skipped',opt); continue
    rng=np.random.default_rng(5); H=R*T; e=int('sh1' in opt); P=H+2+e; X,Y,Z=np.meshgrid(*[np.arange(-P,n+P) for n in a],indexing='ij')
    far=lambda W,n:np.maximum(0,np.maximum(-W,W-n+1)); D=far(X,a[0])+far(Y,a[1])+far(Z,a[2]); S=X+Y+Z; box=D==0
    def matter(t): return D<=H+e-t-((S+t+o)%2)          # older cells reach one cell less far
    def st(l):
        q=np.zeros(D.shape,int)
        for c in l: q[c[0]+P,c[1]+P,c[2]+P]=1
        return q
    E=st(d['E']); noise=rng.integers(0,2,D.shape); free=~matter(0)&~box; assert not (E*(box|free)).any()
    E=np.where(free,noise,E); C=[st(d['A']),st(d['B'])]; assert (C[0]!=C[1]).any()
    def go(s,t0,t1):
        for t in range(t0,t1):
            n=sum(np.roll(s,k,i) for i in range(3) for k in(1,-1)); s=np.where((S+t+o)%2==1,s^((n>=2)&(n<=4)),s)
        return s
    run=[[np.where(box,c,E)] for c in C]
    for h in run:
        for t in range(H): h.append(go(h[-1],t,t+1))
    bad=[];cnt=[0]*4
    def need(s,t,k0,i,nm,w):
        for k in range(k0,R+1):
            s=go(s,t,k*T); t=k*T; cnt[nm]+=1
            if nm==1 and e and (s!=run[i][k*T])[D==1].any(): bad.append(('shell',i,w,k))
            if (s!=C[i])[box].any(): bad.append((nm,i,w,k))
    for i in(0,1):
        need(run[i][0],0,1,i,0,None)
        for t in range((R-1)*T):
            for c in zip(*np.where(box&((S+t+o)%2==0))): s=run[i][t].copy(); s[c]^=1; need(s,t,t//T+2,i,1,(t,c))
        for t in range(1,(R-1)*T+1): need(np.where(box,run[i][t],run[1-i][t]),t,(t-1)//T+2,i,2,t)
    rep=[int(((run[i][T]!=E)&matter(T)&~box).sum()) for i in(0,1)]
    diff=[int(((run[0][t]!=run[1][t])&matter(t)&~box).sum()) for t in range(T+1)]
    print(f.split('/')[-1],'OK' if not bad else ('BAD',bad[:4]),'checks',cnt[:3],'outside cells unlike the start at T:',rep,'outside A/B differences per tick:',diff,'supply ones',len(d['E']),'of',int((matter(0)&~box).sum()),'A',d['A'],'B',d['B'])
