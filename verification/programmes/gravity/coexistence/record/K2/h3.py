# one straight line on the z axis in a cylinder |x|+|y|<=r, |z|<=h : which cells near it can be S=3 ?  (no periodicity) ; balanced colouring everywhere
import itertools,subprocess,sys
from sat1 import CAD,N
def run(r,h,rho,W=True,zper=None,tl=20,ret=False,other='any'):
    cells=[(x,y,z) for x in range(-r,r+1) for y in range(-r,r+1) for z in range(-h,h+1) if abs(x)+abs(y)<=r]
    if zper: cells=[c for c in cells if 0<=c[2]<zper]
    v={};cl=[]
    k=lambda c:(c[0],c[1],c[2]%zper) if zper else c
    V=lambda c:v.setdefault(k(c),len(v)+1)
    for c in cells:
        n=[tuple(p+q for p,q in zip(c,d)) for d in N];D=abs(c[0])+abs(c[1])
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits);an=[-V(u) if b else V(u) for u,b in zip(n,bits)]
            ok=2<=S<=4
            if D==0: ok=bits in((0,0,0,0,1,1),(1,1,1,1,0,0))
            elif D<=rho: ok=S==3
            if not ok: cl.append(an)
    s='p cnf %d %d\n'%(len(v),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    o=subprocess.run([CAD,'-q','-t',str(tl)],input=s,capture_output=True,text=True).stdout
    if 's SAT' in o:
        if ret:
            tr={int(a) for l in o.splitlines() if l[0]=='v' for a in l[1:].split()};return {c:int(i in tr) for c,i in v.items()}
        return 'SAT'
    return 'UNSAT' if 's UNSAT' in o else 'UNKNOWN'
if __name__=='__main__':
    for rho in (1,2,3,4,5): print(rho,[(r,h,run(r,h,rho)) for r,h in ((3,3),(4,4),(5,4),(6,5)) if r>=rho],flush=True)
