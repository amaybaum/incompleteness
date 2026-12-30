"""Re-verifies the computational claims of REPORT.md. python3 + numpy + g++. `--lean` also runs the Lean files."""
import subprocess,sys,time,itertools,os
from fractions import Fraction as Fr
import numpy as np
os.chdir(os.path.dirname(os.path.abspath(__file__))); t0=time.time()
def need(ok,msg):
    if not ok: raise SystemExit('FAILED: '+msg)
    print('ok  %5.1fs  %s'%(time.time()-t0,msg),flush=True)
sh=lambda *a:subprocess.run(a,capture_output=True,text=True).stdout
for p,f in(('exact1','exact1.cpp'),('exact3','exact3.cpp'),('raw3d','raw3d.cpp')):
    subprocess.run(['g++','-O3','-march=native']+(['-ffast-math'] if p=='exact3' else [])+['-o',p,f],check=True)
R=lambda m:(m+1)//3

# A. one site, memory of the older record
I1=[1615324,2054692,2054692,11052508]
def table(q,d,how):
    if how==1: J=np.array([[float(x) for x in l.split()] for l in sh('./exact1',str(q),str(d),'p').split('\n')[1:q+1]]).reshape(q,q,q)
    else:
        J=np.zeros((q,q,q))
        for a,l in enumerate(sh('./exact3',str(q)).strip().split('\n')):
            m=np.array([float(x) for x in l.split()]).reshape(q,q); J[a]=m; J[q-1-a]=m[::-1,::-1]
    return J                      # J[a][older][next] = P(older,next | present a)
def stats(J):
    q=len(J); mx=mean=cmi=0
    for a in range(q):
        pc=J[a].sum(1); C=J[a]/pc[:,None]; py=J[a].sum(0)
        mx=max(mx,max(.5*abs(C[i]-C[j]).sum() for i in range(q) for j in range(q)))
        mean+=(pc*.5*abs(C-py).sum(1)).sum()/q; cmi+=(J[a]*np.log2(np.maximum(C,1e-300)/py)).sum()/q
    return mx,mean,cmi
T1=table(2,3,1)*2**24
i1=[int(round(x)) for x in T1[0].ravel()]; print(i1)
need(abs(T1-np.round(T1)).max()<1e-6 and sum(i1)==2**24 and i1==I1,'q=2, d=3: exact counts of 2^24 for (older,next) = 00,01,10,11 given present 0: '+str(i1))
for q in(2,3,4): need(abs(table(q,3,1)-table(q,3,2)).max()<1e-10,f'd=3 q={q}: two independent evaluations agree')
exp={(1,2):(1,.1875,.40564),(2,2):(.38977,.09204,.06805),(3,2):(.28338,.09686,.05194),(3,3):(.22781,.06482,.02890),(3,4):(.16974,.05696,.01742),(3,5):(.19848,.06015,.01837),(3,6):(.21129,.05870,.01724),(3,7):(.20590,.05877,.01712)}
for (d,q),e in exp.items():
    s=stats(table(q,d,1 if d<3 or q<5 else 2)); need(all(abs(x-y)<2e-5 for x,y in zip(s,e)),f'one site d={d} q={q}: max TV %.4f, mean TV %.4f, conditional information %.4f bit'%s)
# brute force d=1: enumerate slices 0,1 -> x(-1), x(1), x(3)
def brute1(q):
    J=np.zeros((q,)*3)
    for l,r,ll,rr,a in itertools.product(range(q),repeat=5):
        old=(R(l+r)-a)%q; l2=(R(ll+a)-l)%q; r2=(R(rr+a)-r)%q; J[a,old,(R(l2+r2)-a)%q]+=1
    return J/q**4
need(all(abs(brute1(q)-table(q,1,1)).max()<1e-12 for q in(2,3,4,5)),'d=1: plain enumeration of the rule agrees (q=2..5)')

