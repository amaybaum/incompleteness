"""EX: own routes (not the authors' programs). Exact fractions, except where 'float' is printed."""
from fractions import Fraction as F
from itertools import product
import math
print("A. E2's numbers from the pair's correlation table (no amplitudes). Way axis z; old question at angle 60: cos=1/2, sin^2=3/4")
c,t=F(1,2),F(3,4)                      # pair after contact: T_zz=1, T_xx=sin(60)*v; local z average = cos 60 on both sides
p=lambda v,cosphi:(1+c*c+t*v*cosphi)/2
print("  p: run back",p(1,1),"| copied",p(0,1),"| phase 180",p(1,-1),"| cos 3/5",p(1,F(3,5)),"| overlaps 3/5; 9/25; 27/125:",p(F(3,5),1),p(F(9,25),1),p(F(27,125),1))
S4=lambda v:(1,c,t*v,0)                 # way.look, int.look, int.right, way.right
for v in(F(1),F(8,9),F(2,3),F(3,5)): q=S4(v); print("  v =",v,"averages",*q,"S =",q[0]+q[1]+q[2]-q[3])
print("  sorted at right angles: old answer",(1+c*c+t)/2,"and",(1+c*c-t)/2,"; sorted by way: ",(1+c)/2,(1-c)/2)
print("  E2's theorem quantity V (average of s*x) in the row 'partial record 3/5':",2*p(F(3,5),1)-1,", D = 4/5, V^2+D^2 =",(2*p(F(3,5),1)-1)**2+F(16,25),"; device kept: V =",2*p(0,1)-1,"D = 1: ",(2*p(0,1)-1)**2+1)
print("  coin turns by 180, unused:",(p(1,1)+p(1,-1))/2,"| the same coin used to turn back:",p(1,1))
print("B. a finite store of the phase. E2's hand with N=7 positions, v=8/9 (float): one turn keeps",round(8/9,4),"; n turns keep v^n:",[round((8/9)**n,4) for n in(1,2,4,8)],"; cos(pi/7) =",round(math.cos(math.pi/7),4))
print("   exact cycle of N positions: turn by k/N of a circle keeps everything for ever; any other angle doesn't (roots of unity, proof in REPORT)")
print("C. 'sum at the port, no run lost, even split' with amounts = chances: both exits (x+y)/2, count = amount")
ok=all(F(x+y,2)*2==x+y for x in range(5) for y in range(5)); print("   lost in none of 25 cases:",ok,"; square? w(2)=",2,"instead of 4w(1)=4; parallelogram rule holds:",all((x+y)+abs(x-y)==2*x+2*y for x in range(5) for y in range(5)))
print("D. S=4 with amounts on pairs of ways, nothing lost in any of the four contexts (the U_xy of LIT, as acts on Z^4)")
def U(x,y):                               # rows (q,r), columns (q0,r0); times sqrt2
    M=[[0]*4 for _ in range(4)]
    for q0,r0,q in product((0,1),repeat=3): r=q^q0^r0^(x&y); M[2*q+r][2*q0+r0]=(-1)**(q*q0)
    return M
mul=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
tr=lambda A:[list(r) for r in zip(*A)]
Z1=[1,1,-1,-1];Z2=[1,-1,1,-1]
def obs(x,y,Z): u=U(x,y); M=mul(tr(u),[[Z[i]*u[i][j] for j in range(4)] for i in range(4)]); return [[F(a,2) for a in r] for r in M]
I4=[[int(i==j) for j in range(4)] for i in range(4)]
A={(x,y):obs(x,y,Z1) for x in(0,1) for y in(0,1)}; B={(x,y):obs(x,y,Z2) for x in(0,1) for y in(0,1)}
print("   each act twice = nothing, symmetric (so it loses nothing), exchangeable within its context:",all(mul(M,M)==I4 and M==tr(M) for d in(A,B) for M in d.values()) and all(mul(A[k],B[k])==mul(B[k],A[k]) for k in A))
ap=lambda M,s:[sum(a*b for a,b in zip(r,s)) for r in M]; dot=lambda a,b:sum(x*y for x,y in zip(a,b))
s=[1,0,0,0]; e={k:dot(ap(A[k],s),ap(B[k],s)) for k in A}; print("   start 00: averages",*[e[k] for k in((0,0),(0,1),(1,0),(1,1))],"S =",e[0,0]+e[0,1]+e[1,0]-e[1,1])
print("   own averages, all four single starts: all zero:",all(dot(z,ap(M,z))==0 for z in I4 for d in(A,B) for M in d.values()))
s=[1,0,0,1]; print("   start 00+11: B's average for y=1, x=0 and 1:",F(dot(s,ap(B[0,1],s)),2),F(dot(s,ap(B[1,1],s)),2)," -> a message; 'silent for EVERY amount' fails")
print("E. fixed, exchangeable acts, nothing lost, all one-question counts >= 0, and yet S=4, if 'no negative count' is asked only there")
# group ring of (Z2*Z2)x(Z2*Z2); words = tuples without repetition; f(1)=1, f(Ax By)=+-1, all others 0; w(x)=f(x* x)
def red(a,b):
    a=list(a)
    for z in b:
        if a and a[-1]==z: a.pop()
        else: a.append(z)
    return tuple(a)
f=lambda g:1 if g==((),()) else ((-1 if g[0]==g[1]==(1,) else 1) if len(g[0])==len(g[1])==1 else 0)
def D(u,v): return sum(a*b*f((red(g[0][::-1],h[0]),red(g[1][::-1],h[1]))) for g,a in u.items() for h,b in v.items())
w=lambda u:D(u,u)
def pr(l,r): 
    d={}
    for g,a in l.items():
        for h,b in r.items(): d[(g,h)]=d.get((g,h),0)+a*b
    return d
one={():1}
def port(q,sg): return {():1,(q,):sg}
cts=[F(w(pr(port(x,a),port(y,b))),16) for x,y in product((0,1),repeat=2) for a,b in product((1,-1),repeat=2)]
E=lambda x,y:sum(a*b*F(w(pr(port(x,a),port(y,b))),16) for a,b in product((1,-1),repeat=2))
print("   16 counts:",sorted(set(map(str,cts))),"S =",E(0,0)+E(0,1)+E(1,0)-E(1,1),"| own counts",{str(F(w(pr(port(x,a),one)),4)) for x in(0,1) for a in(1,-1)})
u={():1,(0,):1,(1,):1}; print("   A's part split three ways (untouched, A0, A1) and recombined, B asked B0, exit -: w =",w(pr(u,port(0,-1))),"(negative: this LOCAL port is what forbids it)")
