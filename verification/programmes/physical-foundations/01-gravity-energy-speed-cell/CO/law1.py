# own check of A1 law 1; no code of the author used
import random
random.seed(7); R=46; T=10
def W(x,y):  # wedge solution of (Sx-S2y)W=delta0
    if x>-1 or y%2: return 0
    m=-x-1; Y=y//2
    return 1 if abs(Y)<=m and (Y-m)%2==0 else 0
err=[0]*5; cont=0
def run(mut=False):
    global cont
    bodies=[]
    for _ in range(3):   # colliding pairs plus strays
        x,y,d=random.randint(-6,6),random.randint(-6,6),random.randint(1,4)
        bodies+= [(x-d,y,1,0),(x+d,y,-1,0)] if random.random()<.5 else [(x,y-2*d,0,2),(x,y+2*d,0,-2)]
    bodies=list(dict.fromkeys(bodies))
    rng=range(-R,R+1)
    K={(x,y):sum(W(x-b[0],y-b[1]) for b in bodies) for x in rng for y in rng}
    P={(x,y):sum(W(x-b[0]+b[2],y-b[1]+b[3]) for b in bodies) for x in rng for y in rng}
    hist=[(set(bodies),K,P)]; r=R
    for t in range(T):
        S,K,P=hist[-1]; cell={}
        for b in S: cell.setdefault(b[:2],set()).add(b[2:])
        j={}; new=set()
        for c,v in cell.items():
            jj=0
            if K[c]%2==0:
                if v=={(1,0),(-1,0)}: v={(0,2),(0,-2)}; jj=1
                elif v=={(0,2),(0,-2)}: v={(1,0),(-1,0)}; jj=-1
            cont+=abs(jj); j[c]=(0 if mut else jj)
            for d in v: new.add((c[0]+d[0],c[1]+d[1],*d))
        nB={c:sum(1 for d in v if d[0]==0) for c,v in cell.items()}
        r-=1
        N={(x,y):K[x+1,y]+K[x-1,y]-P[x,y]-nB.get((x,y),0)-j.get((x,y),0) for x in range(-r,r+1) for y in range(-r,r+1)}
        hist.append((new,N,K))
        e={}
        for b in new: e[b[:2]]=e.get(b[:2],0)+1
        q=r-2; g=lambda x,y:N[x+1,y]+N[x-1,y]-N[x,y+2]-N[x,y-2]
        for x in range(-q,q+1):
            for y in range(-q,q+1): err[0]+= g(x,y)!=e.get((x,y),0)
        # surface reading: box, only cells within 2 of the edge, for phi=1,x,y
        for a in (5,9):
            if a+3>r: continue
            for i,ph in enumerate((lambda x,y:1,lambda x,y:x,lambda x,y:y)):
                inn=lambda x,y:abs(x)<=a and abs(y)<=a
                s=0
                for x in range(-a-2,a+3):
                    for y in range(-a-2,a+3):
                        if max(abs(x),abs(y))<a-1: continue          # interior never read
                        cf=sum(ph(*z) for z in((x-1,y),(x+1,y)) if inn(*z))-sum(ph(*z) for z in((x,y-2),(x,y+2)) if inn(*z))
                        s+=cf*N[x,y]
                err[1+i]+= s!=sum(ph(*b[:2]) for b in new if inn(*b[:2]))
    return max(abs(v) for h in hist for v in h[1].values())
m=max(run() for _ in range(6)); print('errors constraint,E,Dx,Dy',err[:4],'contacts',cont,'max K',m)
err[:]=[0]*5; [run(True) for _ in range(6)]; print('mutant without contact term',err[:4])