# B. cube 2x2x2, q=2
import cube
A=cube.laws([1,0,0,0],[0,0,0,0]);B=cube.laws([0,1,1,1],[0,0,0,0])
tv=[Fr(int(abs(x-y).sum()),2*N) for x,y,N in zip(A,B,(8**4,8**8,2**48))]
need(tv==[0,0,Fr(18336854655,2**35)],'cube, q=2, d=3: total variation after 1,2,3 steps = 0, 0, %.6f'%float(tv[2]))
import cubemc
m=cubemc.tvs(False,40000,1);l=cubemc.tvs(True,40000,1)
need(abs(m[2]-float(tv[2]))<.03 and m[0]<.02 and l[2]<.06,f'cube, plain Monte Carlo of the rule: rounded {m}, linear {l} (sampling noise about .03)')

# C. q=6: erased parity
bal=all(sorted([R(i+s)%2 for s in range(6)])==[0,0,0,1,1,1] for i in range(40)); need(bal,'q=6: parity of R(i+s) is balanced over s=0..5 for every i')
h=[(-1)**R(s) for s in range(6)]; c=[sum(h[s]*h[(w-s)%6] for s in range(6)) for w in range(6)]; need(c==[6,2,-2,-6,-2,2],'q=6: overlap table c(W)')
n=0
for x in itertools.product(range(6),repeat=5):
    l,r,ll,rr,a=x; old=(R(l+r)-a)%6; l2=(R(ll+a)-l)%6; r2=(R(rr+a)-r)%6; n+=(-1)**(old+(R(l2+r2)-a)%6)
need(Fr(n,6**5)==Fr(-35,162),'q=6 d=1: correlation of the erased parity two steps later = -35/162 (enumeration)')
import erase3
tot=[0]*6
for a in(0,1,2): tot=[u+2*v for u,v in zip(tot,erase3.count3(6,a))]
num=sum(x*y for x,y in zip(tot,[3,1,-1,-3,-1,1])); need(sum(tot)==6**19 and num==-330530544,'q=6 d=3: correlation = -330530544/(3*6^19) = %.3e, not zero'%(num/3/6**19))

# D. the return device
import full
from itertools import product
a2,b2,_=full.setup(); a2,b2=a2[1],b2[1]; bc=full.b2control(); need((a2,b2)==(14690,14768),'device: supply lags')
def go(b,b2,**k):
    ser,sn,z,hh=full.device(b,a2,b2,snap=(full.t1,full.t2,full.t2+full.T),site=(72,),Z0=5100,**k)
    return [hh[u+660,72] for u in(0,full.t1,full.t2)],[full.restored(sn,z,u) for u in(full.t1,full.t2,full.t2+full.T)]
W=list(product((1,0),repeat=3))
need(all(go(b,b2)==([b[0],b[1]&b[0],b[2]],[True]*3) for b in W),'device, axial: readings b0, b1 AND b0, b2 and three exact resets for all 8 words')
r={b:go(b,bc,mirror=False) for b in W}; need(all(r[b][0][1]==1 for b in W),'control without mirror: second reading 1 for every word (no dependence on b0)')
for ret in(1,0): need(all(go(b,bc,mirror=False,ret=ret)==([b[0],b[1]&ret,b[2]],[True]*3) for b in W),f'control, mirror replaced by a fixed pulse {ret}: second reading b1 AND {ret}')
need(all(go(b,b2,mpos=full.Z+2)[0][1]==1 for b in W),'control, mirror moved by two layers: no dependence on b0')
import run3d
ok=True
for i in range(0,8,2):
    r=run3d.run3(W[i],W[i+1],a2,b2,Z0=5100)
    for k,w in((0,W[i]),(2,W[i+1])):
        ok&=[x[1][k]-3 for x in r if x[0] in(660,full.t1+660,full.t2+660)]==[w[0],w[0]&w[1],w[2]]
    ok&=all(x[2]==1 for x in r if x[0] in(full.t1,full.t2,full.t2+full.T))
need(ok,'device, full six-neighbour rule on 4 x 4 x 10201 sites, 16112 ticks: same readings and resets, 8 words')
if '--lean' in sys.argv:
    L=os.environ.get('LEAN','lean')   # Lean 4 with Mathlib on LEAN_PATH
    for c in([L,'Return.lean'],[L,'Trade.lean']):
        p=subprocess.run(c,capture_output=True,text=True); need(p.returncode==0 and 'sorry' not in p.stdout+p.stderr,'Lean: '+os.path.basename(c[-1]))
print('all as expected')
