"""DX: independent checks (exact unless marked floating point). Words: dict Pauli-word -> average."""
from fractions import Fraction as F
from itertools import product
import math
bad=0
def say(n,ok,e=''):
    global bad; bad+=not ok; print('ok  ' if ok else 'FAIL',n,e)
pm=(1,-1)
# --- 1. sign inequality by full enumeration of the three runs as averages (linear programme replaced by pointwise proof)
# run1 (XXX,Z12,YYX) prod s12; run2 (XXX,Z13,YXY) prod s13; run3 (YYX,YXY,Z23) prod -s23
print('== 1 sign ==')
def face(a,b,sc): return 1+sc-a-b          # >=0 for +-1 numbers with a*b = sc
say('a+b-1 <= ab on signs',all(face(a,b,a*b)>=0 for a in pm for b in pm))
def clash(s12,s13,s23):                    # do all-certain values XXX=Z=1 exist?
    yyx,yxy=s12,s13; return yyx*yxy*1!=-s23
say('clash exactly when the product of the signs is +1',all(clash(*s)==(math.prod(s)==1) for s in product(pm,repeat=3)))
say('weak start: body average x>0, half turns about X after sorting: 2x^3+3 > 3',all(2*F(k,10)**3+3>3 for k in range(1,11)))
# --- 2. Peres-Mermin square on two bodies: fewest broken runs
print('== 2 six runs, two bodies, quarter turn ==')
best=9
for x1,x2,y1,y2,z1,z2 in product(pm,repeat=6):   # comparisons = products; only the lines XX.YY.ZZ=-1, XY.YX.ZZ=+1 can fail
    best=min(best,(x1*x2*y1*y2*z1*z2!=-1)+(x1*y2*y1*x2*z1*z2!=1))
full=9
for v in product(pm,repeat=9):  # X1 X2 XX / Y2 Y1 YY / XY YX ZZ
    R=[v[0]*v[1]*v[2],v[3]*v[4]*v[5],v[6]*v[7]*v[8],v[0]*v[3]*v[6],v[1]*v[4]*v[7],v[2]*v[5]*v[8]]
    full=min(full,sum(r!=w for r,w in zip(R,[1,1,1,1,1,-1])))
say('at least one of six runs fails, for each content',(best,full)==(1,1))
# --- 3. world "Labels": singles never linked, comparisons kept in a label. sign + for all couples.
print('== 3 world Labels: sum rule on independent preparations only ==')
def tet(m,s): return {c:F(1,4)*(1+sum(a*b for a,b in zip(c,m))) for c in product(pm,repeat=3) if math.prod(c)==s}
pts=[(F(0),F(0),F(1)),(F(3,5),F(4,5),F(0)),(F(2,3),F(-1,3),F(2,3)),(F(-6,7),F(2,7),F(3,7)),(F(1,9),F(8,9),F(-4,9))]
ok=True
for s in pm:
    for a in pts:
        for b in pts:
            m=[x*y for x,y in zip(a,b)]; t=tet(m,s)
            ok&=min(t.values())>=0 and all(sum(p*c[i] for c,p in t.items())==m[i] for i in range(3))
            # gentle: read ZZ first, then XX,YY given ZZ: averages of XX,YY unchanged; singles untouched by definition
            tz={z:sum(p for c,p in t.items() if c[2]==z) for z in pm}
            ok&=all(sum(tz[z]*sum(p/tz[z]*c[i] for c,p in t.items() if c[2]==z) for z in pm if tz[z])==m[i] for i in (0,1))
say('chances >= 0, sum rule on fresh pairs, gentle, either sign',ok)
X=(F(1),F(0),F(0)); t=tet([a*b for a,b in zip(X,X)],1); q={c:p for c,p in t.items() if c[2]==1 and p}; P=sum(q.values())
single=X[2]*X[2]; comp=sum(p*c[2] for c,p in q.items())/P
say('X+,X+ sorted by ZZ=+: comparison repeats with average 1, product of singles has 0; so 2*XXX+sum ZZ = 2, no clash with sign +',(comp,single,2*X[0]**3+3*single)==(1,0,2))
# --- 4. CNOT from two gentle parities, using only the word rule with odd signs
print('== 4 controlled flip from gentle readings ==')
def mul(a,b):
    if a=='o':return b,0
    if b=='o':return a,0
    if a==b:return 'o',0
    return (set('XYZ')-{a,b}).pop(),1 if a+b in('XY','YZ','ZX') else -1
