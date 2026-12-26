# control example: contact gas, species A (speed 1 along x), B (speed 2 along y), energy 1 each,
# contact A+ A- <-> B+ B- (alone in the cell) ONLY IF K even; register K, second-order rule.
import random
from collections import defaultdict
V={'A+':(1,0),'A-':(-1,0),'B+':(0,2),'B-':(0,-2)}
def patt(c,x,y):   # integer, |.|<=1, (Sx-S2y) patt = delta_0 ; wedge
    if y%2: return 0
    y//=2
    if c[0]=='A':
        s = 1 if c=='A-' else -1          # wedge opens behind the mover
        m = s*x-1
        return 1 if m>=0 and abs(y)<=m and (y-m)%2==0 else 0
    s = 1 if c=='B-' else -1
    m = s*y-1
    return -1 if m>=0 and abs(x)<=m and (x-m)%2==0 else 0
def contact(cell,k):
    if k%2==0:
        if cell=={'A+','A-'}: return {'B+','B-'},1
        if cell=={'B+','B-'}: return {'A+','A-'},-1
    return cell,0
def energy(m): 
    e=defaultdict(int)
    for z,c in m.items(): e[z]+=len(c)
    return e
def run(seed,L=74,T=14,n=8,R=7,mutant=False):
    rnd=random.Random(seed); m=defaultdict(set)
    if seed%2==0:   # built to collide
        for q in range(n//2):
            x0,y0=rnd.randint(-R,R),2*rnd.randint(-2,2); d=rnd.randint(1,5)
            m[(x0-d,y0)].add('A+'); m[(x0+d,y0)].add('A-')
    else:
        while sum(map(len,m.values()))<n: m[(rnd.randint(-R,R),2*rnd.randint(-3,3))].add(rnd.choice(list(V)))
    parts=[(z,c) for z,s in m.items() for c in s]
    rng=range(-L,L+1)
    K={(x,y):sum(patt(c,x-z[0],y-z[1]) for z,c in parts) for x in rng for y in range(-L,L+1,2)}
    Kp={(x,y):sum(patt(c,x-z[0]+V[c][0],y-z[1]+V[c][1]) for z,c in parts) for x in rng for y in range(-L,L+1,2)}
    K0,Kp0,m0=dict(K),dict(Kp),{z:set(c) for z,c in m.items() if c}
    cols=0; mx=max(map(abs,K.values())); hist=[]; bad=0; reads=0
    for t in range(T):
        e=energy(m); l=L-2*t-2; b=20
        for x in range(-min(l,40),min(l,40)+1):
            for y in range(-(min(l,40)//2)*2,min(l,40)+1,2):
                if K[x+1,y]+K[x-1,y]-K[x,y+2]-K[x,y-2]!=e.get((x,y),0): bad+=1
        # reading E, Dx, Dy of box |x|<=bx,|y|<=by from the shell only
        if t<16:
          bx,by=11,12
          for f in (lambda x,y:1,lambda x,y:x,lambda x,y:y):
            s=0
            for y in range(-by,by+1,2):
                s+= f(bx,y)*K[bx+1,y]-f(bx+1,y)*K[bx,y]+f(-bx,y)*K[-bx-1,y]-f(-bx-1,y)*K[-bx,y]
            for x in range(-bx,bx+1):
                s-= f(x,by)*K[x,by+2]-f(x,by+2)*K[x,by]+f(x,-by)*K[x,-by-2]-f(x,-by-2)*K[x,-by]
            tr=sum(f(*z)*q for z,q in e.items() if abs(z[0])<=bx and abs(z[1])<=by)
            reads+=1; bad+= s!=tr
        new=defaultdict(set); src={}
        for z,c in m.items():
            if not c: continue
            c2,j=contact(set(c),K[z]); cols+=abs(j)
            src[z]=sum(1 for q in c if q[0]=='B')+(0 if mutant else j)
            for q in c2: new[(z[0]+V[q][0],z[1]+V[q][1])].add(q)
        l=L-2*(t+1)
        Kn={(x,y):K[x+1,y]+K[x-1,y]-Kp[x,y]-src.get((x,y),0) for x in range(-l,l+1) for y in range(-(l//2)*2,l+1,2)}
        hist.append((m,K,Kp)); m,K,Kp=new,Kn,K; mx=max(mx,max(map(abs,K.values())))
    # reverse one step at a time, compare on the common window
    for (mo,Ko,Kpo) in reversed(hist):
        back=defaultdict(set)
        for z,c in m.items():
            for q in c: back[(z[0]-V[q][0],z[1]-V[q][1])].add(q)
        old={}; ok=True
        for z,c in back.items():
            c1,j=contact(set(c),Ko[z]); old[z]=c1
        if {z:c for z,c in old.items() if c}!={z:set(c) for z,c in mo.items() if c}: bad+=1
        for z in K:
            j_src=0
            if z in old: 
                c1=old[z]; _,j=contact(set(c1),Ko[z]); j_src=sum(1 for q in c1 if q[0]=='B')+j
            if not mutant and Ko[z[0]+1,z[1]]+Ko[z[0]-1,z[1]]-K[z]-j_src!=Kpo[z]: bad+=1
        m=mo; K=Ko
    return cols,mx,bad,reads
tot=[0,0,0,0]
for s in range(8):
    r=run(s); print('seed',s,'contacts',r[0],'max|K|',r[1],'errors',r[2],'readings',r[3])
r=run(0,mutant=True); print('mutant (contact term left out): contacts',r[0],'errors',r[2],'(must be >0)')
