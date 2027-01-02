"""AX, third target (KR)."""
import sys,io,contextlib,itertools
sys.path.insert(0,'../KR'); sys.path.insert(0,'../NR')
import numpy as np
from itertools import product
print("1. CORNER PROPERTY (what Lean proves) AGAINST 'EXCHANGE OF PARTS' (what the text says)")
X=list(product((0,1),repeat=2))
def T(x,y): a,b=x; y1,y2=y; return ((b^(y2&a),y2),(a,y1))             # first body's b is changed by a if the other body's y2 is 1
pts=[(x,y) for x in X for y in X]
print("   one-to-one:",len({T(*p) for p in pts})==16,"; corner property on both sides:",all((T(*p)[s]!=T(*q)[s]) or T(q[0],p[1])[s]==T(*p)[s] for p in pts for q in pts for s in (0,1)),
 "; U-part the same for two x at one y, different at another y:",any(T(x,y)[0]==T(z,y)[0] and T(x,w)[0]!=T(z,w)[0] for x in X for z in X for y in X for w in X))
print("2. WORLD OF LOCKS: two contents of a spent ball, alone and beside the ball with the matching key")
import locks as K
ball=lambda m,t=0,u=0,p=0,a=0,b=0,c=0,e=0:(m,t,u,p,a,b,c,e)
t=1; same=[(m,n) for m in range(6) for n in range(m) if K.yes(m,t) and K.yes(n,t)]
def closure(states,G):                                                 # all plans: can any plan give different visible facts?
    seen={states}; todo=[states]
    while todo:
        v=todo.pop()
        if len({tuple((b[2],b[3]) for b in s) for s in v})>1: return True
        for g in G:
            w=tuple(g(s) for s in v)
            if w not in seen: seen.add(w); todo.append(w)
    return False
spent=lambda m:ball(m,0,1,0,0,0,t,0)                                    # has read 'yes' along 60, stores the old mark m; serial of this ball is 2
G3=K.contacts(3); res={}
for name,body in (("fresh ball",ball(2)),("ball touched since",ball(2,3)),("ball with the matching key",ball(2,2))):
    res[name]=sum(closure(tuple((body,spent(m),ball(4)) for m in pr),G3) for pr in same)
print("   pairs of old marks that gave the same answer:",len(same),"; told apart beside (with one more fresh ball):",res)
print("3. CONTROL of KR's classification and new blind searches, d=3")
import ball as Bl
L,S=[],[]
for i in range(3):
    j,k=(i+1)%3+1,(i+2)%3+1; x=np.zeros((4,4)); x[k,j],x[j,k]=1,-1; L.append(x); y=np.zeros((4,4)); y[0,i+1]=y[i+1,0]=1; S.append(y)
def parts(A):
    pr=lambda P,R:np.array([[np.sum(A*np.kron(p,q))/np.sum(np.kron(p,q)**2) for q in R] for p in P]); return pr(L,S),pr(S,L),pr(L,L)
def kind(A):
    C,D,R=parts(A); n=np.linalg.norm; return "quantum" if n(C-D)<1e-2*n(C) else "mirror" if n(C+D)<1e-2*n(C) else "other"
print("   classification of L x S + S x L:",kind(np.kron(L[2],S[2])+np.kron(S[2],L[2])),"; of L x S - S x L:",kind(np.kron(L[2],S[2])-np.kron(S[2],L[2])))
Bd=Bl.first(3); l,E,Q=Bl.split(Bd,3); out=[]
for seed in range(20,20+int(sys.argv[1]) if len(sys.argv)>1 else 28):
    Bl.rng=np.random.default_rng(seed); v,A=Bl.best(E,Q,3,1,500); C,D,R=parts(A); sv=np.linalg.svd(C,compute_uv=False); out.append((kind(A),round(v,4),round(sv[1]/sv[0],2)))
