"""re-verifies the computational claims of REPORT.md. Own numpy step for the key runs (second program); C++ for counts."""
import numpy as np, subprocess, os, sys, time, itertools
os.chdir(os.path.dirname(os.path.abspath(__file__))); T0=time.time(); bad=0
def ck(name,ok,info=''):
    global bad; bad+=not ok; print('%-6s %5.1fs %s %s'%('ok' if ok else 'WRONG',time.time()-T0,name,info),flush=True)
for f in('seeds','structs','cover','evt'):
    if not os.path.exists(f) or os.path.getmtime(f)<os.path.getmtime(f+'.cpp'): subprocess.check_call(['g++','-O3','-march=native','-o',f,f+'.cpp'])
from glib import glider,put,parse,cells
# ---- independent numpy version of the raw rule
def step(q,a,b): return b,(np.floor_divide(sum(np.roll(b,d,x) for x in range(3) for d in(1,-1))+1,3)-a)%q
def run(q,a,b,T):
    for _ in range(T): a,b=step(q,a,b)
    return a,b
def start(H,gl,rest):
    N=2*H+1;a=np.zeros((N,)*3,int);b=a.copy()
    for d,o,s in gl: put(glider(-1,d,o,s),a,H);put(glider(0,d,o,s),b,H)
    for c,v in rest.items(): (a if sum(c)&1 else b)[tuple(i+H for i in c)]+=v
    return a,b
