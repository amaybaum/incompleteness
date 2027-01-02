"""Second opposition to world W (folder S4c). Exact fractions; world.tick run by the opponent's engine, and an own model of the law."""
import time
from second import *
t0=time.time(); bad=0; rng=random.Random(21)
def ok(n,c,x=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+n,x,'[%.0fs]'%(time.time()-t0),flush=True)
z,x_,b1,b2=(0,0,5),(5,0,0),(3,0,4),(-3,0,4); Q=lambda d:('q',V.L.index(d)); T0=((1,0,0),(0,-1,0),(0,0,1))
ID=next(i for i,b in enumerate(V.BASES) if T0 in b); Lf,Rt=('L',),('R',)
# 1 near/far, crowded or sparse, chains, start records changed too; the view shrinks by r places per tick
def search(sec,r,look=None):
    n=s=c=d=0; t1=time.time()
    while time.time()-t1<sec:
        T=rng.choice((1,2,2,3)); kind=rng.choice(('mix','chain','move')); hi=7+4*T; X=range(hi+1); n0=rng.randint(6,9) if T==1 else rng.randint(5,8) if T==2 else rng.randint(3,5)
        occ=rng.sample(list(X),n0) if rng.random()<.5 else list(range(rng.choice((0,1)),n0))
        C=rworld(rng,occ,rng.randint(1,n0//2)); qs=[rng.randrange(30) for _ in 'abc']; rec={x:rng.randrange(8) for x in C}; A=rng.choice(([0,1],[0,hi]))
        B=prog(rng,X,T,qs,kind); pl=range(-T,hi+T+1); ref=None; view=look or vis(pl,lambda t,x:all(abs(x-a)>r*t for a in A))
        for j in range(3):
            P={**B,**prog(rng,A,T,qs,rng.choice(('mix','move','chain')))} if j else B; R={**rec,**{a:rng.randrange(8) for a in A if a in C}} if j else rec
            q=exact(C,P,T,(lambda S,t:view(S,t,A)) if look else view,R); n+=1; ref=ref or q; s+=q!=ref
        if r==2 and not look: c+=1; d+=own(C,P,T,pl,rng,R)!=exact(C,P,T,lambda S,t:tuple((x,x in S[0],S[1].get(x,0),(S[3].get(x,())+(0,))[0]) for x in pl),R)
    return n,s,c,d
n,s,c,d=search(14,2); ok('1a nothing visible farther than 2 places per tick changes; own model written from the prose agrees',s==d==0,f'{n} runs, {c} programs compared')
n,s,_,_=search(7,1); ok('1b control: with 1 place per tick instead of 2 the same search finds changes',s>0,f'{s} of {n}')
lk=lambda S,t,A: tuple((x,S[0][x][0]=='l') for x in sorted(S[0]) if all(abs(x-a)>2*t for a in A))
n,s,_,_=search(4,2,lk); ok('1c control: if one could see whether a far half is linked, the search finds signals',s>0,f'{s} of {n}')
# 2 the claim rule: a far test on the partner of a doubly claimed carrier shows nothing
def claim(a):
    C={0:('d',x_),**V.linked(1,9,T0),10:('d',b1),2:('d',z)}
    return exact(C,{0:[('c',ID),Q(z)],1:[Q(z),Q(b1)],9:a},2,vis(range(-2,5)))
ok('2 a carrier claimed by two tests, its far partner tested, compared or moved: same chances near it',claim([])==claim([Q(z)])==claim([('c',ID)])==claim([Lf])==claim([Lf,Q(x_)])==claim([Rt,('c',ID)]))
# 3 chain of tests through five links, worked off in the same tick as the far act
def chain(a):
    C={0:('d',z),11:('d',b1)}; pl={}
    for k in range(5): C.update(V.linked(2*k+1,2*k+2,V.REL[3*k]))
    for k in range(6): pl[2*k]=[('c',k)]
    pl[0]=a; return exact(C,pl,1,lambda S,t: tuple(S[3].get(x,(0,))[0] for x in range(4,12)))
ok('3 five links joined by tests in one tick; first test changed or absent: records from place 4 on unchanged',chain([('c',0)])==chain([])==chain([Q(x_)])==chain([('c',3)]))
# 4 both partners move in the same tick, many times
g=n=0
for _ in range(400):
    C=rworld(rng,rng.sample(range(8),6),3); P=prog(rng,range(-4,12),4,[0],'mv2'); S=(C,{},{x:tuple(p) for x,p in P.items()},{}); at={x:x for x in C}; w=names(C)
    for t in range(4):
        cm=V.commands(S[0],S[1],S[2]); mv=V.moves(S[0],cm); at={a:mv.get(y,y) for a,y in at.items()}; S=V.tick(S,None)
        n+=1; g+=V.mutual(S[0]) and names(S[0])=={at[a]:(k if k[0]=='d' else ('l',k[1],at[k[2]])) for a,k in w.items()}
ok('4 crowded rows, only moves: every half keeps its own partner',g==n,f'{n} ticks')
# 5 the speed 2 is reached for ever
def wave(a,T):
    C={0:('d',z),**{2*k:('d',z) for k in range(1,T+1)}}; P={0:[a]}
    for k in range(1,T+1): P[2*k]=[None]*(k-1)+[Lf,Rt]
    return exact(C,P,T,lambda S,t: 2*T in S[0])
ok('5 ordinary news does travel 2 places per tick: 20 places in 10 ticks',wave(None,10)!=wave(Rt,10))
# 6 contacts missing in the list of prohibitions
D=lambda a:exact(V.linked(0,9,T0),{0:[a]},1,lambda S,t: S[0].get(9,(0,0,0))[2:])
ok('6a seeing the distance column would signal: A moves or asks',len({tuple(D(a)) for a in (None,Rt,Q(z))})==3)
def reset(a):   # A may overwrite his half with +z and leave the column of the partner alone; B asks b1 before, A asks z after
    C=V.linked(0,9,T0); 
    if a: C[0]=('d',z)
    def pickrun(b):
        o=F(0)
        for u in range(0,100,2):
            S=V.tick((dict(C),{},{9:(Q(x_),)} if b else {},{}),lambda x,k:int(u>=k[0])); d=S[0][0]; o+=F(1,50)*(F(1,2) if d[0]=='l' else F(50+2*V.dot(z,d[1]),100))
        return o
    return pickrun(0),pickrun(1)
ok('6b overwriting a content would signal: chance of A\'s + is 1 or 1/2 according to whether B asked far away',reset(0)==(F(1,2),F(1,2)) and reset(1)==(1,F(1,2)),str(reset(1)))
# 7 the clause for endless chains agrees with long chains: open end and first records are even and independent
C={11:('d',b1)}; pl={}
for k in range(5): C.update(V.linked(2*k+1,2*k+2,V.REL[5*k]))
for k in range(1,6): pl[2*k]=[('c',k)]
g=True
for q in (z,x_,b1):
    r=exact(C,{**pl,1:[None,Q(q)]},2,lambda S,t: (S[1][1],)+tuple(S[3].get(x,(0,))[-1] for x in (2,4,6)) if t==2 else 0); g&=len(r)==128 and set(r.values())=={F(1,128)}
ok('7 chain of five tests with an untested open end: end and first three records even and independent',g)
# 8 S with settings made inside, from the own model
P={1:[Q(x_),('if',None,Lf),None,Q(z)],2:[('c',ID),None,Lf,Q(x_)],3:[None,None,Rt,Q(b1)],4:[Q(x_),('if',None,Rt),None,Q(b2)]}
e={}; sg=lambda r:1 if r==2 else -1
for h,p in own({i:('d',z) for i in (1,2,3,4)},P,4,range(6),rng).items():
    new=lambda t,x:h[t][x][2]; v=new(0,2)-3; a=int(new(3,2)>0); A=sg(new(3,1+a)); b=int(new(3,3)==0); B=sg(new(3,3+b))
    k,s=next((k,s) for k,q in ((0,b1),(1,b2)) for s in (1,-1) if V.app(V.BASES[ID][v],(b1,b2)[b])==tuple(s*i for i in q)); y=e.setdefault((v,a,k),[0,0]); y[0]+=p*A*B*s; y[1]+=p
S=lambda v:sum((-1 if (a,k)==(1,1) else 1)*e[v,a,k][0]/e[v,a,k][1] for a in (0,1) for k in (0,1)); vs={k[0] for k in e}
ok('8 own model: S = 14/5 for each record of the source, settings even and independent of that record',all(S(v)==F(14,5) and len({e[v,a,k][1] for a in (0,1) for k in (0,1)})==1 for v in vs) and sum(y[1] for y in e.values())==1,sorted(vs))
print('all as expected' if not bad else f'{bad} FAILED')
