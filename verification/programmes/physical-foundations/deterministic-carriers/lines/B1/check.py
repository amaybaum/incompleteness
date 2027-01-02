import sys,os,itertools; sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','control'))
import numpy as np
from fractions import Fraction as Fr
from collections import Counter
from scipy.optimize import linprog
import scipy.sparse as sp
from s4 import build,lmax,qop,seesaw,vis,corr,Z,X,obs,XW,N as NV,n as NP,P,k4,term
from rem import parse
import qcompat, law1d
ok=[]
def rep(name,val,cond): ok.append(bool(cond)); print(("ok   " if cond else "FAIL ")+name,val)
S1=("+1A1B0 +1A1B1 +2A1C0 +1A1B0D0 +1A1B1D0 +2A1C0D0 +1B0D1 -1B1D1 +2C1D1 +1A0B0D1 -1A0B1D1 +2A0C1D1 "
    "-3A0 -3D0 +1A0D0 -1B0 +1A0B0D0 +1B1D0 -1A0B1")
M=build(True); co=M[3]; w=parse(S1,co)
L=lmax(M,w); rep("four labs: largest silent value (LP)",round(L,9),abs(L-7)<1e-7)
rep("   same without silence of A and D",round(lmax(build(False),w),6),True)
r2=2**.5; O=[[Z,X],[Z,X],[(Z+X)/r2,(Z-X)/r2],[Z,X]]
psi=np.array([6,0,0,7,0,4,8,0,6,2,-2,-6,0,0,0,0.]); ps=psi/np.linalg.norm(psi)
q=ps@qop(co,w,O)@ps; rep("   explicit integer state",(round(q,6),"exact (10864+12928 sqrt2)/3920"),abs(q-(10864+12928*r2)/3920)<1e-9)
rng=np.random.default_rng(3); best=max(seesaw(co,w,[[obs(t) for t in rng.uniform(0,6.28,2)] for _ in range(4)],30)[0] for _ in range(12))
rep("   best quantum value found (qubits)",round(best,5),7.46<best<7.462)
E=corr(co,ps,O); v,_=vis(M,E); rep("   share of the state that may be kept with white noise before silence returns",round(v,4),v<1)
# least signal: free models, minimise largest total-variation change of (d,b_y,c_z) and (a,b_y,c_z)
Aeq,beq,R,_=build(False); keep=[i for i in range(4)]
rowsE=[];b_=[]
nv=NV; aux=0; cons=[]
def ctx(s): return XW.index(s)*NP
pairs=[]
for y in(0,1):
    for z in(0,1):
        pairs.append((1,y,z)); pairs.append((0,y,z))
K=len(pairs)*8; tot=nv+2*K+1   # pos, neg parts, eta
A_eq=[];b_eq=[];A_ub=[];b_ub=[]
for i in keep:
    r=np.zeros(tot); r[:nv]=Aeq[i]; A_eq.append(r); b_eq.append(1)
for i in range(len(R)): r=np.zeros(tot); r[:nv]=R[i]; A_eq.append(r); b_eq.append(E[i])
# full ABD and ACD tables in every context (R uses representative contexts only)
for (x,wv) in XW:
    for t,s in [('B',0),('B',1),('C',0),('C',1)]:
        cv=P[:,2+s] if t=='B' else P[:,4+s]
        for ka in(0,1):
            for kd in(0,1):
                for kt in (0,1):
                    f=P[:,0]**ka*P[:,1]**kd*cv**kt; r=np.zeros(tot); o=ctx((x,wv)); r[o:o+NP]=f
                    cc=(x if ka else None,wv if kd else None)+((t,s) if kt else (None,0))
                    A_eq.append(r); b_eq.append(1. if cc==(None,None,None,0) else E[co.index(cc)])