def read(T,sup,q,t):       # unnormalised gentle reading of parity q on bodies sup
    N={}
    for w in T:
        e=1;v=list(w);k=0
        for i in sup:
            v[i],x=mul(w[i],q); 
            if x: k+=1;e*=x
        if k%2: N[w]=F(0);continue
        sg=1 if k==0 else -e
        N[w]=(T[w]+t*sg*T[''.join(v)])/2
    return N
def half(T,i,q):           # half turn of body i about q
    return {w:(-x if w[i] not in('o',q) else x) for w,x in T.items()}
W3=[''.join(w) for w in product('oXYZ',repeat=3)]; W2=[''.join(w) for w in product('oXYZ',repeat=2)]
def cnot(T2):              # bodies: control 0, helper 1 (X+), target 2
    T={w:(T2[w[0]+w[2]] if w[1] in'oX' else F(0)) for w in W3}; out={w:F(0) for w in W2}
    for a,b,c in product(pm,repeat=3):
        N=read(read(read(T,(0,1),'Z',a),(1,2),'X',b),(1,),'Z',c)
        if b==-1:N=half(N,0,'Z')
        if a*c==-1:N=half(N,2,'X')
        for w in W2: out[w]+=N[w[0]+'o'+w[1]]
    return out
# expected: X c-> XX, Z t -> ZZ etc. image table: T'(w)=sign*T(C w C); derived from generators
def pm_(p,q):              # product of two-body words with phase exponent (power of i)
    ph=0;r=''
    for a,b in zip(p,q):
        c,e=mul(a,b); r+=c; ph+=e
    return r,ph%4
gen={('X','o'):'XX',('Z','o'):'Zo',('o','X'):'oX',('o','Z'):'ZZ'}
def image(w):
    r,ph='oo',0
    for i in (0,1):
        for L in {'o':'','X':'X','Z':'Z','Y':'XZ'}[w[i]]:
            g=gen[(L,'o') if i==0 else ('o',L)]; r,e=pm_(r,g); ph+=e
        if w[i]=='Y': ph+=1     # Y = i X Z
    assert ph%2==0; return r,1 if ph%4==0 else -1
res=True
for w0 in W2:
    o=cnot({w:F(int(w==w0)) for w in W2}); im={w:F(0) for w in W2}; r,s=image(w0); im[r]=F(s); res&=(o==im)
say('on all 16 words: exactly the controlled flip, for any table, positive or not',res)
# --- 5. three-valued reciprocal carriers: definite contents, kick-free, quarter turn
print('== 5 three-valued reciprocal carriers ==')
d=3; V=list(product(range(d),repeat=4)) # (x1,p1,x2,p2)
def dot(f,v):return sum(a*b for a,b in zip(f,v))%d
def kick(f,v,k):                        # reading f moves the content along its partner, strength k unknown
    return ((v[0]+k*f[1])%d,(v[1]-k*f[0])%d,(v[2]+k*f[3])%d,(v[3]-k*f[2])%d)
