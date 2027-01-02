# Budget of changes for the quantum wave with collapse in the uncopied test, and the carried part.  cos/sin of 30 degrees: c^2=3/4, s^2=1/4; numbers exact up to rounding of floats.
import math
c,s=math.sqrt(3)/2,.5
# body along 0 yes; device along 60: |psi>=c|u>|0>-s|v>|1>, u=(c,s) (30 deg half-angle), v=(-s,c)
u=(c,s);v=(-s,c)
psi=[[c*u[i]*(j==0)-s*v[i]*(j==1) for j in (0,1)] for i in (0,1)]
def vec(deg,x): t=math.radians(deg/2); return (math.cos(t),math.sin(t)) if x==0 else (-math.sin(t),math.cos(t))
# device observables: Z pointer; H: device as device on fresh body (yes along 0) along 60, body then asked along 0 -> effect on pointer space
def Hop():
    # pointer state |0>,|1>; contact: |u>|k>->|u>|k>, |v>|k>->|v>|k+1>
    M=[[0,0],[0,0]]; f=(c,-s)  # fresh |0deg>= c u - s v
    for k in (0,1):
        for l in (0,1):
            # state after: c u|k> - s v|k+1>; average of sigma_0 on body, identity on pointer
            def comp(k): return {(0,k):f[0],(1,1-k):f[1]}
            a,b=comp(k),comp(l); uv=[u,v]; t=0
            for (i,p),x in a.items():
                for (j,q),y in b.items():
                    if p==q: t+=x*y*(uv[i][0]*uv[j][0]-uv[i][1]*uv[j][1])
            M[k][l]=t
    return M
Z=[[1,0],[0,-1]];H=Hop()
def av(M,phi): return sum(phi[i]*M[i][j]*phi[j] for i in (0,1) for j in (0,1))
def part(n): return [sum(n[i]*psi[i][j] for i in (0,1)) for j in (0,1)]
print("device used as a device: matrix",[[round(x,4) for x in r] for r in H])
S=0;B=0
for bn,M in (("Z",Z),("H",H)):
    before=sum(av(M,psi[i]) for i in (0,1))
    for an in (0,120):
        E=d=m=0
        for x in (0,1):
            p=part(vec(an,x)); w=sum(t*t for t in p); after=av(M,p)/w if w>1e-15 else 0
            E+=(-1)**x*w*after; d+=w*abs(after-before); m+=w*after
        S+=(-1 if (an==120 and bn=="H") else 1)*E; B+=d
        print(f"body asked {an:3d}, device {bn}: average of product {E:+.4f}; device mean before {before:+.4f}, after (all answers) {m:+.4f}; mean size of change {d:.4f}")
print(f"S = {S:.4f}; sum of changes {B:.4f}; needed at least S-2 = {S-2:.4f}")
