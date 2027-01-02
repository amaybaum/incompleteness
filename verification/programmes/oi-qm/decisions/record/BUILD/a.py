import itertools,random,sys
def dpoly2(f,c,i):
    d=list(c);d[i]^=1;return f(tuple(c))^f(tuple(d))
agree=lambda c:int(len(set(c))==1)
allone=lambda c:int(all(c))
maj=lambda c:int(2*sum(c)>len(c))
def A2(f,ctr,t1,t2):   # lists [x,p] mutated, q=2
    c=tuple(z[0] for z in ctr);v=f(c)
    for i,z in enumerate(ctr): z[1]^=dpoly2(f,c,i)&t1[0]&t2[1]
    t2[0]^=v&t1[0]; t1[1]^=v&t2[1]
def cp(a,b): b[0]^=a[0];a[1]^=b[1]
def cells(bits): return [[bits[2*i],bits[2*i+1]] for i in range(len(bits)//2)]
for r in range(1,6):
    for nm,f in(("agree",agree),("majority",maj)):
        if nm=="majority" and r%2==0 or r==1 and nm=="agree": continue
        im=set();n=0
        for b in itertools.product((0,1),repeat=2*r+4):
            z=cells(b);A2(f,z[:r],z[r],z[r+1]);im.add(tuple(map(tuple,z)));n+=1
        others=[1]*(r-1) if nm=="agree" else [1]*((r-1)//2)+[0]*((r-1)//2)
        def run(oth,mode):
            bad=0;tot=0;kick=0
            for b in itertools.product((0,1),repeat=2+(r-1)+2+1): # record x,p ; helper k's ; p_s ; p_2
                rec=[b[0],b[1]];H=[[oth[i],b[2+i]] for i in range(r-1)];s=[0,b[r+1]];t=[0,b[r+2]]
                if mode=="attack": cp(rec,s);A2(f,[rec]+H,s,t);cp(rec,s)
                else: cp(rec,t)
                tot+=1;kick+=rec!=[b[0],b[1]];bad+=t[0]!=b[0]
            return tot,bad,kick
        print(f"r={r} {nm}: reversible {len(im)==n}; attack (states, wrong answer, record changed)",run(others,"attack"),"; CONTROL plain copy",run(others,"copy"),"; CONTROL non-pivotal" ,run([1,0]+[1]*(r-3),"attack") if nm=="agree" and r>=3 else (run([1]*(r-1),"attack") if nm=="majority" and r>1 else "-"))
# E7
ok=0;cnt=0
for T in range(1,255):
    f=lambda c:T>>(c[0]*4+c[1]*2+c[2])&1
    S=list(itertools.product((0,1),repeat=3))
    a=next(s for s in S if f(s)!=f(S[0]));cur=list(S[0]);piv=None
    for i in range(3):
        n=cur[:];n[i]=a[i]
        if f(tuple(n))!=f(tuple(cur)): piv=(i,n[:]);break
        cur=n
    i,o=piv;good=True;cnt+=1
    for b in itertools.product((0,1),repeat=6):
        rec=[b[0],b[1]];C=[[o[j],b[2+j]] for j in range(3)];C[i]=rec;s=[0,b[2+i]];t=[0,b[5]]
        f1=f(tuple(1 if j==i else o[j] for j in range(3)));fix=len(sys.argv)<2 and not f1
        cp(rec,s)
        if fix: rec[0]^=1
        A2(f,C,s,t)
        if fix: rec[0]^=1
        cp(rec,s)
        want=b[0]
        if rec!=[b[0],b[1]] or t[0]!=want:
            good=False
    ok+=good
print("E7 functions of 3 controls:",cnt,"attack exact:",ok)
# E5
for r,w in((3,0),(3,1),(3,2),(3,3)):
    for miss in range(0,min(w,1)+1):
        tab={}
        for b in itertools.product((0,1),repeat=2+2+1+1+w):
            rec=[b[0],b[1]];H=[[1,b[2]],[1,b[3]]];s=[0,b[4]];t=[0,b[5]];W=[[0,b[6+j]] for j in range(w)]
            cp(rec,s);A2(agree,[rec]+H,s,t)
            for u in W:
                for c in [rec]+H: cp(c,u)
            for u in W[miss:]:            # caught witnesses are undone
                for c in [rec]+H: cp(c,u)
            cp(rec,s)
            see=(rec[0],rec[1],t[0],s[0],tuple(u[0] for u in W[miss:]),tuple(h[0] for h in H))
            tab.setdefault(see,[0,0])[b[1]]+=1
        g=sum(max(v) for v in tab.values())/sum(sum(v) for v in tab.values())
        print(f"E5 witnesses {w}, kept away {miss}: chance to name p after x is known: {g}")
# E6
for r in(3,5,7):
    bad=0;n=0
    for v in(0,1):
        for t in range(0,r//2+1):
            for a in itertools.product((0,1),repeat=t):
                c=list(a)+[v]*(r-t);n+=1
                bad+=maj(tuple(c))!=v or any(dpoly2(maj,c,i) for i in range(t))
    print("E6 majority r",r,"cases",n,"steered or attacker's cell kicked",bad)
# E4 q=3
q=3
def dl(v,c): return (1-(c-v)**2)%3
def dd(v,c): return (-2*(c-v))%3
def ag(c):
    s=0
    for v in range(3):
        p=1
        for x in c:p*=dl(v,x)
        s+=p
    return s%3
def dag(c,i):
    s=0
    for v in range(3):
        p=dd(v,c[i])
        for j,x in enumerate(c):
            if j!=i:p*=dl(v,x)
        s+=p
    return s%3
def A3(C,t1,t2,sg):
    c=[z[0] for z in C];v=ag(c)*sg
    for i,z in enumerate(C): z[1]=(z[1]-sg*dag(c,i)*t1[0]*t2[1])%3
    t2[0]=(t2[0]+v*t1[0])%3;t1[1]=(t1[1]-v*t2[1])%3
def lin(a,b,m): b[0]=(b[0]+m*a[0])%3;a[1]=(a[1]-m*b[1])%3
def prod(rec,H,t1,t2,sg): # x2 += sg*b*x1, others all 0 : g(c)=1-c^2 ; g(b+1)-g(b) = -2b-1 = b-1
    rec[0]=(rec[0]+1)%3;A3([rec]+H,t1,t2,sg);rec[0]=(rec[0]-1)%3;A3([rec]+H,t1,t2,-sg);lin(t1,t2,sg)
for r in(2,3):
    bad=ch=n=0
    for b in itertools.product(range(3),repeat=2+(r-1)+3):
        rec=[b[0],b[1]];H=[[0,b[2+i]] for i in range(r-1)];s1=[0,b[-1]];s2=[0,b[-2]];t=[0,b[-3]]
        lin(rec,s1,1);prod(rec,H,s1,s2,1);prod(rec,H,s2,t,1);prod(rec,H,s1,s2,-1);lin(rec,s1,-1)
        n+=1;bad+=t[0]!=b[0];ch+=rec!=[b[0],b[1]] or s1[0] or s2[0]
    print("E4 q=3 r",r,"states",n,"wrong",bad,"record or scratch changed",ch)