A,B=(1,0,-1,0),(0,1,0,1); C=tuple((-a-b)%d for a,b in zip(A,B))      # x1-x2, p1+p2, minus their sum
qt=lambda v:(v[1],(-v[0])%d,v[2],v[3])                                # quarter turn of body 1: x->p, p->-x
say('three comparisons with constant sum 0, none kicks another in any run',all((dot(A,v)+dot(B,v)+dot(C,v))%d==0 and dot(g,kick(f,v,k))==dot(g,v) for v in V for f in(A,B,C) for g in(A,B,C) for k in range(d)))
say('single x is kicked by reading p, and the reverse',any(dot((1,0,0,0),kick((0,1,0,0),v,1))!=dot((1,0,0,0),v) for v in V))
T_=lambda f:(f[1],(-f[0])%d,f[2],f[3])                               # the same question after the quarter turn of body 1
say('quarter turn of one body: one-to-one, keeps answers and carries kicks to kicks',len({qt(v) for v in V})==81 and all(dot(T_(f),qt(v))==dot(f,v) and all(qt(kick(f,v,k))==kick(T_(f),qt(v),k) for k in range(d)) for v in V for f in V))
say('control: the swap x<->p is no allowed act, it breaks the cancelling',any(dot(B,kick((0,1,-1,0),v,1))!=dot(B,v) for v in V) and any((lambda u:dot((0,1,-1,0),u))(kick((1,0,0,1),v,1))!=dot((0,1,-1,0),v) for v in V))
# the bracket is kept: w(f,g)=w(Qf,Qg) for all readings
Q=lambda f:((-f[1])%d,f[0],f[2],f[3]); w=lambda f,g:(f[0]*g[1]-f[1]*g[0]+f[2]*g[3]-f[3]*g[2])%d
say('every pair of readings keeps its bracket under the quarter turn',all(w(f,g)==w(Q(f),Q(g)) for f in V for g in V))
# --- 6. W = (1/2 - GHZ)/3
print('== 6 one contact only ==')
# GHZ weight of W; on any (pair vector)x(single) the GHZ weight is at most 1/2
w_ghz=(F(1,2)-1)/3; say('W gives the GHZ event',w_ghz==F(-1,6),str(w_ghz))
# --- 7. nonlinear world
print('== 7 step world ==')
def f(t):
    t%=360; t=min(t,360-t); return 1 if t<45 else (-1 if t>135 else 0)
S=f(0-44)+f(0+44)+f(88-44)-f(88+44); say('S = 3',S==3)
import random; random.seed(1)
mx=0
for _ in range(20000):                 # axes' squared cosines sum to 1: at most one exceeds 1/2
    a=[random.gauss(0,1) for _ in range(3)]; n=sum(x*x for x in a); mx=max(mx,sum(x*x/n>.5 for x in a))
say('at most one axis of a frame is within 45 degrees',mx==1,'[sample; exact reason: squares sum to 1]')
# --- 8. the link claim
print('== 8 link claim ==')
Ls=list(product(pm,repeat=6))                         # x1 x2 x3 y1 y2 y3
def four(l): x,y=l[:3],l[3:]; return (x[0]*x[1]*x[2],x[0]*y[1]*y[2],y[0]*x[1]*y[2],y[0]*y[1]*x[2])
S0={w:F(int(set(w)<={'o','X'})) for w in W3}; ok=True
for t,r in product(pm,repeat=2):
    N=read(read(S0,(0,1),'Z',t),(1,2),'Z',r); p=N['ooo']; v=tuple(N[w]/p for w in('XXX','XYY','YXY','YYX'))
    ok&= p==F(1,4) and v==(1,-r,-t*r,-t) and sum(four(l)==v for l in Ls)==0
say('all four pairs of results (t,r), none left out: XXX=1, XYY=-r, YXY=-tr, YYX=-t; 0 of 64 lists fit',ok)
fit={q:min(sum(four(l)==(1,s3*r,s2*t*r,s1*t) for l in Ls) for s1,s2,s3 in product(pm,repeat=3) if s1*s2*s3==q for t,r in product(pm,repeat=2)) for q in pm}
fitmax=max(sum(four(l)==(1,s3*r,s2*t*r,s1*t) for l in Ls) for s1,s2,s3 in product(pm,repeat=3) if s1*s2*s3==-1 for t,r in product(pm,repeat=2))
say('only the product of the three signs counts: -1 never fits, +1 always does (lists that fit)',fitmax==0 and fit[1]>0,str((fitmax,fit[1])))
wr=min(sum(a!=b for a,b in zip(four(l),(1,-1,-1,-1))) for l in Ls)
say('each list gives at least one wrong answer in the four tests: wrong chances add up to at least 1, for any local chances',wr==1)
print('all as expected' if not bad else f'{bad} FAILED')
