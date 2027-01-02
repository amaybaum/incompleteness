# Own toy law on a ring of N sites (stand-in for a line): site = 3 bits x + 2-bit carrier c. x <-> (v=majority, s=which bit differs, 0..3), bijective.
# Tick: swap s and c at every site, then every carrier moves one site up. Local, reversible, same at every site and tick.
import itertools as I
enc={}
for x in I.product((0,1),repeat=3):
    v=int(sum(x)>=2); s=next((i+1 for i in range(3) if x[i]!=v),0); enc[x]=(v,s)
dec={v:k for k,v in enc.items()}; assert len(dec)==8
def step(S):
    N=len(S); o=[(dec[enc[x][0],c],enc[x][1]) for x,c in S]
    return [(o[i][0],o[i-1][1]) for i in range(N)]
# reversibility on a ring of 3 sites: injective on all 32^3 states
st=list(I.product(list(I.product(I.product((0,1),repeat=3),range(4))),repeat=3))
assert len({tuple(step(list(a))) for a in st})==len(st)
N=60;p=5
def rest(v): return [(((v,)*3 if i==p else (0,0,0)),0) for i in range(N)]
bad=0;n=0
for v in(0,1):
    A=rest(v); assert step(A)==A
    for i in range(p-3,p+4):
        for k in range(5):
            S=list(A); x,c=S[i]
            if k<3: x=tuple(b^(j==k) for j,b in enumerate(x))
            else: c^=1<<(k-3)
            S[i]=(x,c)
            for t in range(40): S=step(S)
            d=[j for j in range(N) if S[j]!=A[j]]; n+=1
            bad+= not(len(d)==1 and d[0]>=p+10)
print('reversible; single bit flips',n,'not repaired or not left:',bad)
