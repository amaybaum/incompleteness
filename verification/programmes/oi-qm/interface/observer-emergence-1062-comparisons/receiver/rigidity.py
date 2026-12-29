"""Necessary local transitions for exact reflection-free reception. Python >= 3.9."""
import sys
from itertools import product
if not __debug__:sys.exit('Run without -O.')
M=range(512)
A=(273,84)
B=(68,257)
C=495
D=186
E=341
def table():
    # Explicit sites. Select face 3*y+z. XOR the corners of selected faces.
    faces=[({(y,z),(y+1,z+1)},{(y,z+1),(y+1,z)}) for y,z in product(range(3),repeat=2)]
    def emit(m):
        s=set()
        for i,(p,q) in enumerate(faces):
            if m>>i&1: s^=p|q
        return s
    cell=[emit(m) for m in M]
    assert len(set(map(frozenset,cell)))==512
    def interface(u,v):
        return sum(1<<i for i,(p,q) in enumerate(faces)
                   if (p<=u and q<=v) or (q<=u and p<=v))
    return [[interface(u,v) for v in cell] for u in cell]
def verify(F):
    possible=[set(row) for row in F]
    def match(u,f):return {m for m in M if F[u][m]==f}
    # A frame starts when the last pristine slice is D.
    for j in (0,1):
        assert [F[D][A[j]],F[C][D],F[B[j]][C],F[A[1-j]][B[1-j]]]==[D,E,A[1-j],0]
    start=match(D,D)
    after=match(C,E)
    before=match(B[0],A[1])&match(B[1],A[0])
    print('Phase 0, 1, 2 candidates:',sorted(start),sorted(after),sorted(before))
    # At phase 2 the first two receiver slices u,v are common to either bit.
    # The next value z of the second slice can include ANY possible interface
    # from its right neighbour, even if the latter is unreachable.
    rows=set()
    for u in before:
        for v in M:
            h=F[u][v]
            p,q=h^A[1],h^A[0]
            if F[A[1]][p] or F[A[0]][q]:continue
            for k in possible[v]:
                z=h^k
                r,s=F[p][z],F[q][z]
                if r in start and s in start:
                    rows.add((u,h,p,q,r,s))
    print('Future tests (u, h, Y3(0), Y3(1), Y4(0), Y4(1)):')
    for row in sorted(rows):print(row)
    assert rows and all({r,s}==set(A) for _,_,_,_,r,s in rows)
    # Every frame after this starts in A. Work forward from a candidate start,
    # relaxing consistency between the choices made on the right at different times.
    past=set()
    for y0 in A:
        for z0 in M:
            y1=D^F[y0][z0]
            if y1 not in after:continue
            for g in possible[z0]:
                z1=F[y0][z0]^g
                y2=E^F[y1][z1]
                if y2 not in before:continue
                for k in possible[z1]:
                    z2=F[y1][z1]^k
                    past.add((y0,y1,y2,F[y2][z2]))
    print('Past tests (Y1,Y2):', sorted({(y1,y2) for _,y1,y2,_ in past}))
    joint={(y0,y1,u,h,p,q,r,s) for u,h,p,q,r,s in rows
           for y0,y1,v,k in past if (u,h)==(v,k)}
    print('Joined (Y0,Y1,Y2,h,Y3(0),Y3(1),Y4(0),Y4(1)):',sorted(joint))
    assert joint=={(m,D,C,E,B[1],B[0],A[0],A[1]) for m in A}
    print('PASS')
if __name__=='__main__':verify(table())
