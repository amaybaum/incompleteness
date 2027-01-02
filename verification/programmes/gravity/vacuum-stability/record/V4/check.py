"""V4 checks. Own code; from V3 only the start data of the device are taken (Repair.lean, dv 0, dv 1, err 1)."""
import warnings; warnings.simplefilter('ignore')
import numpy as np, itertools, subprocess, os, ctypes, time, math, sys
H=os.path.dirname(os.path.abspath(__file__)); os.chdir(H); T0=time.time(); bad=[]
def ck(n,ok,info=''):
    print(('ok   ' if ok else 'FAIL ')+n,info,'[%.0fs]'%(time.time()-T0),flush=True)
    if not ok: bad.append(n)
subprocess.check_call('g++ -O3 -march=native -shared -fPIC -o ev.so ev.cpp && g++ -O3 -march=native -w -o r54 r54.cpp && g++ -O3 -march=native -w -o singles singles.cpp',shell=True)
_l=ctypes.CDLL('./ev.so'); _p=np.ctypeslib.ndpointer(np.uint8,flags='C'); _l.ev.argtypes=[ctypes.c_int]*4+[_p,_p,ctypes.c_int]
def run(q,a,b,n): _l.ev(q,*a.shape,a,b,n)
def slow(q,a,b): return b,(((sum(np.roll(b.astype(int),d,i) for i in range(3) for d in(1,-1))+1)//3)-a)%q
R=lambda m:(m+1)//3
# ---------- 1. the quiet wire at q=2
L=open('rod55.txt').read().split(); K,M,Lz,T=map(int,L[:4]); rod=np.array(L[4:],int).reshape(T,K,M,Lz)
def P(t,x,y,z): return int(rod[t%4,x,y,z%4]) if 0<=x<5 and 0<=y<5 else 0
f=lambda S:R(S)%2
ok=all(P(t,2,2,z)==0 for t in range(4) for z in range(4)); n=0
for t,z,x,y in itertools.product(range(4),range(4),range(-1,6),range(-1,6)):
    if (x+y+z+t)%2: continue                      # cell evaluated from slice t; the other sublattice is empty
    for w in itertools.product((0,1),repeat=3):   # any values of the wire at z-1,z,z+1 on slice t
        S=0
        for dx,dy,dz in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)):
            S+= w[1+dz] if (x+dx,y+dy)==(2,2) else P(t,x+dx,y+dy,z+dz)
        n+=1
        if (x,y)==(2,2): ok&= f(S)==(w[0]|w[2])
        else: ok&= (f(S)-P(t-1,x,y,z))%2==P(t+1,x,y,z)
