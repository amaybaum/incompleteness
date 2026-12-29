# lattice version on my own ri1 mover: tokens = loose particles with k!=None; undo by back()
from ri1 import *
import random
class R(W):
    def contact(s,rev=False):
        at={}
        for i,z in enumerate(s.z): at.setdefault(z,[]).append(i)
        for z,g in at.items():
            if len(g)!=2 or s.f[g[0]]==g[1] or s.f[g[1]]==g[0]: continue
            a,b=g
            if s.k[a] is not None and s.k[b] is not None: continue
            if s.k[a] is not None or s.k[b] is not None:
                m,t=(b,a) if s.k[a] is not None else (a,b)
                if rev: s.k[t]-=1
                if s.k[t]==0: s.s[m],s.s[t]=s.s[t],s.s[m];s.full[m]^=1
                if not rev: s.k[t]+=1
                continue
            sl=[]
            for i in g:
                if s.b[i] is not None: sl.append(((s.r,i),(s.l,s.b[i])))
                elif s.f[i] is not None: sl.append(((s.r,s.f[i]),(s.l,i)) if len(at[s.z[s.f[i]]])==1 else None)
                else: sl.append(((s.r,i),(s.l,i)))
            fl=[s.full[i] for i in g];push=True
            if fl[0]!=fl[1]:
                X,Y=(a,b) if fl[0] else (b,a)
                if s.x[Y]: s.x[X],s.s[X]=s.s[X],s.x[X]
            elif not fl[0]: push=s.x[a]==1==s.x[b]
            if None in sl or not push: continue
            u=[[p[0][p[1]][d]+q[0][q[1]][d] for d in(0,1)] for p,q in sl];D=[u[1][d]-u[0][d] for d in(0,1)]
            if any(v%2 for v in D): continue
            new=[(ar,i,tuple(ar[i][d]+sg*D[d]//2 for d in(0,1))) for pr,sg in zip(sl,(1,-1)) for ar,i in pr]
            if all(abs(v)<=2 for n in new for v in n[2]):
                for ar,i,v in new: ar[i]=v
    def back(s): s.unmove();s.contact(True)
Q=random.Random(2);bad=E=0;act=meet=neg=0
for run in range(400):
    w=R();w.k=[];w.full=[];v=lambda:(Q.randint(-2,2),Q.randint(-2,2));bit=lambda:Q.randint(0,1)
    for i in range(12):
        w.add((Q.randint(0,4),Q.randint(0,4)),v(),v() if bit() else None,bit(),bit());tok=i<5;w.k.append(Q.randint(-3,2) if tok else None);w.full.append(0 if tok else bit())
    for y in(0,3):
        l0,r1=v(),v();a=w.add((0,y),v(),l0,bit(),bit());b=w.add((5+l0[0]-r1[0],y+l0[1]-r1[1]),r1,v(),bit(),bit());w.k+=[None]*2;w.full+=[bit(),bit()];w.bond(a,b)
    st=lambda:(w.st(),tuple(w.k),tuple(w.full));s0=st();e=(w.E(),w.P())
    for t in range(15):
        k=w.k[:];f=w.full[:];w.step();E+=(w.E(),w.P())!=e;meet+=k!=w.k;act+=f!=w.full
    for t in range(15): w.back()
    bad+=st()!=s0
print("400 crowds of 16 (counts -3..2 at the start), 15 steps and back: not undone",bad,"energy/momentum faults",E,"| steps with a count rising",meet,"with an exchange",act)
