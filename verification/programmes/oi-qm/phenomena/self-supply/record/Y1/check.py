"""Y1 checks (raw rounded rule, q=2). Exact laws for a small noisy box; 3-D runs with sim.py."""
import math
from sim import *
from sim2 import late
ok=True
def want(name,c,info=''):
    global ok; ok&=bool(c); print(('ok   ' if c else 'FAIL ')+name,info,flush=True)
# 1. exact law of the two slices of n cells with prescribed outside; every written value replaced by a random one with prob d
def exact(cells,outside,d,T,kind='fresh',start=None):
    n=len(cells); N=1<<n; idx={c:i for i,c in enumerate(cells)}; f=np.zeros((N,N)); f[start or (0,0)]=1; Js=[]
    v=np.arange(N)
    for t in range(1,T+1):
        F=np.zeros(N,int)
        for c,i in idx.items():
            s=np.zeros(N,int)
            for a in range(3):
                for e in(1,-1):
                    r=list(c); r[a]+=e; r=tuple(r); s+=((v>>idx[r])&1) if r in idx else outside(t,r)
            F|=((s>=2)&(s<=4)).astype(int)<<i
        w=np.arange(N); g=f[w[None,:]^F[:,None],v[:,None]]            # g[v,w]=f[w^F(v),v]
        for i in range(n):
            if kind=='fresh': g=(1-d/2)*g+d/2*g[:,w^(1<<i)]
            else: m=(w>>i)&1; g=np.where(m[None,:]==1,(1-d)*g,g+d*g[:,w^(1<<i)])     # resets to 0
        f=g; p=f[f>0]; Js.append(float((p*np.log(p)).sum()+2*n*math.log(2)))
    return Js,f