print("   new searches (kind, violation, second over first strength):",[(a,float(b),float(c)) for a,b,c in out])
print("4. THREE BODIES, joint tables only: contact sign s = +1 quantum, -1 mirrored, chosen for each pair")
I=np.eye(4)
def gen(i,j,s):
    def k(P,R): f=[I,I,I]; f[i]=P; f[j]=R; return np.kron(np.kron(f[0],f[1]),f[2])
    return k(L[2],S[2])+s*k(S[2],L[2])
def ex(A,t): w,V=np.linalg.eig(A); return (V @ np.diag(np.exp(t*w)) @ np.linalg.inv(V)).real
def rot(i,r): M=np.eye(4); M[1:,1:]=r; f=[I,I,I]; f[i]=M; return np.kron(np.kron(f[0],f[1]),f[2])
h=lambda *a:np.array([1,*a],float); k3=lambda a,b,c:np.kron(np.kron(a,b),c)
plus=k3(h(1,0,0),h(1,0,0),h(1,0,0)); e={'1':0,'X':1,'Y':2,'Z':3}; val=lambda s,w:s[16*e[w[0]]+4*e[w[1]]+e[w[2]]]
for s1,s2 in product((1,-1),repeat=2):
    st=ex(gen(0,1,s1),np.pi/2) @ ex(gen(1,2,s2),np.pi/2) @ plus; v=[round(float(val(st,w)),3)+0. for w in ("ZXZ","XYZ","ZYX","XXX")]
    print(f"   two contacts, signs {s1:+d}{s2:+d}: ZXZ,XYZ,ZYX,XXX = {v}, product {round(float(np.prod(v)),3):+.0f} (read-off answers need +1)")
def lowest(st):
    R=st.reshape(4,4,4); best=1.
    for _ in range(12):
        v=[h(*Bl.unit(1,3)[0]) for _ in range(3)]
        for _ in range(40):
            for q,sub in ((0,'ijk,j,k->i'),(1,'ijk,i,k->j'),(2,'ijk,i,j->k')):
                o=[v[z] for z in range(3) if z!=q]; g=np.einsum(sub,R,*o); n=np.linalg.norm(g[1:]); v[q]=h(*(-g[1:]/n)) if n>1e-12 else v[q]
        best=min(best,np.einsum('ijk,i,j,k->',R,*v)/8)
    return best
def rr(): q,_=np.linalg.qr(rng.normal(size=(3,3))); return q*np.sign(np.linalg.det(q))
for sg in product((1,-1),repeat=3):
    if sg in ((1,1,1),(1,-1,-1),(-1,-1,-1),(1,1,-1)):
        rng=np.random.default_rng(5); Bl.rng=rng; lo=1.
        for _ in range(12):
            st=plus
            for _ in range(5):
                (i,j),s=[((0,1),sg[0]),((1,2),sg[1]),((0,2),sg[2])][rng.integers(3)]
                for q in range(3): st=rot(q,rr()) @ st
                st=ex(gen(i,j,s),rng.uniform(.3,2.8)) @ st
            lo=min(lo,lowest(st))
        print(f"   signs 12,23,13 = {sg}: lowest chance in 12 random rows of five contacts with turns: {lo:+.4f}")
print("5. KERNEL ZERO ISN'T 'ORDINARY'")
print("   one arrow body, d=3: K = 1+3a.a' is 0 at a.a' = -1/3, and no fact is ordinary; two bodies: 20 o - 4 is 0 at overlap o = 1/5 and -4 at overlap 0; product kernel of a pair with one arrow reversed:",(1+3)*(1-3),"(pairs only as contents), against",20*0-4,"(all waves as contents)")
al,be,tt=1.,.5,1.3; A=al*np.kron(L[2],S[2])+be*np.kron(S[2],L[2]); z=ex(A,tt) @ np.kron(h(1,0,0),h(1,0,0))
print("   unequal reaction, chance of (+x,-x):",round(float(np.kron(h(1,0,0),h(-1,0,0)) @ z/4),5),"and (-x,+x):",round(float(np.kron(h(-1,0,0),h(1,0,0)) @ z/4),5),"; formula",round((np.cos(al*tt)-np.cos(be*tt))/4,5))
