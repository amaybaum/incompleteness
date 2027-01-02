# Protected bodies and one lossless symmetric switch.  Exact.  A setting/answer triple is three bits; setting 1 = X, 0 = Z; answer 1 = "minus".
from fractions import Fraction as F
from itertools import product
B3=list(product((0,1),repeat=3))
def quantum():           # CCZ |+++>, probabilities from integer sums
    p={}
    for s in B3:
        for a in B3:
            amp=0                              # X on bodies with s=1
            for z in B3:
                if any(s[i]==0 and z[i]!=a[i] for i in range(3)): continue
                amp+=(-1)**(z[0]&z[1]&z[2])*(-1)**sum(z[i]&a[i]&s[i] for i in range(3))
            p[s,a]=F(amp*amp,8*2**sum(s))
    return p
def settled(w):          # own contents: list of (weight,(x1,z1),(x2,z2),(x3,z3))
    p={(s,a):F(0) for s in B3 for a in B3}
    for c in w:
        for s in B3: p[s,tuple(c[1+i][0 if s[i] else 1] for i in range(3))]+=c[0]
    return p
def silent(p): return all(len({sum(p[s[:i]+(t,)+s[i+1:],a[:i]+(b,)+a[i+1:]] for b in (0,1)) for t in (0,1)})==1 for i in range(3) for s in B3 for a in B3)
def sure(p,i):           # X_i = - exactly if both other Z are -
    s=tuple(int(j==i) for j in range(3)); return all(p[s,a]==0 or a[i]==a[i-1]&a[i-2] for a in B3)
def lean(p):             # greatest |lean| of X_i when a record on the other two makes Z_i sure
    m=F(0)
    for i in range(3):
        for s in B3:
            for a in B3:
                f=lambda t,b:p[s[:i]+(t,)+s[i+1:],a[:i]+(b,)+a[i+1:]]
                n=f(0,0)+f(0,1)
                if n and 0 in (f(0,0),f(0,1)): m=max(m,abs(f(1,0)-f(1,1))/n)
    return m
def S(p):                # bodies 2,3 sorted by X1=+ ; best of the four CHSH forms
    n=sum(p[(1,0,0),(0,b,c)] for b in (0,1) for c in (0,1))
    E={(s,t):sum(p[(1,s,t),(0,b,c)]*(-1)**(b+c) for b in (0,1) for c in (0,1))/n for s in (0,1) for t in (0,1)}
    return max(abs(sum(E.values())-2*E[k]) for k in E)
q=quantum()
print("1  quantum switch: silent",silent(q),"; three certainties",[sure(q,i) for i in range(3)],"; greatest lean beside a sure Z:",lean(q),"; P(X=+,-,-) =",q[(1,1,1),(0,1,1)],"; S of bodies 2,3 when X1=+ :",S(q))
ok=[(x,z) for x in B3 for z in B3 if all(x[i]==z[i-1]&z[i-2] for i in range(3))]
print("2  own contents: settled answers that obey the three certainties:",len(ok),"of 64; X follows from Z in all; when X3=- , X1 and X2 agree:",all(x[0]==x[1] for x,z in ok if x[2]),"; P(+,-,-) possible:",any(x==(0,1,1) for x,z in ok))
ev=settled([(F(1,8),)+tuple((z[i-1]&z[i-2],z[i]) for i in range(3)) for z in B3])
print("   fair Z: lean",lean(ev),", S",S(ev),"; exposed in",ev[(0,0,0),(1,1,0)]+ev[(0,0,0),(1,1,1)],"of runs by sorting on X3=-")
print("3  drop one certainty (that body's recoil unreadable): own contents again protected?")
for d in range(3):
    w=[(F(1,16),)+tuple(((z[i-1]&z[i-2])^(r if i==d else 0),z[i]) for i in range(3)) for z in B3 for r in (0,1)]; p=settled(w)
    print(f"   body {d+1}: certainties {[sure(p,i) for i in range(3)]}, silent {silent(p)}, greatest lean {lean(p)}, S {S(p)}"); assert lean(p)==0 and silent(p)
# linear algebra: all tables with fair Z, silence, the three certainties
import sympy as sp
V={k:sp.Symbol('p%d'%i) for i,k in enumerate(q)}
def system(strong):
    eq=[sum(V[s,a] for a in B3)-1 for s in B3]+[V[(0,0,0),a]-sp.Rational(1,8) for a in B3]
    for i in range(3):
        for s in B3:
            if s[i]==0:
                for a in B3:
                    if a[i]==0: eq.append(sum(V[s,a[:i]+(b,)+a[i+1:]]-V[s[:i]+(1,)+s[i+1:],a[:i]+(b,)+a[i+1:]] for b in (0,1)))
        s=tuple(int(j==i) for j in range(3)); eq+=[V[s,a] for a in B3 if a[i]!=a[i-1]&a[i-2]]
    if strong:           # X_i = - makes Z of the others sure, whatever else is asked of the third body
        for i in range(3):
            for j in range(3):
                if i!=j:
                    k=3-i-j
                    for sk in (0,1):
                        for ak in (0,1):
                            s=[0]*3;s[i]=1;s[j]=1;s[k]=sk; a=[0]*3;a[i]=1;a[k]=ak; b=list(a); b[j]=1
                            eq.append(V[tuple(s),tuple(a)]-V[tuple(s),tuple(b)])
    return sp.linsolve(eq,list(V.values()))
for st in (False,True):
    sol=list(system(st))[0]; fr=sorted({x for e in sol for x in e.free_symbols},key=str)
    print(f"4  all tables with fair Z, silence, three certainties{', X open beside a sure Z' if st else ''}: free numbers {len(fr)}",end='')
    print("; equal to quantum theory:",all(F(int(e.p),int(e.q))==v for e,v in zip(sol,q.values()))) if not fr else print()
