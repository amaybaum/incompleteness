"""Condition on source first. Enumerate all nine free middle Y entries, no sign moments."""
from itertools import product, combinations
from fractions import Fraction as Q
from collections import Counter
from math import ceil

O,I,J,R = (0,0,0),(1,0,0),(0,1,0),(1,1,0)
def neighbours(s):
    return {tuple(x+(d if i==k else 0) for i,x in enumerate(s))
            for k in range(3) for d in (-1,1)}

assert neighbours(O)&neighbours(R)=={I,J}
assert neighbours(I)&neighbours(J)=={O,R}
# Conditional on A=a, X are free and Y_O is fixed by the six X and A.
# For v adjacent to R but not to O, X_v remains unconditioned.
# X_v -> Z_v is a permutation for fixed Y, jointly on all four v.
w = (neighbours(I)|neighbours(J))-{O}
assert len(w)==9
assert not ((neighbours(R)-{I,J}) & neighbours(O))

def calculate(q,law):
    alphabet=range(q)
    op=(lambda n:n) if law=='L' else (lambda n:(n+1)//3)
    words=lambda k:product(alphabet,repeat=k)
    # Exhaust the q^4 free shifted neighbours of R for fixed Z_I,Z_J,Y_R.
    final={}
    for h in words(3):
        cnt=Counter((op(h[0]+h[1]+sum(z))-h[2])%q for z in words(4))
        final[h]=[cnt[b] for b in alphabet]
    # Response given Y_O, X_I, X_J. No factorisation of the two arms.
    kernel={key:[0]*q for key in words(3)}
    for values in words(9):
        y=dict(zip(sorted(w),values))
        i0=sum(y[v] for v in neighbours(I)-{O})
        j0=sum(y[v] for v in neighbours(J)-{O})
        for yo in alphabet:
            fi,fj=op(yo+i0),op(yo+j0)
            for x1,x2 in words(2):
                v=final[(fi-x1)%q,(fj-x2)%q,y[R]]
                row=kernel[yo,x1,x2]
                for b in alphabet: row[b]+=v[b]
    for row in kernel.values(): assert sum(row)==q**13
    table=[]
    for a in alphabet:
        row=[0]*q
        for x in words(6):
            h=(op(sum(x))-a)%q,x[0],x[1]
            for b,n in enumerate(kernel[h]): row[b]+=n
        assert sum(row)==q**19
        table.append(row)
    assert all(sum(col)==q**19 for col in zip(*table))
    if law=='L':assert all(len(set(row))==1 for row in table)
    if law=='N1' and q==2: assert table==[[260200,264088],[264088,260200]]
    if law=='N1' and q==3:
        assert table==[[81*n for n in row] for row in
                       [[4785425,4735145,4828337],[4735145,4878617,4735145],
                        [4828337,4735145,4785425]]]
    print(q,law,'counts for all A',table)
    print('conditional',[[str(Q(n,q**19)) for n in row] for row in table])
    return [[Q(n,q**19) for n in row] for row in table]

def check(q,law,T):
    # Distribution of the modular *difference* of the two receiver coordinates
    # given a uniform target with second coordinate first + k.
    def differences(k):
        cnt=[0]*q
        for a,i,j in product(range(q),repeat=3):
            cnt[(j-i)%q]+=T[a][i]*T[(a+k)%q][j]/q
        assert sum(cnt)==1
        return cnt
    def answer(dh,dr): return sum(a*dr[-i] for i,a in enumerate(dh))
    u,v=map(differences,[0,1])
    neutral=[Q(1,q)]*q
    assert answer(u,neutral)==answer(v,neutral)==Q(1,q)
    # Is the supplied coordinate-sum equality sensitive?
    print('local',u[0],v[0],'with independent same-coordinate reference',answer(u,u),answer(v,u))
    assert (answer(u,u)!=answer(v,u))==(law=='N1')
    if q==2 and law=='N1':
        assert T[0][1]==Q(33011,65536)
        gaps=abs(T[0][0]-T[1][0]),abs(u[0]-v[0]),abs(answer(u,u)-answer(v,u))
        assert gaps[1]==gaps[0]**2 and gaps[2]==gaps[1]**2
        nn=[ceil(20/d**2) for d in gaps]
        assert nn==[363679,6613093166,2186650060838282365]
        print('binary gaps',list(map(str,gaps)),'Chebyshev n',nn)
    sensitive=0
    for env in product(range(q),repeat=5):
        f=(lambda n:n) if law=='L' else (lambda n:(n+1)//3)
        sensitive+=((f(sum(env))-f(sum(env)+1))%q!=0)
    p=Q(sensitive,q**5)
    assert p==(Q(5,16) if q==2 else Q(1,3)) if law=='N1' else p==1
    print('neighbour sensitivity',p)

def ball(n):return 1+sum(4*k*k+2 for k in range(1,n+1))
assert (ball(4),ball(3))==(129,63)
for s in (4,8,16):
    K=range(1-s//2,1+s//2)
    boxes=[set(product(range(1,s+1),K,K)),set(product(K,repeat=3))-{O}|{(1+s//2,0,0)}]
    for box in boxes:
        assert R in box and O not in box and len(box)==s**3
        assert max(z for x,y,z in box)+s < 64+min(z for x,y,z in box)-s
    print('side, count, bound',s,s**3,2*(3*s+1)**3)
for r,t in [(13,5),(26,10),(52,20)]:print('history radius, count, bound',r,ball(r),2*ball(r+t))
for q in (2,3):
    for law in ('N1','L'):check(q,law,calculate(q,law))
