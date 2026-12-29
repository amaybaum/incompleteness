from ri1 import *
def machine(U,m,holds,light=True,**kw):
    w=W();n=len(U)
    for k,v in kw.items(): setattr(w,k,v)
    O=w.add((0,0),x=m); ch=[w.add((10+5*i,0),x=1) for i in range(4)]
    for i in range(3): w.bond(ch[i],ch[i+1])
    for i in range(n+3): w.add((27+2*i,0),x=1)
    car=[w.add((-2*(2+16*j),0),(1,0),x=U[j][0],slot=U[j][1]) for j in range(n)]
    if light:
        for j in range(n): w.add((0,-4*(2+16*j+holds[j])),(0,2))
    E,P=w.E(),w.P(); 
    for t in range(16*n+60): w.step()
    assert (w.E(),w.P())==(E,P) and not getattr(w,'hot',False)
    return [w.x[c] if w.s[c] is None else None for c in car],w.z[ch[0]][0],all(w.r[c]==w.l[c]==(0,0) for c in ch)
def want(U,m):
    y=[];q=m
    for x,p in U: q=p if q else x;y.append(q)
    return y
D=list(product((0,1),repeat=2));bad=cb=0;cls={};c1=c2=c3=0;N=0
for m in(0,1):
    for U in product(D,repeat=4):
        N+=1;f,c,cold=machine(U,m,(3,7,1,10));y=want(U,m)
        ones=m+sum(y[:3]) # y4 is still resting at O
        if f!=y:bad+=1
        if c!=10+2*ones or not cold:cb+=1
        cls.setdefault((m,tuple(f),c),0);cls[m,tuple(f),c]+=1
    for U in product(D,repeat=3):
        y=want(U,m)
        c1+=machine(U,m,(3,7,1),light=False)[0]!=y; c2+=machine(U,m,(3,7,1),noturn=True)[0]==[u[0] for u in U]; c3+=machine(U,m,(3,7,1),nopush=True)[1]==10
print("4 runs, 256 contents, m=0,1:",N,"wrong facts",bad,"wrong chain",cb,"| classes",len(cls),"sizes",set(cls.values()))
print("controls of 128: no light -> wrong",c1,"| no turn -> always x",c2,"| no push -> chain stays",c3)
# crowds: step/back, energy, momentum, top speed
R=random.Random(5);flt=0;mx=0;sp=tu=0
for T in range(300):
    w=W();v=lambda:(R.randint(-2,2),R.randint(-2,2));fast=lambda:R.choice([(2,0),(-2,0),(0,2),(0,-2)])
    for _ in range(8): r=fast() if R.random()<.4 else v(); w.add((R.randint(0,5),R.randint(0,5)),r,r if R.random()<.7 else v(),R.randint(0,1),R.choice([None,0,1]))
    r1,l0=v(),v(); a=w.add((0,0),v(),l0,1,R.choice([None,1])); b=w.add((5+l0[0]-r1[0],l0[1]-r1[1]),r1,v(),1,None); w.bond(a,b)
    s0=w.st();E,P=w.E(),w.P()
    for t in range(12):
        z=list(w.z);g=[q is None for q in w.s];w.step();sp+=g!=[q is None for q in w.s];mx=max([mx]+[abs(w.z[i][d]-z[i][d]) for i in range(10) for d in(0,1)])
        flt+=(w.E(),w.P())!=(E,P)
    for t in range(12):w.back()
    flt+=w.st()!=s0
print("300 crowds x 12 steps (flips left out): faults",flt,"largest step",mx,"slot exchanges",sp)
