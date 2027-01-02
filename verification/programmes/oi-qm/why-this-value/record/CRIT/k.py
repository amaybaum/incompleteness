import itertools as I, random
from fractions import Fraction as F
sg=lambda v:1-2*(v%2)
print("P1")
S=0
for a,b in I.product((0,1),repeat=2):
    c=0
    for m,pB,pN in I.product((0,1),repeat=3):
        xB=m; xN=xB; pB=(pB-pN)%2; xB^=a&b; c+=sg(m^xB)
    S+=(-1 if a&b else 1)*F(c,8)
P=[F(sum((m^(a&1))^m for m in (0,1)),2) for a in (0,1)]
print(" S after copying",S,"signal at b=1",abs(P[1]-P[0]))
def world(d,kick,n,act):
    # x bit, t bit (arrived), pA+pB=0 ; question b value x^(b&t)
    mis=tot=0
    for x,pA in I.product((0,1),range(d)):
        for s in I.product(kick,repeat=n):
            pB=-pA%d; t=0; notes=[]
            for k in s: notes.append(x^t); pB=(pB-k)%d
            if act is not None: t^=act*((pA+pB)%d==0)
            mis+=(x^t)!=notes[0]; tot+=1
    return F(mis,tot)
def Sval(d):
    r=0
    for a,b in I.product((0,1),repeat=2):
        c=sum(sg(x^x^(b&a)) for x in (0,1) for p in range(d)); r+=(-1 if a&b else 1)*F(c,2*d)
    return r
print("P2",[(d,str(Sval(d)),str(world(d,range(d),1,1)-world(d,range(d),1,None))) for d in range(2,8)])
print("P2 two copies",[(d,str(world(d,range(d),2,1))) for d in range(2,6)])
print("P3",[(d,[str(world(d,[1],n,1)) for n in range(1,d+1)]) for d in range(2,6)])
# P4: each side: list of measured (q,val); open ask (q,val,noted)
def run(seq,bits,bad):
    st=[[],[]]; op=[None,None]; notes=[[],[]]; i=0
    def first(e): 
        l=st[e]+([op[e][:2]] if op[e] else [])
        return l[0] if l else None
    for e,o in seq:
        if o in(0,1):
            if op[e]: continue
            l=st[e]
            if l: 
                if l[-1][0]==o: v=l[-1][1]
                else: v=bits[i]; i+=1
            else:
                f=first(1-e)
                if f: v=f[1]^(o&f[0])
                else: v=bits[i]; i+=1
            op[e]=(o,v,False)
        elif o=='n' and op[e]: 
            notes[e].append(op[e][1]); op[e]=op[e][:2]+(True,)
        elif o=='u' and op[e]:
            if op[e][2] and not bad: st[e].append(op[e][:2])
            op[e]=None
    return tuple(notes[0]),tuple(notes[1])
def law(seq,bad,which=None):
    L=len(seq); d={}
    for bits in I.product((0,1),repeat=L):
        r=run(seq,bits,bad); r=r if which is None else r[which]
        d[r]=d.get(r,0)+1
    return d
def inter(A,B):
    n=len(A)+len(B)
    for pos in I.combinations(range(n),len(A)):
        a=iter(A);b=iter(B); yield [(0,next(a)) if j in pos else (1,next(b)) for j in range(n)]
def norm(d): 
    s=sum(d.values()); return {k:F(v,s) for k,v in d.items()}
ops=(0,1,'n','u')
for bad in(False,True):
    cnt=sig=0; mx=0
    for lb in(2,4,5):
        for B in I.product(ops,repeat=lb):
            if B[0] not in(0,1): continue
            ref=norm(law([(1,o) for o in B],bad,1))
            for A in ([(0,'n')],[(1,'n')],[(1,'n','u'),] if lb<5 else [(1,'n')]):
                for q in inter(A[0],B):
                    r=norm(law(q,bad,1)); cnt+=1
                    dv=sum(abs(r.get(k,0)-ref.get(k,0)) for k in set(r)|set(ref))/2
                    sig+=dv>0; mx=max(mx,dv)
    print("P4 undoing forgets the note" if bad else "P4",cnt,"cases, signals in",sig,"largest",mx)
Ss=set()
for od in(0,1):
    S=0
    for a,b in I.product((0,1),repeat=2):
        A=[(0,a),(0,'n')];B=[(1,b),(1,'n')]
        d=norm(law(A+B if od else B+A,False)); S+=(-1 if a&b else 1)*sum(p*sg(k[0][0]^k[1][0]) for k,p in d.items())
    Ss.add(S)
# undo then other question
S=0
for a,b in I.product((0,1),repeat=2):
    d=norm(law([(1,1-b),(0,a),(0,'n'),(1,'u'),(1,b),(1,'n')],False)); S+=(-1 if a&b else 1)*sum(p*sg(k[0][0]^k[1][0]) for k,p in d.items())
print("P4 S both orders",*Ss,"; B asks other question, A asks, B undoes and asks anew:",S)
# P5
random.seed(1); ex=ex8=big=0; N=20000; mr=9
for _ in range(N):
    n=random.choice((4,6,8))
    q=[[random.randrange(2) for _ in range(n)] for _ in(0,1)]
    al=[[random.randrange(2) for _ in range(n)] for _ in(0,1)]
    g=[]
    for a in(0,1):
        p=list(range(n)); random.shuffle(p)
        best=p
        for _t in range(15): # push towards large S
            p2=best[:]; i,j=random.sample(range(n),2); p2[i],p2[j]=p2[j],p2[i]
            sc=lambda P:sum(sg(al[a][z]^q[b][P[z]])*(-1 if a&b else 1) for z in range(n) for b in(0,1))
            if sc(p2)>=sc(best): best=p2
        g.append(best)
    S=F(sum(sg(al[a][z]^q[b][g[a][z]])*(-1 if a&b else 1) for z in range(n) for a in(0,1) for b in(0,1)),n)
    if S<=2: continue
    big+=1
    # T: identity w.p. 1/2, else random permutation keeping q_b
    m=0
    for b in(0,1):
        T=list(range(n))
        for v in(0,1):
            c=[z for z in range(n) if q[b][z]==v]; c2=c[:]; random.shuffle(c2)
            for x,y in zip(c,c2): T[x]=y
        for a in(0,1):
            mm=F(sum((q[b][g[a][z]]!=q[b][z])+(q[b][g[a][T[z]]]!=q[b][z]) for z in range(n)),2*n); m=max(m,mm)
    ex+= m<F(1,2)*(S-2)/8; ex8+= m<F(1,2)*(S-2); mr=min(mr,m/(F(1,2)*(S-2)/8))
print("P5 worlds with S>2:",big,"exceptions",ex,"control factor 1:",ex8,"smallest ratio",mr)