k=0
for who,y,z in pairs:
    r2_=np.zeros(tot)
    for o3 in itertools.product((1,-1),repeat=3):
        f=(P[:,who]==o3[0])&(P[:,2+y]==o3[1])&(P[:,4+z]==o3[2]); r=np.zeros(tot)
        s1=(1,0) if who==1 else (0,1)
        o=ctx(s1); r[o:o+NP]+=f; o=ctx((0,0)); r[o:o+NP]-=f
        r[nv+k]=-1; r[nv+K+k]=1; r2_[nv+k]=1; k+=1; A_eq.append(r); b_eq.append(0)
    r2_[-1]=-1; A_ub.append(r2_); b_ub.append(0)
c=np.zeros(tot); c[-1]=1
sol=linprog(c,A_eq=sp.csr_matrix(np.array(A_eq)),b_eq=b_eq,A_ub=sp.csr_matrix(np.array(A_ub)),b_ub=b_ub,bounds=(0,None),method='highs')
rep("   least signal (largest change of a chance) of any law with this table",(round(sol.fun,5) if sol.x is not None else sol.message,"Lean: more than 1/40"),sol.x is not None and sol.fun>1/40)
# three labs, published inequality, rebuilt
pts=list(itertools.product(range(3),(0,1),(0,1),(0,1),(0,1))); n3=len(pts)  # b,a0,a1,c0,c1
Q=np.array(pts); Ae=[];be=[]
def rw(y,f): r=np.zeros(3*n3); r[y*n3:(y+1)*n3]=f; return r
for y in range(3): Ae.append(rw(y,np.ones(n3))); be.append(1)
fs=[(Q[:,1+x]==0)*1. for x in(0,1)]+[(Q[:,3+z]==0)*1. for z in(0,1)]+[(Q[:,1+x]==0)*(Q[:,3+z]==0)*1. for x in(0,1) for z in(0,1)]
for y in(1,2):
    for f in fs: Ae.append(rw(y,f)-rw(0,f)); be.append(0)
A_=lambda a,x:(Q[:,1+x]==a)*1.; B_=lambda b:(Q[:,0]==b)*1.; C_=lambda c,z:(Q[:,3+z]==c)*1.
s3=(rw(0,-A_(0,0)-A_(0,1)-B_(0)+B_(1)+C_(0,0))+rw(1,-B_(0)-B_(1))+rw(0,A_(0,0)*B_(0)+A_(0,1)*B_(0)+A_(0,0)*B_(1)-A_(0,1)*B_(1))
 +rw(1,2*A_(0,0)*B_(0)+2*A_(0,0)*B_(1))+rw(2,2*A_(0,1)*B_(0)+A_(0,1)*B_(1))
 +rw(0,B_(0)*C_(0,0))-rw(1,B_(0)*C_(0,0))-rw(1,B_(1)*C_(0,0))-rw(2,B_(0)*C_(0,0))-rw(2,B_(1)*C_(0,0))-rw(0,B_(1)*C_(0,1))
 +rw(1,B_(0)*C_(0,1))+rw(1,B_(1)*C_(0,1))-rw(2,B_(0)*C_(0,1)))
m3=linprog(s3,A_eq=np.array(Ae),b_eq=be,bounds=(0,None),method='highs').fun
rep("three labs: published bound rebuilt by LP (quantum about -2.0003, published)",round(m3,9),abs(m3+2)<1e-7)
# stabiliser pairs: every table of single-qubit Pauli questions on a two-qubit stabiliser state is a mixture of definite answers
Y=np.array([[0,-1j],[1j,0]]); Pau=[np.eye(2),X+0j,Y,Z+0j]; bad=0; cnt=0
gens=[(i,j) for i in range(4) for j in range(4) if (i,j)!=(0,0)]; seen=set()
for g in gens:
    for h in gens:
        G=np.kron(Pau[g[0]],Pau[g[1]]);H=np.kron(Pau[h[0]],Pau[h[1]])
        if g==h or np.abs(G@H-H@G).max()>1e-9: continue
        for sg_,sh in itertools.product((1,-1),repeat=2):
            rho=(np.eye(4)+sg_*G)@(np.eye(4)+sh*H)/4
            t=np.round([[np.trace(rho @ np.kron(a,b)).real for b in Pau] for a in Pau],6); key=t.tobytes()
            if key in seen: continue
            seen.add(key); cnt+=1
            D=np.array([[ (1,)+a_ for a_ in itertools.product((1,-1),repeat=3)]])[0]
            cols=[np.outer(a_,b_).ravel() for a_ in D for b_ in D]
            res=linprog(np.zeros(64),A_eq=np.array(cols).T,b_eq=t.ravel(),bounds=(0,None),method='highs'); bad+=res.status!=0
