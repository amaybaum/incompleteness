# O3 check, < 60 s: everything on the raw 3-D rule (raw.cpp, own code); expectations written down before the run
import os,sys,time,subprocess
os.chdir(os.path.dirname(os.path.abspath(__file__)))
if not os.path.exists('raw.so'):subprocess.check_call('g++ -O3 -march=native -shared -fPIC raw.cpp -o raw.so',shell=True)
from w import *
import extra,single,costs,fires,late2
from late import gate
t0=time.time();bad=[]
def ck(n,ok,*i):print('ok  ' if ok else 'BAD ',n,*i,flush=True);bad.extend([] if ok else [n])
# raw rule against numpy
rng=np.random.default_rng(1);w=W(6,8,1,(0,0,0))
for A in(w.P,w.C):A[:]=rng.integers(0,2**63,A.shape,dtype=np.uint64)
un=lambda A:np.array([[[int(A[i,j,0])>>z&1 for z in range(64)] for j in range(8)] for i in range(6)])
p,c=un(w.P),un(w.C)
for q in range(9):p,c=c,((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
w.run(9);ck('bit-parallel rule = numpy rule',(un(w.P)==p).all() and (un(w.C)==c).all())
# chain, undisturbed
ok=True
for b in(0,1):
    w=world(b,6)
    for j in range(1,7):cc,r,T=carrier(j);ok&=w.run(T-w.t).has(cc,r)==bool(b)
ck('own rebuild of the voting chain: right after 6 periods, both bits, nine signals per period',ok and len(FRESH)==9)
# recount
r=np.load('scan_8.npz')['r'].astype(int);x,y,dz,tk=r[:,:4].T
h=lambda a,e,tol:a[:,2*e+tol].astype(bool)|a[:,6+2*e+tol].astype(bool)
C=h(r[:,4:16],1,0);B=h(r[:,17:29],1,0);k=(x>=-3)&(x<=2)&(y>=-7)&(y<=3)
ck('K3 box, complete count: chain 35.7 %, bare 3.7 %',(k.sum(),(C&k).sum(),(B&k).sum())==(14586,5205,546),k.sum(),(C&k).sum(),(B&k).sum())
R=__import__('table').scan40();D=abs(R[:,2]);C4=h(R[:,4:16],1,0);B4=h(R[:,17:29],1,0)
ck('wide window: harmful cells per tick, chain/bare, for |height| <= 8, 24, 40',[(int((C4&(D<=q)).sum()),int((B4&(D<=q)).sum())) for q in(8,24,40)]==[(8431,546),(19912,1586),(28046,2626)])
# replay a random part of the stored scan
KK=dict(NX=12,NY=32,NW=8,o=(7,28,130));K2=dict(NX=12,NY=20,NW=8,o=(5,10,130));c0,r0,T0=carrier(2);ends=[carrier(j) for j in(3,4,5)];ok=True
for i in rng.integers(0,len(R),2500):
    X,Y,Z,t=R[i,:4];e=[]
    for b in(0,1):
        w=S0[b].copy() if 'S0' in globals() else None
        if w is None:
            S0=[world(q,5,**KK).run(T0) for q in(0,1)];w=S0[b].copy()
        w.run(int(t));w.flip((c0[0]+int(X),c0[1]+int(Y),r0+T0+int(t)+int(Z)))
        for cc,rr,T in ends:e.append(w.run(T-w.t).has(cc,rr)!=bool(b))
    ok&=e==[bool(v) for v in R[i,[4,6,8,10,12,14]]]
ck('2500 random rows of the stored scan replayed',ok)
# smallest message
a,b,cm,same=single.common()
ck('one flip each: "no mover" and "mover" become the same world (18 such worlds), never with equal ticks',len(cm)==18 and not same,cm[0])
d=single.dist();ck('worlds of bit 0 and bit 1 differ in 2 cells at ticks 0-4, 8 after copying',d[:5]==[2]*5 and d[7]==8)
f=extra.fooled();ck('chain, ticks 16-18 and 25-29 of a period: one flip on each side gives the same (wrong for bit 0) carrier in all later periods',all(all(u for q in f[t] for u in q) for t in(16,17,18,25,26,27,28,29)))
ck('own-column flips that spoil a mover on its way of T ticks: T(T+1)/2',all(extra.path(T)==T*(T+1)//2 for T in(4,8,12,20)))
# gate with a late arm
q=late2.full(6);ck('vote with all four present, one arm late by 2: right and on time; early by 2 or late by 4 can fail (control)',all(q[a,2][0] and q[a,2][1:]==(8,True) for a in'abcd') and not q['a',-2][0] and not q['c',4][0])
ck('copy gate: signal late by s, copies late by s',all(v==(True,True,6) for v in late2.copyg(12).values()))
ck('one own-column flip: delay 0 or 2',late2.onearm()=={0,2})
# supply
s=costs.main(lambda *a:0);mis=[n for n in s if 'x' in s[n]['missing'][1][0]];l2=[n for n in s if 'x' in s[n]['shift +2'][1][0]]
ck('one signal of period 2 missing: 8 of 9 fatal for bit 1; late by 2: 6 of 9; bit 0 never affected',len(mis)==8 and len(l2)==6 and all('x' not in v[0][0] for n in s for v in s[n].values()),mis,l2)
rb=costs.rubbish(6);ck('left over after 6 periods: bit 0 54 movers, bit 1 202',[sum(a.values())+sum(b.values()) for a,b in(rb[0],rb[1])]==[54,202])
fr=fires.fires(1)
ck('gate columns firing in period 4: 7, of which 4 designed',len({(X,Y) for t,X,Y,z in fr if 82<=t<=104})==7,len({(X,Y) for t,X,Y,z in fr if 82<=t<=104}))
tf=extra.two_flips();ck('checksum fails for two flips in the own column',tf is not None,tf)
# three voters
cnt={}
for inp in((1,1,0,1),(1,0,0,1)):
    b0=W(20,12,4,(3,6,100))
    for v in range(3):
        for i,((X,Y),dd) in enumerate([((1,0),1),((-1,0),1),((0,1),-1),((0,-1),-1)]):
            if inp[i]:b0.mover((X+5*v,Y),-dd*10,dd)
    for t in range(0,20,3):
        b=b0.copy().run(t)
        for X in range(-2,13):
            for Y in range(-3,4):
                for z in range(-16,17):
                    if (X+Y+z+t)%2==0:
                        w=b.copy();w.flip((X,Y,z));w.run(60-t);n=sum(w.has((5*v,-1),-12)!=(sum(inp[:3])>=2) for v in range(3));cnt[n]=cnt.get(n,0)+1
ck('three voters in separate prisms: a single flip spoils at most one output',set(cnt)=={0,1},cnt)
import supply
q=[supply.lost(3,m,60) for m in('turn+','hop2-')];ck('wrong cells in front of a fresh signal on its way: T(T+1)/2 of them, most of them lose bit 1',all(b==a*(a+1)//2 and f>.8 for a,b,f in q),q)
print('time %.0f s'%(time.time()-t0));print('all as expected' if not bad else 'FAILED '+str(bad))
