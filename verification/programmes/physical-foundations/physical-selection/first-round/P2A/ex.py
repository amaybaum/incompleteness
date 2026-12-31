# details: collisions that stay finite; both laws; and wider search for bodies hit at all offsets, longer times
from coll import *; import raw
def comps(A,B):
    s=set(A|B);out=[]
    while s:
        q=[s.pop()];c=set(q)
        while q:
            x=q.pop()
            for y in list(s):
                if sum(abs(i-j) for i,j in zip(x,y))<=3: s.discard(y);c.add(y);q.append(y)
        out.append(sorted(c))
    return out
for S,M,w,p,a,b,tr in (((0,1,5),raw.A015,(1,-1,-1),3,[(0,0,1),(0,1,0)],[],(-1,-1,1)),((0,1,4,5),([(1,0,0),(1,1,1),(2,0,1)],[(1,0,1)]),(-1,-1,1),3,[(0,0,1),(0,1,0)],[],(-1,-1,1))):
    sh=tuple(tr[i]-3*w[i] for i in range(3))
    for T in (0,6,9,12,15,18,24,30,60,240):
        r=evo(mv(M[0],sh)|frozenset(a),mv(M[1],sh)|frozenset(b),(0,1),S,T); f=evo(mv(M[0],sh),mv(M[1],sh),(0,1),S,T);bd=evo(a,b,(0,1),S,T)
        print(S,T,comps(*r),'| body alone',comps(*bd),'| mover alone',comps(*f))
