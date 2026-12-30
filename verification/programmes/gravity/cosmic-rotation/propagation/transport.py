"""Integer simulation of the axial packet on a periodic 4 by 4 cross-section."""
import itertools as it
import json
import numpy as np

if not __debug__:
    raise RuntimeError("Assertions are required")
Z = 96
X,Y,W = np.indices((4,4,4))
A = (0,1,0,-1)
C = np.array((1,0,-1,0))
U = np.array(A)[X[:,:,0]]*C[Y[:,:,0]]
V = np.array(A)[Y[:,:,0]]*C[X[:,:,0]]
assert (U*V==0).all() and (U*U).sum()==4 and (V*V).sum()==4
P = (1,0,-2,0,2,0,-1)


def cases():
    for p in it.permutations(range(3)):
        par = sum(p[i]>p[j] for i,j in it.combinations(range(3),2))
        for u,v in it.product((1,-1), repeat=2):
            signs = u,v,u*v*(-1)**par
            for offs in it.product(range(4), repeat=3):
                a,b,c = [(s*(X,Y,W)[i]+k)%4 for s,i,k in zip(signs,p,offs)]
                f = ((-1)**b*((a+b)%2)*C[c]+(-1)**c*((b+c)%4==1)*C[a]
                     +(-1)**a*((c+a)%4==3)*C[b])
                for phase in (0,1): # translation by (2,2,2) covers +2 phases
                    yield f.transpose(2,0,1), phase


def neighbors(x):
    return sum(np.roll(x,k,i) for i in (1,2,3) for k in (-1,1))


def seeded(base,t):
    pulse=np.zeros((Z,4,4),dtype=np.int16)
    for z in range(3):
        if 0<=3*z-t<=6:
            pulse[z]=(-1)**t*P[3*z-t]*U
    return base+pulse


def distances(q, mirror=False):
    b=q//4
    rec=list(cases())
    F=np.array([r[0] for r in rec],dtype=np.int16)
    if mirror:
        F=F[:,:,:,[0,3,2,1]] # y -> -y, U unchanged
    phase=np.array([r[1] for r in rec],dtype=np.int16)[:,None,None,None]
    assert len(rec)==3072 and Z%4==0 and Z>2*43+3
    def bg(t):
        return b+(1-((t+phase)&2))*F
    old,now=[seeded(np.tile(bg(t),(1,Z//4,1,1)),t)%q for t in (0,1)]
    rows=[]
    for t in range(1,44):
        if (t+2)%3==0 and t>=7:
            z=(t+2)//3
            err=now[:,z]-bg(t)[:,z%4]
            signed=(err+q//2)%q-q//2
            signed[signed==-q//2]=0
            def channels(d):
                return [((-1)**(t+1)*(d*mode).sum((1,2))) for mode in (U,V)]
            u,v=channels(signed)
            ru,rv=channels(err)
            assert v.sum()==rv.sum()==0
            target=(-1)**(t+1)*2*U
            exact=((err-target)%q==0).all((1,2))
            rows.append([z,int(exact.sum()),int(u.sum()),int(ru.sum()),
                         int((v!=0).sum()),int((v*v).sum()),int((signed*signed).sum())])
            if q>=16:
                assert exact.all() and (u==8).all()
        if t<43:
            old,now=now,((neighbors(now)+1)//3-old)%q
    return rows



def admissible(q):
    rec=list(cases())
    b=q//4
    base=np.array([r[0] for r in rec],dtype=np.int16)
    phase=np.array([r[1] for r in rec],dtype=np.int16)[:,None,None]
    all_signs=np.ones(len(rec),dtype=bool)
    binary=all_signs.copy()
    fixed_mirror=all_signs.copy()
    for i,j in it.product((0,1,-1),repeat=2):
        ok=np.ones(len(rec),dtype=bool)
        for z,n in it.product(range(4),(0,2,4,6)):
            t=3*z-n
            x=b+(1-((t+phase)&2))*base[:,z]+(-1)**(t%2)*P[n]*(i*U+j*V)
            ok &= ((x>=0)&(x<q)).all((1,2))
        all_signs &= ok
        if i>=0:
            fixed_mirror &= ok  # y-reflection changes only V's sign
            if j>=0:
                binary &= ok
        if i==1 and j==0:
            pure=ok.sum()
    assert fixed_mirror[33]
    return list(map(int,(pure,binary.sum(),fixed_mirror.sum(),all_signs.sum())))


if __name__=='__main__':
    rows={str(q):distances(q) for q in (8,12,16)}
    assert distances(8,True)==rows['8']
    placement={str(q):admissible(q) for q in (8,12,16)}
    for q,n in placement.items():
        assert all(row[1]==n[0] for row in rows[q])
    print(json.dumps(dict(placements=placement, snapshots=rows)))