# chances aren't negative: a silent sum that is zero makes both entries zero
sol=dict(zip(V,list(system(False))[0]))
while True:
    new=[]
    for s in B3:
        for i in range(3):
            for a in B3:
                if a[i]==0:
                    k=[(s,a[:i]+(b,)+a[i+1:]) for b in (0,1)]
                    if sp.expand(sol[k[0]]+sol[k[1]])==0: new+=[sol[j] for j in k if sol[j]!=0]
    if not new: break
    r=sp.solve(new,list({x for e in new for x in e.free_symbols}),dict=True)[0]; sol={k:sp.expand(e.subs(r)) for k,e in sol.items()}
fr={x for e in sol.values() for x in e.free_symbols}
n=sp.expand(sum(sol[(1,0,0),(0,b,c)] for b in (0,1) for c in (0,1)))
E={(s,t):sum(sol[(1,s,t),(0,b,c)]*(-1)**(b+c) for b in (0,1) for c in (0,1))/n for s in (0,1) for t in (0,1)}
print("   same without that, chances not negative: free numbers",len(fr),"; S = 2 + 4 P(X2=X3=- | X1=+) in every such table:",any(sp.simplify(g*(sum(E.values())-2*E[k])-2-4*sol[(1,1,1),(0,1,1)]/n)==0 for k in E for g in (1,-1)))
def fam(l):              # the one free number: l = lean of X2·X3 when X1 = -
    t=F(l)/16; p=dict(q)
    for a in B3: p[(1,1,1),a]+=t*(-1)**(sum(a)+1)
    return p
print("   the family, l = lean of a partner's X beside a sure Z:")
for l in (F(1),F(1,2),F(0),F(-1,2),F(-1)):
    p=fam(l); assert silent(p) and all(sure(p,i) for i in range(3)) and min(p.values())>=0 and lean(p)==abs(l) and S(p)==2+(1-l)/3
    print(f"   l={l}: P(+,-,-) = {p[(1,1,1),(0,1,1)]}, S = {S(p)}")
assert fam(1)==ev and fam(0)==q; print("   l=1 is even matter, l=0 quantum theory: True;  S = 2+(1-l)/3 on this line only")
# comparisons, real matrices as sign rules on bit strings
def act(op,psi):         # op: list of letters X,Z or '' acting on psi: dict bits->int
    out={}
    for z,v in psi.items():
        y=list(z)
        for i,o in enumerate(op):
            if 'Z' in o and z[i]: v=-v
            if 'X' in o: y[i]^=1
        out[tuple(y)]=out.get(tuple(y),0)+v
    return out
def av(ops,psi):         # average of a product of commuting real operators applied in turn
    f=psi
    for o in reversed(ops): f=act(o,f)
    return F(sum(f.get(k,0)*v for k,v in psi.items()),sum(v*v for v in psi.values()))
c2={z:(-1)**(z[0]&z[1]) for z in product((0,1),repeat=2)}
print("5  pair after a plain contact, quantum: X·Z",av([['X','Z']],c2),", Z·X",av([['Z','X']],c2),", XX",av([['X','X']],c2),", product XX·ZZ",av([['X','X'],['Z','Z']],c2))
print("   even matter: XX·ZZ =",{(-1)**((v^w)^(v^w)) for v,w in product((0,1),repeat=2)})
g={z:(-1)**(z[0]&z[1]^z[1]&z[2]^z[0]&z[2]) for z in B3}
print("   three plain contacts in a ring, quantum: XZZ, ZXZ, ZZX, XXX =",[str(av([list(o)],g)) for o in ('XZZ','ZXZ','ZZX','XXX')])
cc={z:(-1)**(z[0]&z[1]&z[2]) for z in B3}
def cond(x1,zz):         # XX of 2,3 in runs with X1=x1 and ZZ=zz
    psi={}
    for o,sg in ((['','',''],1),(['X','',''],x1),(['','Z','Z'],zz),(['X','Z','Z'],x1*zz)):
        for k,v in act(o,cc).items(): psi[k]=psi.get(k,0)+sg*v
    return (None if not any(psi.values()) else str(av([['','X','X']],psi)))
# records on 2 and 3: (ZZ, XX); what they make sure on body 1
def records(xx):                         # xx(z1,d,n) = answers XX can take for Z1, d=Z2+Z3, chance n unused; singles as in quantum theory
    out={}
    for z1,z2,z3 in B3:
        for x in xx(z1,z2^z3): out.setdefault((z2^z3,x),[set(),set()])[0].add(z1); out[z2^z3,x][1].add(z2&z3)
    return {("+-"[k[0]],"+-"[k[1]]):(sorted(a),sorted(b),len(a)==1 and len(b)==1) for k,(a,b) in sorted(out.items())}
for n,f in (("quantum: contact gives XX = -ZZ",lambda z1,d:[1^d] if z1 else [0]),("even bit: contact gives XX = ZZ",lambda z1,d:[d] if z1 else [0]),("XX = + always",lambda z1,d:[0])):
    r=records(f); print("   ",n,"; record (ZZ,XX) -> possible Z1, possible X1, decider exposed:",r)
print("6  signs: of 64 choices of s_ij = XX·YY·ZZ and t_ij = XZ·ZX·YY, those with s·t=-1 for each pair and t12·t13·t23=+1 :",end=' ')
L=[(s,t) for s in product((1,-1),repeat=3) for t in product((1,-1),repeat=3) if all(a*b==-1 for a,b in zip(s,t)) and t[0]*t[1]*t[2]==1]
print(len(L),"; triangle s12·s13·s23 =",{s[0]*s[1]*s[2] for s,t in L})
