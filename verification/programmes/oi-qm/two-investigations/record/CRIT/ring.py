"""own enumeration: ring of 6, additive law q=2, record site 0 fresh, every digit-by-digit start (each outside cell: none/now/before known), times 0..6,
every split of the six sites. Which of x, p, x+p does a side give? Linear functionals as bitmasks: bit 2i now(i), 2i+1 before(i)."""
import itertools
n=6
now=[1<<(2*i) for i in range(n)]; old=[2<<(2*i) for i in range(n)]; H=[(now,old)]
for _ in range(6): a,b=H[-1]; H.append(([a[i-1]^a[(i+1)%n]^b[i] for i in range(n)],a))
def basis(v):
    B={}
    for f in v:
        while f:
            h=f.bit_length()
            if h in B: f^=B[h]
            else: B[h]=f; break
    return B
def inn(f,B):
    while f:
        h=f.bit_length()
        if h not in B: return False
        f^=B[h]
    return True
xp_sep=par_both=0; X2=P2=both1=0; cnt=0
for k in itertools.product((0,1,2),repeat=n-1):
    free=~sum((1<<(2*i+2) if d==1 else 2<<(2*i+2)) if d else 0 for i,d in enumerate(k))   # known digits dropped (constants)
    for t in range(7):
        N,O=H[t]; G=[]
        for m in range(1<<n):
            B=basis([f&free for i in range(n) if m>>i&1 for f in (N[i],O[i])]); G.append((inn(1,B),inn(2,B),inn(3,B)))
        for m in range(1<<n):
            g,h=G[m],G[(1<<n)-1-m]; cnt+=1
            xp_sep+=g[0] and h[1]; par_both+=g[2] and h[2]; X2+=g[0] and h[0]; P2+=g[1] and h[1]; both1+= (not m&1) and g[0] and g[1]
print('splits',cnt,'| x on one side and p on the other:',xp_sep,'| x+p on both sides:',par_both,'| x on both:',X2,'| p on both:',P2,'| both answers in a side without the record site:',both1)
