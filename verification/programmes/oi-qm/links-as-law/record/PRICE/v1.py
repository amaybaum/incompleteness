import numpy as np, itertools, math
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]])
S=[I,X,Z,Y]; nm="1xpy"
P2=[np.kron(a,b) for a in S for b in S]; lab=[a+b for a in nm for b in nm]
def vec(M): return np.array([np.trace(Q @ M).real/4 for Q in P2])   # coefficients
com=[[np.allclose(a @ b,b @ a) for b in P2] for a in P2]
E=np.eye(4)
def plans(ps):
    out={}
    for i in range(1,16):
        if lab[i] not in ps: continue
        opts=[]
        for s in (1,-1):
            pr=(E+s*P2[i])/2; o=[]
            for q in range(16):
                if com[i][q] and (q==0 or lab[q] in ps):
                    for t in (1,-1): o.append(t*(pr @ P2[q]))
            opts.append(o)
        for a in opts[0]:
            for b in opts[1]:
                v=np.rint(4*vec(a+b)).astype(int); out[tuple(v)]=1
    return np.array(sorted(out))
allq=set(lab); PL=plans(allq); print("distinct plans, two cells a side:",len(PL))
def pair(sx,sz): return (np.kron(I,I)+sx*np.kron(X,X)+sz*np.kron(Z,Z)-sx*sz*np.kron(Y,Y).real)/4
def corr(k):
    # cell order A1 A2 B1 B2 ; matrix T[P,Q]=<P_A Q_B>, product over the two pairs or blanks
    e=pair(1,1); T1=np.array([[np.trace(e @ np.kron(a,b)).real for b in S] for a in S])
    b0=np.diag([1,0]); w=np.array([np.trace(b0 @ a).real for a in S]); T0=np.outer(w,w)
    return np.rint(np.kron(T1,T1 if k==2 else T0)).astype(int)
def smax(A,B,T):
    C=A @ T @ B.T   # in 1/16
    best=-99
    for a in range(len(A)):
        s=(C[a]+C).max(1)+(C[a]-C).max(1); m=s.max()
        if m>best: best=m;arg=(a,int(s.argmax()))
    return best/16,arg
print("two pairs: max S",smax(PL,PL,corr(2))[0]); print("one pair and blank cells:",smax(PL,PL,corr(1))[0])
single=np.array([t*4*np.eye(16,dtype=int)[i] for i in range(16) for t in (1,-1)])
print("no decisions, two pairs:",smax(single,single,corr(2))[0])
# questions of single cells only (no joint questions), decisions allowed
loc={l for l in lab if '1' in l}; PLl=plans(loc); print("decisions, but no joint question:",len(PLl),smax(PLl,PLl,corr(2))[0], "; joint only on one side",smax(PLl,PL,corr(2))[0])
# the plan of the report, by explicit state vector and stepwise measuring
def plan(first,plus,minus,sp=1,sm=1): 
    F=P2[lab.index(first)];return (E+F)/2 @ P2[lab.index(plus)]*sp+(E-F)/2 @ P2[lab.index(minus)]*sm
psi=np.zeros(16);  # A1A2B1B2, pairs (A1,B1),(A2,B2)
for a in range(2):
    for b in range(2): psi[a*8+b*4+a*2+b]=.5
A0=plan("1x","x1","p1");A1=plan("1p","x1","p1");B0=A0;B1=plan("yy","xp","xx",-1,1)
ex=lambda A,B:(psi @ np.kron(A,B) @ psi).real
v=[ex(A0,B0),ex(A0,B1),ex(A1,B0),ex(A1,B1)];print("report's plan",np.round(v,4),"best sign choice S",max(sum(v)-2*t for t in v))
for M in (A0,A1,B1): assert np.allclose(M @ M,E) and np.allclose(M,M.conj().T)
# eigen: quantum best with these very observables
