import itertools,random
rng=random.Random(1);B=(0,1)
def order_inv(g):
    h={s:s for s in g};k=0
    while True:
        n={s:g[h[s]] for s in h};k+=1
        if all(n[s]==s for s in n): return h,k
        h=n
bad=ctl=0;mx=0
for _ in range(500):
    S=list(itertools.product(B,repeat=3));T=S[:];rng.shuffle(T);g=dict(zip(S,T));inv,k=order_inv(g);mx=max(mx,k);cb=0
    for s in S:
        for c in B:
            t=g[s];bad+=(inv[t],c^t[2])!=(s,c^g[s][2]);u=(t[0],1^t[1],t[2]);cb+=inv[u]!=s
    ctl+=cb>0
print("E1 faults",bad,"longest order",mx,"control: not restored in",ctl,"of 500 laws")
Q=lambda x,p,b,c,r=0:(b+c+p+r)%2
st=list(itertools.product(B,repeat=5))
def keeps(f): return all(Q(*f(*s))==Q(*s) for s in st) and len({f(*s) for s in st})==32
wr=lambda x,p,b,c,r:(x,p^x,b^x,c,r);cp=lambda x,p,b,c,r:(x,p,b,c^b,r);ge=lambda x,p,b,c,r:(x,p,b,c^x,r);cpr=lambda x,p,b,c,r:(x,p,b,c^b,r^b);ger=lambda x,p,b,c,r:(x,p,b,c^x,r^x)
print("E2 charge kept: write with kick",keeps(wr),"bare copy",keeps(cp),"gentle",keeps(ge),"| with store: copy",keeps(cpr),"gentle",keeps(ger),"same as write,copy,write back",all(wr(*cpr(*wr(*s)))==ger(*s) for s in st))
# symmetry: flip x and p,c together (any involution A); reference cell a: h~ = A^a h A^a
A=lambda s:(s[0]^1,s[1]^1,s[2]^1);h=lambda s:(s[0],s[1],s[2]^(s[0]&s[1]))
S=list(itertools.product(B,repeat=3));com=all(h(A(s))==A(h(s)) for s in S)
def ext(s,a): 
    t=A(s) if a else s;t=h(t);return (A(t) if a else t),a
print("   symmetry: contact itself commutes",com,"| with reference cell",all(ext(A(s),a^1)==(A(ext(s,a)[0]),a^1) for s in S for a in B),"and equals it at a=0",all(ext(s,0)[0]==h(s) for s in S))
for q in (2,4,5):
    ok={0:0,1:0};n=0
    for x,p,pb,pc in itertools.product(range(q),repeat=4):
        n+=1
        # pair b: (xb=0,pb); write x->b with kick, copy b->c with kick, undo write; insiders know pc and correct (known=1) or not
        X,P,xb,Pb,xc=x,p,0,pb,0
        xb=(xb+X)%q;P=(P-Pb)%q; xc=(xc+xb)%q;Pb=(Pb-pc)%q; 
        for known in(0,1):
            Pb2=(Pb+pc)%q if known else Pb
            xb2=(xb-X)%q;P2=(P+Pb2)%q
            ok[known]+=(xc,X,P2,xb2,Pb2)==(x,x,p,0,pb)
    print("E3 q",q,"record back and x read: reaction known",ok[1],"of",n,"unknown",ok[0])
    good=0
    for x,p in itertools.product(range(q),repeat=2):
        x1,p1,x2,p2=x,p,0,0          # joined pair 2 = two bare known zeros
        x2=(x2+x1)%q;p1=(p1-p2)%q;f1=x2 # split pair 2
        x1,p1=p1,-x1%q;f2=x1            # turn, split the record
        good+=(f1,f2)==(x,p)
    print("E4 q",q,"both digits from two known zeros:",good,"of",q*q)
