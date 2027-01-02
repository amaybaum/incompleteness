import itertools, random, math
# E7: one whole step of a small RAIL world (q=2, two cells, one kind), all local states at once
q=2
R=[None]+[(h,f) for h in(0,1) for f in(0,1,2)]
Tk=[None]+[(w,d,t) for w in(0,1,2) for d in(0,1) for t in(0,1)]
def step(s,exitlane):
    c1,c2,s1,s2,door,tok,beh=s
    cells=[list(c1),list(c2)]
    out=s2; n2=s1; n1=door if door and door[1]==0 else None; byp=door if door and door[1]!=0 else None
    def arr(r,c): return None if r is None else ((r[0]+c[1])%2,r[1]+1) if c[2]==0 else r
    n1=arr(n1,cells[0]); n2=arr(n2,cells[1])
    if tok:
        w,d,t=tok
        if t==0:
            x,p,m=cells[0]
            a,b={0:(x,p),1:(p,x),2:((x+p)%2,p)}[w]
            cells[0]=[a,d,m+1]; d=b
        tok=(w,d,t+1)
    ex=[out] if exitlane==0 else sorted([out,beh],key=str)
    return (tuple(cells[0]),tuple(cells[1]),n1,n2,byp,tok,tuple(ex))
cs=list(itertools.product((0,1),(0,1),(0,1)))
n=0;im=set()
for s in itertools.product(cs,cs,R,R,R,Tk): im.add(step(s+(None,),0)); n+=1
print('whole step, exit lane begins at the last cell:',n,'states',len(im),'images')
n=0;im=set()
for s in itertools.product(cs[:4],cs[:4],[None],R,[None],[None],R): im.add(step(s,1)); n+=1
print('exit lane that already carries other messengers past cell 5 (same place, no rule for it):',n,'states',len(im),'images')
# E6 KICK, q=3, five cells: each token digit known (and known to be known) with chance e. plan: ordinary repair readings until a known one comes
q=3
word=[(1,0),(0,1),(0,-1),(-1,0),(0,0)];g=[[word[(j-k)%5] for j in range(5)] for k in range(4)]
rnd=random.Random(3)
def gate(a,c,al,be): a[0]=(a[0]+al*c[0]+be*c[1])%3; c[0],c[1]=(c[0]+be*a[1])%3,(c[1]-al*a[1])%3
def attack(e,maxt):
    while 1:
        z=[[rnd.randrange(3),rnd.randrange(3)] for _ in range(5)]
        if not any(sum(g[k][j][0]*z[j][1]-g[k][j][1]*z[j][0] for j in range(5))%3 for k in range(4)):break
    X=sum(c[0] for c in z)%3;P=sum(c[1] for c in z)%3
    a=[0,rnd.randrange(3)];known=None;n=0
    while n<maxt:
        k=n%4
        for j in range(5): gate(a,z[j],-g[k][j][1],g[k][j][0])
        assert a[0]==0; d=rnd.randrange(3); a[1]=d; n+=1     # shown fact is 0 (no damage), partner gone, new digit d
        if rnd.random()<e: known=d;break
    if known is None: return False,n
    for j in range(5): gate(a,z[j],1,0)
    gx=a[0]                                                  # X, shown; the cells' p were kicked by the known digit
    gp=sum((c[1]+known) for c in z)%3                        # five direct readings of p, corrected
    return (gx,gp)==(X,P),n
for e in(0.1,0.02,0.005):
    r=[attack(e,2000) for _ in range(1500)]
    print('KICK, token digit known with chance',e,': both digits right',sum(a for a,_ in r),'of',len(r),', mean tokens until then',round(sum(n for _,n in r)/len(r),1),', cycles',round(sum(n for _,n in r)/len(r)/4,1),'; within 25 cycles:',round(1-(1-e)**100,3))
