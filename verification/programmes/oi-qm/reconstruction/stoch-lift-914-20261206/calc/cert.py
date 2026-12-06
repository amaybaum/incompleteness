# Search for an exact certificate  A e1 = sum_k r_k A^{-k} e1,  r_k in F2[ (m Z)^d ],  by F2 Gaussian elimination.
# A found certificate is checked exactly afterwards. Usage: cert.py d m K B
import sys, itertools
d,m,K,B=map(int,sys.argv[1:5])
def add(x,y): return frozenset(x ^ y)
def mul(x,y):
    out=set()
    for e in x:
        for f in y:
            out ^= {tuple(i+j for i,j in zip(e,f))}
    return frozenset(out)
O=tuple([0]*d); ONE=frozenset([O]); ZERO=frozenset()
p=frozenset([tuple(s*(k==i) for i in range(d)) for k in range(d) for s in (1,-1)])
def A(w): a,b=w; return (add(mul(p,a),b), a)
def Ai(w): a,b=w; return (b, add(mul(p,b),a))
v=[(ONE,ZERO)]
for k in range(K): v.append(Ai(v[-1]))
target=A(v[0])
shifts=[tuple(m*c for c in t) for t in itertools.product(range(-B,B+1),repeat=d)]
cols=[(k,s) for k in range(K+1) for s in shifts]
def shifted(w,s): return tuple(frozenset(tuple(i+j for i,j in zip(e,s)) for e in comp) for comp in w)
rowidx={}
def vecbits(w):
    bits=0
    for slot,comp in enumerate(w):
        for e in comp:
            key=(slot,e)
            if key not in rowidx: rowidx[key]=len(rowidx)
            bits |= 1<<rowidx[key]
    return bits
colv=[vecbits(shifted(v[k],s)) for (k,s) in cols]
t=vecbits(target)
# Gaussian elimination over F2: express t as XOR of columns
basis={}  # pivot -> (vec, combination bitmask)
for ci,cv in enumerate(colv):
    comb=1<<ci
    while cv:
        pv=cv.bit_length()-1
        if pv in basis:
            bv,bc=basis[pv]; cv^=bv; comb^=bc
        else:
            basis[pv]=(cv,comb); break
comb=0; tv=t
while tv:
    pv=tv.bit_length()-1
    if pv not in basis: print("d=%d m=%d K=%d B=%d: no certificate in this box"%(d,m,K,B)); sys.exit()
    bv,bc=basis[pv]; tv^=bv; comb^=bc
# rebuild and verify exactly
acc=(ZERO,ZERO); used=[]
for ci,(k,s) in enumerate(cols):
    if comb>>ci &1:
        w=shifted(v[k],s); acc=(add(acc[0],w[0]),add(acc[1],w[1])); used.append((k,s))
assert acc==target
print("d=%d m=%d: certificate found and verified; terms=%d, max k=%d"%(d,m,len(used),max(k for k,_ in used)))
