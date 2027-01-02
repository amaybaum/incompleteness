"""Mechanism with arrows (one body: Kochen and Specker).  A body holds a unit arrow L; asked along n it answers the side of L; then L is redrawn on that side with density (n.L)/pi.
Three contacts that compare ZZ.  Exact values on paper (see REPORT), here checked by sampling.  Last part exact (worlds.py of the last round, folder as argument)."""
import numpy as np, sys
g=np.random.default_rng(5); N=400000; E=np.eye(3)
def draw(n,k=N):
    """arrows with density (n.L)/pi on the side of n; n one vector or one per run"""
    n=np.broadcast_to(n,(k,3)); u=np.sqrt(g.random(k)); f=2*np.pi*g.random(k)
    a=np.where(abs(n[:,:1])<.9,[[1.,0,0]],[[0,1.,0]]); p=np.cross(n,a); p/=np.linalg.norm(p,axis=1)[:,None]; q=np.cross(n,p)
    return u[:,None]*n+np.sqrt(1-u*u)[:,None]*(np.cos(f)[:,None]*p+np.sin(f)[:,None]*q)
side=lambda L,n:np.where(L @ n>0,1,-1)
at=lambda t:np.array([np.sin(t),0,np.cos(t)])
m=lambda x:f'{x.mean():+.3f}'
deg=np.pi/180
print('ONE BODY  X sure, asked at 0, 45, 90 degrees from Z:',*(m(side(draw(E[0]),at(t*deg))) for t in (0,45,90)),'(quantum 0, .707, 1)')
c=g.choice((1,-1),N)[:,None]
print('  X+/X- mixture and Z+/Z- mixture at 45 degrees:',m(side(draw(c*E[0]),at(45*deg))),m(side(draw(c*E[2]),at(45*deg))),'; mean of |L_z| tells them apart outside:',m(abs(draw(c*E[0])[:,2])),m(abs(draw(c*E[2])[:,2])))
def half(L,a): r=-L.copy(); r[:,a]*=-1; return r
def A(L1,L2):
    s=side(L1,E[2])*side(L2,E[2]); k=g.random(len(L1))<.5
    return s,np.where(k[:,None],half(L1,2),L1),np.where(k[:,None],half(L2,2),L2)
def B(L1,L2):
    a,b=side(L1,E[2]),side(L2,E[2]); return a*b,draw(a[:,None]*E[2],len(L1)),draw(b[:,None]*E[2],len(L1))
def Cc(L1,L2):
    s=side(L1,E[2])*side(L2,E[2]); x=side(L1,E[0])*side(L2,E[0]); M=draw(g.choice((1,-1),len(L1))[:,None]*E[g.integers(0,3,len(L1))],len(L1))
    return s,M,np.stack([x*M[:,0],-x*s*M[:,1],s*M[:,2]],1)     # fresh shared arrow, product odd by hand
for nm,f in (('A half turns of both by one coin',A),('B both redrawn on their sides',B),('C fresh shared arrow',Cc)):
    L1,L2=draw(E[0]),draw(E[2]); s,a,b=f(L1,L2); w=s==1
    print(nm); print('  X+ beside reference Z+, runs with ZZ=+: body 1 at 0, 45, 90 degrees:',*(m(side(a[w],at(t*deg))) for t in (0,45,90)),'(read directly: 1, .707, 0); reference asked Z again:',m(side(b,E[2])))
    L=draw(c*E[g.integers(0,3,N)]); K=L*[1,-1,1]                                                     # link with XX=+, YY=-, ZZ=+
    s,a,b=f(L,K); print('  link (+,-,+): XX, YY, ZZ before and after the comparison:',*(m(side(L,E[i])*side(K,E[i])) for i in range(3)),'|',*(m(side(a,E[i])*side(b,E[i])) for i in range(3)))
    u,v,w3=draw(E[0]),draw(E[0]),draw(E[0]); n,u,v=f(u,v); q,v,w3=f(v,w3)
    t=lambda i,j,k,z:m(side(u,E[i])*side(v,E[j])*side(w3,E[k])*z)
    print('  three bodies X sure, ZZ12 -> n, ZZ23 -> m: XXX, m.XYY, nm.YXY, n.YYX, n.ZZ12:',t(0,0,0,1),t(0,1,1,q),t(1,0,1,n*q),t(1,1,0,n),m(side(u,E[2])*side(v,E[2])*n),'(quantum 1 -1 -1 -1 1)')
if len(sys.argv)>1:
    sys.path.insert(0,sys.argv[1]); sys.dont_write_bytecode=True
    import worlds as M, careful as C
    w=C.begin('XXX'); w=C.read(1,C.read(0,w)); av=lambda q,z:sum(o[0]*o[1]*o[2]*z(o[3],o[4])*v for o,v in M.f_single(w,q).items())
    print('EVEN world, fresh or careful links, same five numbers, exact:',av('XXX',lambda n,m:1),av('XYY',lambda n,m:m),av('YXY',lambda n,m:n*m),av('YYX',lambda n,m:n),sum(o[0]*o[1]*o[3]*v for o,v in M.f_single(w,'ZZX').items()))