def go(q,c,H,gl,rest,T):
    a,b=start(H,gl,rest);a,b=run(q,(a+c)%q,(b+c)%q,T);f=lambda u:cells((u-c+q//2)%q-q//2,H);return f(a),f(b)
# 1 glider
ok=True
for d in((1,1,1),(-1,1,-1)):
    for q,c in((5,2),(8,3),(12,9)):
        A,B=go(q,c,12,[(d,(0,0,0),1)],{},35); ok&=A==glider(34,d) and B==glider(35,d)
ck('glider: (5 ticks, shift (1,1,1), sign -), q=5,8,12',ok)
A,B=go(5,1,12,[((1,1,1),(0,0,0),1)],{},35); ck('  control: q=5, level 1 (value -1 needed) fails',A!=glider(34))
# 1b axial glider (found by SAT, box 3x3x3): 5 ticks, shift (0,0,1), same sign
G0={(0,0,0):-1,(0,1,1):-1,(0,2,0):-1,(1,0,1):1,(1,1,0):2,(1,2,1):1,(2,0,0):-1,(2,1,1):-1,(2,2,0):-1}
Gm={(0,0,1):1,(0,1,0):-1,(0,2,1):1,(1,0,0):1,(1,1,-1):1,(1,1,1):-1,(1,2,0):1,(2,0,1):1,(2,1,0):-1,(2,2,1):1}
H=30;ok=True
for q,c in((5,2),(8,3)):
    a=np.zeros((61,)*3,int);b=a.copy()
    for k,v in Gm.items():a[tuple(i+H for i in k)]=v
    for k,v in G0.items():b[tuple(i+H for i in k)]=v
    A,B=run(q,(a+c)%q,(b+c)%q,100);ok&=np.array_equal(A,np.roll(a,20,2)+c) and np.array_equal(B,np.roll(b,20,2)+c)
ck('second glider, along an axis: 5 ticks, shift (0,0,1); 100 ticks, q=5,8',ok)
a[H+1,H+1,H+1]=0;A,B=run(8,a+3,b+3,100);ck('  control: one glider cell left out: not a glider',not np.array_equal(B,np.roll(b,20,2)+3))
# 2 passive healing
S={(0,0,0):-1,(0,0,1):-1,(0,1,0):1}; e={(1,1,1):1}
A,B=go(8,3,20,[],{**S,**e},64); p=parse(A,B); r={c:(a or b) for x in p if x[0]=='O' for c,a,b in x[1]}
ck('passive healing: 3 resting cells + one wrong cell -> 3 cells + one glider',r==S and sum(x[0]=='G' for x in p)==1 and len(p)==2,p[0])
A,B=go(8,3,12,[],S,64);A2,B2=go(8,3,12,[],e,64); ck('  control: 3 cells alone, wrong cell alone: nothing leaves',len(A)+len(B)==3 and len(A2)+len(B2)==1)
o=subprocess.run(['./seeds','1','4','64','60'],capture_output=True,text=True); ck('seeds up to 4 cells: 0,0,0,880 send something away',[int(l.split()[-1]) for l in o.stderr.splitlines()]==[0,0,0,880])
o=subprocess.run(['./structs','1','3','2','1'],capture_output=True,text=True).stderr.splitlines(); h=[int(l.split('healed ')[1].split()[0]) for l in o]; ck('one-cell errors healed passively by resting clusters of 1,2,3 cells: 0,0,26',h==[0,0,26],o[2][:110])
# 3 catalyst
Sx={(1,2,2):-1,(2,2,0):-1};ex={(2,1,1):1};g=[((1,1,1),(-6,-9,-8),-1)]
P1=parse(*go(8,3,24,g,{**Sx,**ex},100));P0=parse(*go(8,3,24,g,Sx,100))
ck('one passing glider removes the wrong cell; same glider leaves the clean pair alone and leaves identically',set(P0)<set(P1) and len(P1)==3 and [x[0] for x in P1]==['G','G','O'])
a,b=start(24,g,{**Sx,**ex});a,b=run(8,a+3,b+3,100);ra,rb=run(8,b,a,100);x,y=start(24,g,{**Sx,**ex}); ck('  read backwards: two gliders in, pair + one written cell + one glider out',np.array_equal(ra,y+3) and np.array_equal(rb,x+3))
W0={(1,1,0):-1,(1,2,0):1};W1={(2,1,-1):-1,(2,1,0):1}
for k in(0,4):
    p=parse(*go(8,3,26,[((1,1,1),(-5-k,-5-k,-7-k),-1)],W0,100)); r={c:(a or b) for x in p if x[0]=='O' for c,a,b in x[1]}; ck('write: one glider moves a resting pair and flies on (launch distance +%d)'%k,r==W1 and [x[:2] for x in p if x[0]=='G']==[('G',(1,1,1))])
# 4 clock and device
from bounce import run as brun
ck('glider bouncing between two one-cell mirrors: periods 10D-4',all(brun({(0,0,0):-1,(-D,)*3:(1 if D//2%2 else -1)},[((1,1,1),(-7,)*3,1)],10*D-4)==('period',10*D-4,1) for D in(10,12,14,20)))
ck('  control: mirror of the other sign: melts',brun({(0,0,0):-1,(-10,)*3:-1},[((1,1,1),(-7,)*3,1)],300)[0]=='melt')
from dev import state,MOT,ERR; H=22
def dv(mot,glid=True,T=96,q=8,c=3,extra=None,D=10):
    a,b=state(D,1,[(mot,-6)],H,2*H+1,glid); a0,b0=a.copy(),b.copy()
    if extra: b[tuple(i+H for i in extra[0])]+=extra[1]
    A,B=run(q,(a+c)%q,(b+c)%q,T); return a0+c,b0+c,A,B
a0,b0,A,B=dv(MOT); ck('device D=10: exact period 96',np.array_equal(a0,A) and np.array_equal(b0,B))
i=(slice(H-8,H+9),)*3
for q,c in((5,2),(8,3)):
    a0,b0,A,B=dv(MOT,extra=((0,1,2),1),q=q,c=c); d=np.count_nonzero(a0!=A)+np.count_nonzero(b0!=B); ck('  wrong cell removed within one period, one glider away, q=%d'%q,np.array_equal(a0[i],A[i]) and np.array_equal(b0[i],B[i]) and d==7)
a0,b0,A,B=dv(MOT,extra=((0,1,2),1),glid=False); ck('  control: without the glider the wrong cell stays',np.count_nonzero(a0!=A)+np.count_nonzero(b0!=B)==1)
a0,b0,A,B=dv([],extra=((0,1,2),1)); ck('  control: without the resting pair everything melts',np.count_nonzero(a0!=A)>50)
from words import word
ck('errors in rounds 1 and 3 only: all resets exact, outgoing gliders are the log',(lambda r:r[0]==[True]*3 and [x[2] for x in r[1]]==[0,8])(word((1,0,1),5,2)))
from emit import emit
o=subprocess.run(['./cover','96','1','4','17','2'],input=emit(10,[(MOT,-6)]),capture_output=True,text=True).stdout; ck('one-cell errors near the device, all phases mod 4',o.strip()=='sites 420 cases 9936 healed 13 harmless 1302 changed 262 fatal 8359',o.strip())
o=subprocess.run(['./evt','2','3','22'],capture_output=True,text=True); n0=o.stdout.count('V ')
# 5 sheet-wide repair with two pulses (axial reduction) and one-cell error on a pulse line (full 3-D)
import line; ck('sheet-wide error: two fixed pulses bring an oscillator displaced by 4 layers home; correct one unchanged',line.two())
ck('one-cell error on a pulse line is carried 4 layers to the source (3-D); wrong phase melts',line.local())
# 6 q=2 wire
import wire2; r=[(len(wire2.go([(1,0,0,w)],100)[-1][3]) , wire2.go([(1,0,0,w)],100)[-1][1:3]) for w in range(4)]; r0=[wire2.go([(0,0,0,w)],100)[-1][1] for w in range(4)]
ck('q=2 wire: 4 of 8 one-cell errors split into two one-cell signals and leave, 4 do not',all(x[1][0]==2 and x[1][1][0]<=-90 and x[1][1][1]>=90 for x in r) and all(n>10 for n in r0))
# 7 entropy bounds on a small ring, exact enumeration
import small; ck('flux bound and noise contraction on a ring of 5 sites, q=3, random laws',small.test())
print('all as expected' if not bad else '%d WRONG'%bad)
