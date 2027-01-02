from w import *
K=dict(NX=10,NY=10,NW=4,o=(5,5,110))
def two_flips(n=6):
    "one line, checksum mod n+1, TWO flips in the own column at tick 0: two words of equal checksum with equal column readings"
    seen={};T=40
    for b in itertools.product((0,1),repeat=n):
        if any(b[i]&b[i+1] for i in range(n-1)):continue
        chk=sum((j+1)*b[j] for j in range(n))%(n+1)
        w0=W(**K)
        for j in range(n):
            if b[j]:w0.mover((0,0),-2*j,1)
        zs=range(-2*n-6,6,2)
        for i,z in enumerate(zs):
            for z2 in list(zs)[i+1:]:
                w=w0.copy();w.flip((0,0,z));w.flip((0,0,z2));w.run(T)
                r=tuple(w.mark((0,0,-2*j+T)) for j in range(-4,n+6))
                q=seen.setdefault((chk,r),(b,z,z2))
                if q[0]!=b:return q,(b,z,z2)
def path(T):
    "flips anywhere at ticks 0..T-1 in the own column that set a mover arriving at tick T late or destroy it"
    n=0;late=0
    for t in range(T):
        b=W(**K);b.mover((0,0),0,1);b.run(t)
        for z in range(t-10,t+2*(T-t)+12):
            if (z+t)%2:continue
            w=b.copy();w.flip((0,0,z));w.run(T-t)
            if not w.has((0,0),0):n+=1
    return n
def fooled():
    "single-copy stretch of K3's chain: bit 0 with cell z wrong at tick t and bit 1 with cell z-1 wrong at tick t+1 give the same carrier for ever"
    KK=dict(NX=12,NY=32,NW=8,o=(7,28,130));o={}
    A=world(0,5,**KK);B=world(1,5,**KK)
    # carrier position while single: after the vote output (0,-2) ray r-4 (ticks 16..20), after hop1 (-1,-3) ray r-6 (20..26), after hop2 (-1,-5) ray r-8 (26..30)
    for t in range(16,30):
        j=1;c0,r0,T0=carrier(j);tt=T0+t
        c,r=((0,-2),-4) if t<19 else ((-1,-3),-6) if t<25 else ((-1,-5),-8)
        c=(c0[0]+c[0],c0[1]+c[1]);r+=r0
        a=A.copy().run(tt);a.flip((*c,r+tt));b=B.copy().run(tt+1);b.flip((*c,r+tt))
        res=[]
        for q in(3,4,5):
            cc,rr,T=carrier(q);res.append((a.run(T-a.t).has(cc,rr),b.run(T-b.t).has(cc,rr)))
        o[t]=res
    return o
if __name__=='__main__':
    print('two flips',two_flips());print('fatal own-column cells',{T:path(T) for T in(4,8,12,20,30)})
    for k,v in fooled().items():print(k,v)
