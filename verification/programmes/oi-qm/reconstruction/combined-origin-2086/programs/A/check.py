from fractions import Fraction as F
import itertools
# 1. Paley worlds: hidden Z_D, law w->w+1, visible bit = nonzero square
def visible(D):
    B={x*x%D for x in range(1,D)}; C=set(range(D))-B; out=set()
    for n in range(1,D):
        out.add((F(sum((w+n)%D in B for w in B),len(B)),F(sum((w+n)%D in B for w in C),len(C))))
    return out
for D in (7,11,19,23,43): 
    v=visible(D); assert v=={(F(1,2)-F(1,D-1),F(1,2))}; print("Paley",D,"flat, all D-1 uses",[tuple(map(str,t)) for t in v])
print("control D=13 (1 mod 4) flat?",len(visible(13))==1)
# 2. integer matrix algebra, bits
def mul(A,B): return [[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]
def kron(A,B): return [[a*b for a in ra for b in rb] for ra in A for rb in B]
def T(A): return [list(c) for c in zip(*A)]
I=[[1,0],[0,1]]; H=[[1,1],[1,-1]]           # H*H=2
V=[[1,0],[0,0],[0,0],[0,1]]                  # copy 0->00, 1->11
MX=mul(H,mul(T(V),kron(H,H)))                # merge in the x basis, accepted
G=mul(kron(I,MX),kron(V,I))                  # copy control, merge copy with target
CN=[[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]
print("copy+merge = 2*CNOT (H unnormalised):",G==[[2*x for x in r] for r in CN])
print("control, merge without H:",mul(kron(I,T(V)),kron(V,I))==CN)
# 3. m-ball world, integer check on Pythagorean unit vectors: one-start contact state nonneg; two-effect clash for m>=4
import math
P=[(3,4,5),(4,3,5),(5,12,13),(12,5,13),(0,1,1),(1,0,1),(8,15,17)]
S=[(F(s*a,c),F(b,c)) for a,b,c in P for s in(1,-1)]   # (component, root of 1-square)
mn=min(1+x*(u+v)+u*v-rx*ru*rv for x,rx in S for u,ru in S for v,rv in S); print("min of contact state on products",mn)
mn=min(1+x*(u+v)+u*v-F(11,10)*rx*ru*rv for x,rx in S for u,ru in S for v,rv in S); print("control, link 10% too strong:",mn<0)
for m in (2,3,4,5,6,7):
    k=min(m,3)                 # rank-k partial isometry R=T=diag(1^k,0..): lowest value 1-S+2p_m under proper turns
    p=[1]*k+[0]*(m-k); print("m",m,"needs S=3:",sum(p)==3,"lowest chance*4:",1-sum(p)+2*p[-1])
