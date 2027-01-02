# Changes of FITTING answers, hidden for everybody, in a one-to-one linear law with blank and even devices.  Two bodies, 15 questions.
# question = integer a: low n bits x-part, high n bits z-part.  The sign list `sg` is SUPPLIED (it is the quantum one; it names the odd sign).
pop=lambda a:bin(a).count('1')
def fit(a,b,n): M=2**n-1; return (pop((a&M)&(b>>n))+pop((b&M)&(a>>n)))%2==0
def sg(a,b,n):   # product of the answers to a, b and a+b, as a bit (1 = minus), for fitting a, b
    M=2**n-1; xa,za,xb,zb=a&M,a>>n,b&M,b>>n; e=(pop(xa&za)+pop(xb&zb)+2*pop(za&xb)-pop((xa^xb)&(za^zb)))%4; assert e in(0,2); return e//2
n=2; Q=range(1,4**n); one=1          # label of question a = bit a; constant = bit 0; a fact is an integer, meaning "sum = 0"
def red(rows):
    piv={}
    for r in rows:
        for p in sorted(piv,reverse=True):
            if r>>p&1: r^=piv[p]
        if r>1:
            p=r.bit_length()-1
            for k in piv:
                if piv[k]>>p&1: piv[k]^=r
            piv[p]=r
        else: assert r==0
    return tuple(sorted(piv.values()))
def value(K,f):  # 0/1 if the sum f is known, None if open
    for r in sorted(K,reverse=True):
        if f>>(r.bit_length()-1)&1: f^=r
    return f if f<2 else None
single=lambda a:(a&1==0 and a>>2&1==0) or (a>>1&1==0 and a>>3&1==0)
def lines(m): return [(j,j^m) if (single(j),-j)>(single(j^m),-(j^m)) else (j^m,j) for j in Q if j!=m and fit(j,m,n) and j<j^m]   # (kept, aligned)
LN={m:lines(m) for m in Q}
def drop(rows,bits):   # consequences that don't mention the overwritten labels
    rows=list(rows)
    for b in bits:
        h=[r for r in rows if r>>b&1]; rows=[r for r in rows if not r>>b&1]
        rows+= [r^h[0] for r in h[1:]]
    return rows
def act(K,m):          # the contact: unfitting labels get fresh even digits, in each line through m the second label is aligned
    over=[j for j in Q if not fit(j,m,n)]+[k for _,k in LN[m]]
    return red(drop(K,over)+[(1<<k)|(1<<j)|(1<<m)|sg(j,m,n) for j,k in LN[m]])
def read(K,m):         # list of (answer, sorted facts)
    v=value(K,1<<m)
    return [(a,act(red(K+((1<<m)|a,)),m)) for a in ((0,1) if v is None else (v,))]
def qread(G,m):        # the quantum rules, G = {question: answer} known
    keep={a:s for a,s in G.items() if fit(a,m,n)}; r=[]
    for a in ((0,1) if m not in G else (G[m],)):
        H=dict(keep); H[m]=a
        for j,s in keep.items():
            if j!=m: H[j^m]=s^a^sg(j,m,n)
        r.append((a,tuple(sorted(H.items()))))
    return r
print("signs: XX*YY*ZZ =",(-1)**sg(3,12,2)," X1*X2*XX =",(-1)**sg(1,2,2))
runs=opn=0
for m1 in Q:
    for j,k in LN[m1]:
        for m2,m3 in ((j,k),(k,j)):
            for a,K in read((),m1):
                for b,L in read(K,m2):
                    r=read(L,m3); assert len(r)==1 and r[0][0]==a^b^sg(m1,m2,n); runs+=1
                    for m,x in ((m1,a),(m2,b),(m3,r[0][0])): assert read(r[0][1],m)[0][0]==x and len(read(r[0][1],m))==1
        opn+=value((),(1<<j)|(1<<k)|(1<<m1)|sg(j,m1,n)) is None
print(f"1  free labels, one fixed contact per question: all {runs} orders and answers of fitting runs of three have the right product and repeat;")
print(f"   the contact then changes a fitting answer not yet asked in half of the runs, in all {opn} lines, unseen in these runs")
from collections import deque
par={((),()):()}; dq=deque(par); hit=None
while dq and not hit:
    K,G=dq.popleft()
    for m in Q:
        A=read(K,m); B=qread(dict(G),m)
        if [x for x,_ in A]!=[x for x,_ in B]: hit=par[K,G]+(m,); break
        for (_,x),(_,y) in zip(A,B):
            if (x,y) not in par: par[x,y]=par[K,G]+(m,); dq.append((x,y))
nm=lambda a:''.join('IXZY'[(a>>i&1)|(a>>i+n&1)<<1] for i in range(n))
print("2  but it isn't gentle in longer plans: shortest plan that departs from the quantum chances:",[nm(a) for a in hit]); assert len(hit)==4
