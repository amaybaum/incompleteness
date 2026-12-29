import sys; from move import *
A=Lw.contents(); rg=np.random.default_rng(5); r=random.Random(5)
def rank(M):
    M=np.array(M,dtype=int)%3; rr=0
    for c in range(M.shape[1]):
        i=np.nonzero(M[rr:,c])[0]
        if not len(i): continue
        i=i[0]+rr; M[[rr,i]]=M[[i,rr]]; M[rr]=M[rr]*M[rr,c]%3
        f=M[:,c].copy(); f[rr]=0; M=(M-np.outer(f,M[rr]))%3; rr+=1
        if rr==len(M): break
    return rr
NV=1+10+260
class Lin:           # digits as value + linear form in the unknown start digits
    def __init__(s): s.k=11
    def __call__(s): v=np.zeros(NV,np.int8); v[0]=r.randrange(3); v[s.k]=1; s.k+=1; return v
def con():
    z=A[r.randrange(729)]; C=np.zeros((10,NV),np.int8)
    for i in range(10): C[i,0]=z[i]; C[i,1+i]=1
    return C
e=np.eye(NV,dtype=int); S=[sum(G[k][j][0]*e[2+2*j]-G[k][j][1]*e[1+2*j] for j in range(5)) for k in range(4)]; XP=[sum(e[1+2*j] for j in range(5)),sum(e[2+2*j] for j in range(5))]
def learned(w,t=None):
    K=S+[np.r_[0,f[2][1:]].astype(int) for f in w.facts if t is None or f[0]<=t]
    return 2-(rank(K+XP)-rank(K))
one=lambda B:(lambda: rg.integers(0,3,B).astype(np.int8))
SH1=[(1,0),(0,1),(2,1),(1,1),(2,2),(0,2),(1,2),(2,0)]
w=sys.argv[1] if sys.argv[0].endswith("tn.py") else ""
if w=='4':
    for M in (4,):
        bf=[];af=[]
        for _ in range(12):
            W=World(build(M,Lin(),con(),[(P0+r.randrange(P0),r.randrange(5))+r.choice(SH1)]),NV,lin=True)
            for _ in range(P0*M+5): W.step()
            bf.append(learned(W))
            for _ in range(25): W.step()
            af.append(learned(W))
        print('limit in the run: digits of the record that are facts, before / after the late question:',bf,af)
    tot=[];B=27
    for M in (12,14,16,20,30):          # supply for 10 cycles only
        bad=n=0
        for k in range(12):
            t=12;D=[]
            while t<P0*(M-2): D.append((t,r.randrange(5))+r.choice(SH1)); t+=62+r.randint(0,40)
            C=A[rg.integers(0,729,B)].T; W=World(build(M,one(B),C,D,fresh=10),B)
            for _ in range(END(M)): W.step()
            bad+=(~late_ok(W,C)[0]).sum(); n+=B
        tot.append((M,round(bad/n,2)))
    print('CONTROL supply stops after cycle 10, question after M cycles: (M, share wrong)',tot)
    L=[]
    for _ in range(8):
        W=World(build(7,Lin(),con(),[(40,1,1,0),(120,3,2,1),(190,0,1,1)],fresh=3),NV,lin=True)
        for _ in range(END(7)): W.step()
        L.append(learned(W))
    print('  digits of the record that are facts then (7 cycles, supply for 3, after the question):',L)
if w=='5':
    for T in (None,1,2,3):     # repair tokens: 8 tokens on a ring of 32 = one period
        B=27;res=[]
        for M in (3,4,5,6,7,8):
            bad=n=0
            for k in range(10):
                t=P0+12;D=[]           # first shift in the 2nd cycle
                while t<P0*(M-2)+31: D.append((t,r.randrange(5))+r.choice(SH1)); t+=62+r.randint(0,40)
                C=A[rg.integers(0,729,B)].T; W=World(build(M,one(B),C,D,tokring=True),B,T=T,ringy=P0,ringx=[6])
                for _ in range(END(M)): W.step()
                bad+=(~late_ok(W,C)[0]).sum(); n+=B
            res.append((M,round(bad/n,2)))
        W=World(build(7,Lin(),con(),[(P0+12,1,1,0)],tokring=True),NV,T=T,lin=True,ringy=P0,ringx=[6]); 
        for _ in range(END(7)): W.step()
        print('M5 repair tokens on a ring, count','unlimited' if T is None else 'mod %d'%T,': (cycles, share wrong)',res,' record digits as facts after 7 cycles + question:',learned(W),flush=True)
if w=='6':
    # question tokens on rings (columns 0..4), one questioner per period, its digit read by fresh tokens
    def ask_ring(T,passes,seed):
        r.seed(seed); L=Lin(); C=con(); Wp=[(0,j,(j,0),(0,0),0,[0*C[0],C[2*j],C[2*j+1]]) for j in range(5)]
        for j in range(5): Wp.append((1,0,(j,18),(0,-1),0,[L()]))
        for m in range(passes):
            t=P0*m+10; Wp.append((0,20,(-t,0),(1,0),0,[0*C[0],L(),L()])); Wp.append((1,0,(-3,t-3),(0,-1),0,[L()]))
        W=World(Wp,NV,T=T,lin=True,ringy=P0,ringx=[0,1,2,3,4]); out=[]
        for m in range(passes):
            for _ in range(P0): W.step()
            out.append(learned(W))
        return out
    for T in (None,1,2,3,4):
        o=[ask_ring(T,10,k) for k in range(20)]; print('M5 question tokens on rings, count','unlimited' if T is None else 'mod %d'%T,': most record digits as facts after pass 1..10:',[max(x[i] for x in o) for i in range(10)],flush=True)
