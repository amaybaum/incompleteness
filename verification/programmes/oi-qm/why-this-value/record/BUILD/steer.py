from lots import *
class WS(W):
    def do(s,c):
        if len(c)==3:
            g=s.f.copy()
            for z in itertools.product((0,1),repeat=n):
                y=list(z); y[c[2]]^=y[c[0]]&y[c[1]]; g[tuple(y)]=s.f[z]
            s.f=g; y=list(s.z); y[c[2]]^=y[c[0]]&y[c[1]]; s.z=tuple(y)
        else: super().do(c)
rnd=random.Random(5)
def gates(o): 
    r=[o,o+1,o+2]; return [(i,) for i in r],[(i,j) for i in r for j in r if i!=j],[tuple(x for x in r if x!=j)+(j,) for j in r]
A,B=gates(0),gates(3); T=5; M5=58*2**T; bad=[0]*5
for t in range(4):
    pl=[]; tn=0
    while len(pl)<14:
        s=rnd.choice((A,B)); k=rnd.choice((0,0,1,2)); 
        if k==0:
            if tn==T: continue
            tn+=1
        pl.append(rnd.choice(s[k]))
    ks=[];cnt=0
    for z,v in starts(P5,M5):
        w=WS(P5,z,v,M5); k0=w.key(); cnt+=1
        if t and cnt%8: continue
        for c in pl:
            o=w.z; w.do(c); bad[0]+=any(o[i]!=w.z[i] for i in (range(3,6) if max(c)<3 else range(3)))
        ks.append(w.key())
        if t==0: 
            C=None
        for c in pl[::-1]: w.do(c)
        k=w.key(); bad[1]+= k!=k0 and k!=(k0[0],k0[1],tuple(-x for x in k0[2]))
    if t==0:
        from collections import Counter
        C=Counter(k[0] for k in ks); f=ks[0][2]; N=sum(int(x)**2 for x in f)
        bad[2]=len(set(ks))!=M5; bad[3]=sum(C[z]*N!=M5*int(f[i])**2 for i,z in enumerate(itertools.product((0,1),repeat=n)))
print('steered: far cells, undo, one-to-one, counts',bad[:4],'lots',M5)
# E9
u=ask(0,1); back=u[::-1]
for name,mid in (('B idle',[]),('B asks p',ask(3,1))):
    ws=run(P5,M,u+mid+back); ref=run(P5,M,mid)
    ch=sum(a.z[:3]!=b.z[:3] for (a,_),(b,_) in zip(ws,ref)); 
    ca,cb=[{} ,{}]
    for (a,_),(b,_) in zip(ws,ref): ca[a.z]=ca.get(a.z,0)+1; cb[b.z]=cb.get(b.z,0)+1
    print('A asks and undoes,',name,': lots with other A values than without the act',ch,'of',M,'; counts of all shown values equal',ca==cb)
# E10
for b in (0,1):
    r=[[w.z[4] for w,_ in run(P5,M,ask(0,a)+ask(3,b))] for a in (0,1)]
    print('b',b,'share of lots where B result depends on a:',F(sum(x!=y for x,y in zip(*r)),M))
print('(S-2)/2 =',F(12,29))