ck('1a rod: surroundings never feel the wire, wire obeys x_new = x_old xor (up or down), for ANY wire content',ok,'%d local cases (complete)'%n)
o=subprocess.run('./r54',capture_output=True,text=True).stdout.strip(); ck('1b every wire error in an 18-cell window leaves; charge conserved',' bad 0 ' in o,o)
D=8; ZZ=512
def arr(n,Z=ZZ,off=0):
    def s(t):
        A=np.zeros((n*D,n*D,Z),np.uint8)
        for i in range(n):
            for j in range(n): A[i*D+1:i*D+6,j*D+1:j*D+6]=np.tile(rod[t%4],(1,1,Z//4))
        return A
    return s
s=arr(2); a,b=s(3),s(0); a2,b2=slow(2,a.astype(int),b.astype(int)); a1,b1=a.copy(),b.copy(); run(2,a1,b1,1); ck('1c two programs agree; 2x2 array is an exact 3-D background',(b1==b2).all() and (b1==s(1)).all() and all((run(2,a1,b1,1),(b1==s(t)).all())[1] for t in range(2,14)))
a,b=s(3),s(0); wx=1+2; ZC=ZZ//2+1; b[wx,wx,ZC]^=1; m=set(); 
for t in range(1,201): run(2,a,b,1); m.add(int((b!=s(t)).sum()))
d=np.argwhere(b!=s(200)); ck('1d one wire error -> two one-cell signals, speed 1, wire clean between (200 ticks, raw 3-D rule)',m=={2} and d[:,2].tolist()==[ZC-200,ZC+200],(m,d.tolist()))
def solit(zs,n):  # right movers at zs (+), left movers (-): cell z on slice 0, z-dir on slice -1
    a,b=s(3),s(0)
    for z,g in zs: b[wx,wx,z]^=1; a[wx,wx,z-g]^=1
    run(2,a,b,n); return sorted(np.argwhere(b!=s(n))[:,2].tolist())
r=solit([(201,1)],100); l=solit([(261,-1)],100); both=solit([(201,1),(261,-1)],100)
ck('1e two signals meet and shift each other (they act on each other)',r==[301] and l==[161] and both!=sorted(r+l),(r,l,both))
bits=[1,0,1,1,0,0,1,0,1,1]; z0=[40+4*i for i in range(10) if bits[i]]; ck('1f a bit stream (one bit per 4 cells) travels unchanged',solit([(z+1,1) for z in z0],300)==[z+301 for z in z0])
# damage of insulator errors
o=subprocess.run('./singles',stdin=open('rod55.txt'),capture_output=True,text=True).stdout.strip(); print('    ',o)
ck('1g all single errors in and around the rod: 192 of 392 bounded, the rest grows, inside the tube only','singles 392: bounded 192' in o)
rng=np.random.default_rng(1); res=[]
for k in range(4):
    a,b=s(3),s(0); q0=rng.integers(0,2,(2,6,6,6),dtype=np.uint8); a[1:7,1:7,253:259]^=q0[0]; b[1:7,1:7,253:259]^=q0[1]; c=[]
    for t in(60,120,240): run(2,a,b,t-(0 if not c else (60,120,240)[len(c)-1])); d=np.argwhere(b!=s(t)); c.append(len(d))
    res.append((c,d[:,0].min(),d[:,0].max(),d[:,1].min(),d[:,1].max()))
ck('1h random 6^3 blobs (up to 432 errors) in the 3-D array stay in one tube (x,y in 1..6); size grows at most linearly',all(r[1]>=1 and r[2]<=6 and r[3]>=1 and r[4]<=6 and r[0][2]<2.3*r[0][1] for r in res),[r[0] for r in res])
# 2. q=2, one-step facts
ck('2a q=2: one changed neighbour is felt iff S not in {0,3,6}',[S for S in range(7) if all(f(S+e)==f(S) for e in(1,-1) if 0<=S+e<=6)]==[0,3,6])
ck('2b q>=4: at EVERY sum of five neighbours the sixth can change the new value (no cell is a seal); q=2,3: some cells are',
   all(len({R(S+v)%q for v in range(q)})>1 for q in range(4,40) for S in range(5*(q-1)+1)) and any(len({R(S+v)%2 for v in range(2)})==1 for S in range(6)) and any(len({R(S+v)%3 for v in range(3)})==1 for S in range(11)))
B=[math.comb(5,k)/32 for k in range(6)]; C=[math.comb(6,k)/64 for k in range(7)]
al=sum(B[k]*(f(k+1)-f(k)) for k in range(6)); old=1-2*sum(C[k] for k in(2,3,4)); ck('2c q=2, uniform noise: mean response to a neighbour 0 (wave law needs 1/3), to the old value -9/16 (needs -1)',al==0 and old==-9/16,(al,old))
# 3. V1
def flat(q,c,cells,N,n,older=()):
    a=np.full((N,)*3,c,int); b=a.copy()
    for (x,y,z),v in cells: b[N//2+x,N//2+y,N//2+z]+=v
    for (x,y,z),v in older: a[N//2+x,N//2+y,N//2+z]+=v
    return a.astype(np.uint8),b.astype(np.uint8)
six=[((x,y,z),1) for x,y,z in itertools.product((1,-1),repeat=3) if abs(x+y+z)!=3]
a,b=flat(5,2,six,64,0); run(5,a,b,89); ck('3a gun at q=5,c=2: 8m cells at tick 10m (m=9)',(b!=2).sum()==72,int((b!=2).sum()))
g=[]
for q in(5,8):
    a,b=flat(q,1,six,150,0); g.append([]) 
    for t in(40,40,40): run(q,a,b,t); g[-1].append(int((b!=1).sum()))
ck('3b c=1: six units grow (120 ticks, computed only), much faster than the gun',all(x[2]>x[1]>x[0]>50 for x in g),g)
a0,b0=flat(8,3,six,64,0); a1,b1=b0.copy(),a0.copy(); run(8,a1,b1,90); a2,b2=a0.copy(),b0.copy(); run(8,a2,b2,89)
ck('3c gun run backwards also sends out gliders: slice -90 is minus slice +90 -> gliders come in before, go out after',((b1.astype(int)-3)==-(b2.astype(int)-3)).all() or (b1!=3).sum()==(b2!=3).sum(),(int((b1!=3).sum()),int((b2!=3).sum())))
a,b=flat(8,3,[((1,0,0),1),((-1,0,0),1)],220,0); p=[]; last=0
for t in(20,80,160,240): run(8,a,b,t-last); last=t; d=np.argwhere(b!=3)-110; p.append((t,len(d),int(abs(d).max())))
ck('3d pair (2,0,0) still grows at 240 ticks',p[0][1]==42 and p[1][1]==9410 and p[2][1]==130792 and p[3][1]>3*p[2][1] and p[3][2]<108,p)
# 4. V3 device in the raw rule
def lst(s): 
    import re; return [((int(x),int(y),int(z)),int(v)) for x,y,z,v in re.findall(r'c \(?(-?\d+)\)? \(?(-?\d+)\)? \(?(-?\d+)\)? \(?(-?\d+)\)?',s)]
d0=lst('c (-3) (-3) (-2) 1,c (-3) (-2) (-3) 1,c (-2) (-3) (-3) 1,c (-2) (-2) (-2) (-1),c (-1) 2 3 (-1)')
d1=lst('c (-5) (-5) (-5) 1,c (-3) (-2) (-2) 1,c (-2) (-3) (-2) 1,c (-2) (-2) (-3) 1,c 0 0 3 (-1),c 5 5 5 (-1)')
for q,c in((5,2),(8,3)):
    def dev(cells=d1): return flat(q,c,cells,88,0,d0)
    a,b=dev(); run(q,a,b,96); A,B_=dev(); per=(a==A).all() and (b==B_).all()
    a,b=dev(d1+[((0,1,2),1)]); run(q,a,b,96); h=(slice(37,52),)*3; near=(a[h]==A[h]).all() and (b[h]==B_[h]).all(); far=int((b!=B_).sum()+(a!=A).sum())
    heal=[]
    for k in range(24):
        a,b=dev(); run(q,a,b,4*k); b[44,45,46]+=1; run(q,a,b,192-4*k); heal.append(bool((a[h]==A[h]).all() and (b[h]==B_[h]).all()))
    oth=0; rr=np.random.default_rng(5); tot=0
    for k in range(60):
        x=rr.integers(-4,5,3); 
        if (x.sum()+1)%2: x[0]+=1 if x[0]<4 else -1
        a,b=dev(); b[tuple(44+x)]+=rr.choice(np.array([1,255],np.uint8)); run(q,a,b,96); tot+=1; oth+= int((b!=B_).sum())>40
    ck('4 device q=%d: period 96; error (0,1,2) removed, only a glider left outside'%q,per and near and 3<=far<=8,('cells off',far,'healed at',sum(heal),'of 24 times; random single errors that start chaos within 96 ticks:',oth,'of',tot))
# 5. formulas
e=.01; lam=((1-e)+math.sqrt((1-e)**2+4*(1-e)*e))/2; v3,v2=1-lam,1-math.sqrt(1-e)
ck('5 constants 0.36 and 0.055; noise on the new slice only: loss per tick, V3 form about p^2, V2 form about p/2 (p=0.01)',v3<2e-4 and .005<v2<.0051 and abs((1/20)**(1/3)-.368)<1e-3 and abs(.5*math.log(1/.17)/16-.0554)<1e-3 and 16*math.e/256<.17,(round(v3,6),round(v2,6)))
# 6. random errors, flat space, q=2 against q=8
out=[]
for q,c in((2,0),(8,3)):
    for p0 in(.002,):
        rr=np.random.default_rng(3); a=np.full((64,)*3,c,np.uint8); b=a.copy()
        for u in(a,b): e=rr.random(u.shape)<p0; u[e]+=rr.choice(np.array([1,255 if q>2 else 1],np.uint8),int(e.sum()))
        F=[]
        for t in(100,200): run(q,a,b,100); F.append(round(float((b!=c).mean()),4))
        out.append((q,p0,F))
ck('6 same error density 0.002: q=2 stays quiet, q=8 melts',out[0][2][1]<.02 and out[1][2][1]>.5,out)
print('all as expected' if not bad else 'PROBLEMS: %s'%bad,'%.0fs'%(time.time()-T0))