rep("two-qubit stabiliser states whose Pauli tables are not classical",f"{bad} of {cnt}",bad==0 and cnt==60)
# --- the toy law -----------------------------------------------------------------
def tab(LA,LB,rule=None,qs=(0,),T=70):
    E=[[None]*2 for _ in(0,1)]
    for x,y in itertools.product((0,1),repeat=2):
        tot=[law1d.run(41,{20:('S',0),20-LA:('Q',x),20+LB:('Q',y)},{20:((b,qq),)[0]},T,rule=rule or (lambda s,t,y_:s[0]^(t&y_))) for b in(0,1) for qq in qs]
        E[x][y]=Fr(sum((-1)**(r[20-LA]^r[20+LB]) for r in tot),len(tot))
        assert sum(r[20+LB] for r in tot)*2==len(tot)
    return E
for LA,LB,want in ((3,12,4),(5,5,2)):
    E_=tab(LA,LB); rep(f"toy law, distances {LA},{LB}: S",qcompat.chsh(E_),qcompat.chsh(E_)==want)
Ec=tab(3,12,rule=lambda s,t,y:s[0]^(t&y&(s[1]==0)),qs=(0,1,2,3))
rep("toy law with a second hidden digit gives the negative control",([[str(v) for v in r] for r in Ec],"quantum test:",qcompat.correlators(Ec)[0]),Ec==[[1,1],[1,Fr(1,2)]] and qcompat.exact_reject(Ec) and not qcompat.correlators(Ec)[0])
def dist(static,noise_sets,read,T=90,n=41,**kw):
    c=Counter()
    for ns in noise_sets: c[tuple(law1d.run(n,static,ns,T,**kw).get(i) for i in read)]+=1
    return c
# second source on the same line of hidden noise (v1: noise copied, v2: noise marked as used)
for um in(False,True):
    res=[]
    for x in(0,1):
        st={10:('S',0),7:('Q',x),30:('Q',1),36:('S',26),34:('Q',0),38:('Q',0)}
        res.append(dist(st,[{10:(b,0),20:(b2,0)} if um else {10:(b,0)} for b in(0,1) for b2 in(0,1)],(30,38),used_mark=um))
    print("     second source on the same noise line, used mark",um,[dict(r) for r in res])
    rep("   signal" if not um else "   no signal", "",(res[0]!=res[1])==(not um))
# a complete pair of B's own as a detector of hidden messages; labels from K values
for K in(1,2,4):
    out=[]
    for x in(0,1):
        st={58:('S',0),47:('Q',x),61:('Q',0),67:('S',44),62:('Q',1),72:('Q',1)}
        cn=dist(st,[{58:(b,l),23:(b2,l2)} for b in(0,1) for b2 in(0,1) for l in range(K) for l2 in range(K)],(62,72),n=90)
        t=sum(cn.values()); out.append(Fr(sum(v for (r,s),v in cn.items() if r!=s),t))
    rep(f"own pair as detector, {K} labels: chance that its answers differ, x=0,1",[str(o) for o in out],out==[0,Fr(1,K)])
print("all as expected" if all(ok) else "PROBLEM")
