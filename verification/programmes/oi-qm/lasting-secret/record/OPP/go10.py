from layer import *
import time
T=lambda a:('t',a); C_=lambda a,b:('c',a,b); rng=random.Random(8)
w=Layer(6,start(6,[link(6,0,3,'s4y'),link(6,1,4,'q'),link(6,2,5,'q')]),64)
def corr(pl,f): return sum(p*f(s) for s,p in run(w,pl).items())
E=[corr([T(0)]*a+[T(3)]*b,lambda s:(-1)**(s[0]^s[3])) for a in(0,1) for b in(0,1)]
D=('d',1,T(2)); A=[([D],(1,-1,1,-1)),([T(1),D],(1,-1,1,-1))]; m=lambda o:('d',o[1]+3,m(o[2])) if o[0]=='d' else (o[0],)+tuple(c+3 for c in o[1:])
B=[([D],(1,-1,1,-1)),([C_(1,2),T(1),C_(2,1),D],(1,-1,-1,1))]
F=[corr([T(0)]*x+[T(3)]*y+A[x][0]+[m(o) for o in B[y][0]],lambda s:A[x][1][2*s[1]+s[2]]*B[y][1][2*s[4]+s[5]]) for x in(0,1) for y in(0,1)]
print('S = 4 link',E,'beside it two pairs with decisions',F,'S',max(abs(sum(E)-2*e) for e in E),'T',max(abs(sum(F)-2*e) for e in F))
h=(w.k0,0); t=time.process_time(); n=0
while time.process_time()-t<5:
    if n%200==0: k=h[0]; w.L={k:w.L[k]}; w.M={}
    h=w.act(h,rng.choice([T(rng.randrange(6)),('f',rng.randrange(6)),C_(*rng.sample(range(6),2)),C_(*rng.sample(range(6),2))])); n+=1
print('contacts between any cells:',n,'acts, no impossible table')
# two unlike strong cells: opposite in x,p,y
def cell(n,a,x,p,y): return op(n,{})+x*op(n,{a:'Z'})+p*op(n,{a:'X'})+y*op(n,{a:'Y'})
S2=[]
W0=np.zeros((4,4)); W0[0,0]=1; fr=[W0]; seen={}
while fr:
    nx=[]
    for M in fr:
        k=(np.round(M*8)+0).astype(np.complex64).tobytes()
        if k in seen: continue
        seen[k]=M
        for o in [T(0),T(1),('f',0),('f',1),C_(0,1),C_(1,0)]: u=U(2,o); nx.append(u @ M @ u.conj().T)
    fr=nx
S2=np.array(list(seen.values())); print('joint answers for two cells',len(S2))
def low(a,b): W=cell(2,0,*a) @ cell(2,1,*b)/4; return np.einsum('kij,ji->k',S2,W).real.min()
for r1 in(1,.8,.75,.7072,.7071): 
    g=max(x for x in np.linspace(0,1,2001) if low((r1,r1,0),(x,x,0))>-1e-12); print('cell',r1,'beside it at most',round(g,4),'S*T =',round(16*r1*g,3))
print('one strong cell x=p=y=1 beside a blank one, least chance',low((1,1,1),(1,0,0)),'CONTROL two r=1 cells',low((1,1,0),(1,1,0)))
rg=np.random.default_rng(1); bad=0
X=sum(op(2,{0:a,1:b}) for a in 'XZ' for b in 'XZ')/2; D2=(np.eye(4)+.75*sum(op(2,{c:a}) for c in(0,1) for a in 'XZ')+X)/4; print('dependent cells with 3/4 each: least chance',np.einsum('kij,ji->k',S2,D2).real.min())
for _ in range(4000):
    a,b=rg.random(3),rg.random(3); l=low(a,a)
    bad+=(l<-1e-9)!=(a @ a>1+4e-9)
print('two copies possible exactly when x2+p2+y2 <= 1: exceptions',bad,'of 4000')