box=[(x,y,0) for x in(0,1) for y in(0,1)]+[(2,0,0)]; n=len(box); d=.05
st=lambda t,r:(t//2+sum(r[:2]))%2
for nm,o in(('quiet',lambda t,r:0),('stripes held outside',st)):
    J,_=exact(box,o,d,120,start=(3,5)); M=2*n*math.log(2)
    want('forget_two, outside '+nm,all(J[t-1]<=(1-d)**t*M+1e-9 for t in range(2,121,2)),'J at 2,40,120: %.3f %.3f %.5f ; bound %.3f %.3f %.5f'%(J[1],J[39],J[119],*[(1-d)**t*M for t in(2,40,120)]))
J,f=exact(box,lambda t,r:0,d,300,'reset',start=(3,5)); want('control: noise that resets to 0 in quiet surroundings makes the box MORE known',J[-1]>J[5] and J[-1]>.99*2*n*math.log(2),'J %.3f -> %.3f of %.3f; weight on the resting state %.4f'%(J[5],J[-1],2*n*math.log(2),f[0,0]))
# 2. sharpness: repetition under the trivial law X(t+1)=X(t-1)
from statistics import NormalDist
rows=[]
for d in(2**-6,2**-11):
    for L in(10,100,1000):
        c=2*L**3; h=math.log(2)-(-(2/3)*math.log(2/3)-(1/3)*math.log(1/3)); up=math.log(c*math.log(2)/h)/-math.log(1-d)
        z=NormalDist().inv_cdf(2/3); rep=math.log(math.sqrt(c)/z)/-math.log(1-d)*2; rows.append((L,round(rep*d,2),round(up*d,2)))
want('repetition reaches the bound up to < 0.9/d ticks',all(0<=u-r<.9 for _,r,u in rows),'(L, reached x d, bound x d) %s'%rows[:3])
# 3. columns
want('quarter columns: own cells right after 2L ticks, nothing else touched, 170 ticks',all(t1(L,7)[0]<=2*L+1 and not t1(L,7)[1] for L in(1,4,8,16)))
def dense(act,L=4,T=120,seed=3):
    rng=np.random.default_rng(seed); sh=(12,12,2*T+60); x,y,z=np.indices(sh); Z0=sh[2]//2; q=act(x,y); m=q&(z>=Z0)&(z<Z0+L)
    P,C=[np.where(m,rnd(rng,sh),U(0))^bg(sh,s) for s in(0,1)]; stray=False
    for t in range(2,T+2): P,C=step(P,C); e=C^bg(sh,t); stray|=bool(e[~q].any())
    return stray,bool(e[:,:,Z0-20:Z0+20].any())
want('a THIRD of the columns (x+y divisible by 3) works as well',dense(lambda x,y:(x+y)%3==0)==(False,False))
want('control: half of the columns (x+y even) does not',dense(lambda x,y:(x+y)%2==0)[1])
a=late((1,0)); want('one later fault in the column beside an unknown one makes a growing source',sum(v[0] for v in a.values())==26 and a[3][1][1]>a[3][1][0],a)
want('control: fault two columns away or diagonal: nothing stays',all(v[0]==0 for o in((1,1),(2,0)) for v in late(o).values()))
op,he=column(8,6,False,512),column(8,6,True,2048); want('noisy column: open ends stay known, ends HELD at the right values forget',op[2]<.15 and he[2]>.48,(op,he))
# 5. S2's C5 (time) and C6 (block 2x2x2, one half-world), exhaustive in 3-D
def last_wrong(slots,T,win):
    sh=(8,8,2*T+20); Z0=sh[2]//2; k=len(slots); n=1<<k; worst=0; bad=0
    for b in range(0,n,64):
        S=[bg(sh,0),bg(sh,1)]
        for i,(c,sl) in enumerate(slots): S[sl][3+c[0],3+c[1],Z0+c[2]]^=U(sum((((b+j)>>i)&1)<<j for j in range(64) if b+j<n))
        P,C=S; m=U(0)
        for t in range(2,T+2):
            P,C=step(P,C); e=C^bg(sh,t)
            if any(e[3+c[0],3+c[1],Z0+c[2]] for c in win): worst=max(worst,t)
        for c in win: r=(3+c[0],3+c[1],Z0+c[2]); m=m|(C^bg(sh,T+1))[r]|(P^bg(sh,T))[r]
        bad+=bin(int(m)).count('1')
    return worst+1,bad,n         # both slots right from tick worst+1 on (slice s = tick s-1)
r=[last_wrong([((0,0,i),s) for i in range(L) for s in(0,1)],30,[(0,0,i) for i in range(L)])[0] for L in range(1,6)]
want('C5: column of L unknown cells, all contents: known from tick',r==[3,4,7,8,11],r)
cube=list(itertools.product((0,1),repeat=3))
r=last_wrong([(c,(sum(c)+1)%2) for c in cube],40,cube); print('     C6 (block 2x2x2, one half-world, tick 40): own cells right for',r[2]-r[1],'of',r[2])
# 4. more symmetries: one half-world run 2k ticks ahead; one box of two separate boxes run ahead; flips of a whole class as noise
def bit(sh,seed): r=np.random.default_rng(seed); return rnd(r,sh),rnd(r,sh)
sh=(8,8,8); par=sum(np.indices(sh))%2==0
def adv(s,k):
    for _ in range(k): s=step(*s)
    return s
def ahead(s,k): t=adv(s,2*k); return np.where(par,t[0],s[0]),np.where(par,s[1],t[1])      # half-world: older slot even sites, newer slot odd sites
s=bit(sh,1); A=adv(ahead(s,5),23); B=ahead(adv(s,22),5); A2=adv(ahead(s,5),22)
want('one half-world 10 ticks ahead commutes with the rule',all((p==q).all() for p,q in zip(A2,B)) and not all((p==q).all() for p,q in zip(ahead(s,5),s)))
sh=(14,8,8); x,y,z=np.indices(sh); b1=(x>=2)&(x<5)&(y>=2)&(y<5)&(z>=2)&(z<5); b2=(x>=8)&(x<11)&(y>=2)&(y<5)&(z>=2)&(z<5); r=bit(sh,2)
s=tuple(np.where(b1|b2,c,U(0)) for c in r)
def ab(s,k): t=adv(s,k); return tuple(np.where(b2,q,p) for p,q in zip(s,t))
want('quiet: one of two separate boxes 7 ticks ahead commutes with the rule',all((p==q).all() for p,q in zip(adv(ab(s,7),31),ab(adv(s,31),7))))
sh=(8,8,8); s=bit(sh,3); u=s; rng=np.random.default_rng(4)
for t in range(60):
    s=step(*s); u=step(*u); c=u[1].copy()
    for p in(par,~par): c[p]^=rnd(rng,1)[0]
    u=(u[0],c)
want('fully correlated noise (whole class flipped at random every tick): relations inside a class exact, single values random',all((((s[1]^u[1])[p]==(s[1]^u[1])[p][0]).all()) for p in(par,~par)))
print('all as expected' if ok else 'NOT as expected')
