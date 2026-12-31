"""closed field: value h occupies cells Z(t,h) <= z < Z(t,h+1), Z(t,h)=h-CU(t-T(h))+CD(t-Tp(h)); u=lamp(t,h)"""
import random,bisect,itertools
def lamp(t,h): return h==0 or (h>0 and (h-t)%3==0) or (h<0 and (h+t-1)%3==0)
def T(h): return 2*h if h<=1 else h+1
def mkTp(a,b): return lambda h: -2*h+a if h>=b else -h+a-b
def field(cu,cd,Tp,ts,R):
    U=lambda x:bisect.bisect_right(cu,x); D=lambda x:bisect.bisect_right(cd,x)
    H=[]
    for t in ts:
        Zs=[h-U(t-T(h))+D(t-Tp(h)) for h in range(-R,R+1)]
        row={}
        for a in range(len(Zs)-1):
            if Zs[a+1]<Zs[a]: return None
            for z in range(Zs[a],Zs[a+1]): row[z]=int(lamp(t,a-R))
        H.append(row)
    return H
def bad(H,W):
    n=0
    for t in range(len(H)-2):
        for z in range(-W,W+1):
            a,b,c,d,e=H[t][z],H[t+1][z-1],H[t+1][z],H[t+1][z+1],H[t+2][z]
            n+= e!=a^(b+d>c)
    return n
def rnd(r,g,n,ext):
    x=r.randrange(-30,-20);o=[]
    while x<40: o.append(x); x+=g+(r.randrange(ext) if r.random()<.5 else 0)
    return o
if __name__=='__main__':
    r=random.Random(3)
    print('no walls',bad(field([],[],T,range(0,20),60),30))
    print('up',[(g,sum((lambda H: 1 if H is None else bad(H,25)>0)(field(rnd(r,g,9,6),[],T,range(-20,30),90)) for _ in range(60))) for g in (1,2,3,4,5,6)])
    for a in ():
        for b in range(-3,4):
            q=[(lambda H: 1 if H is None else bad(H,25)>0)(field([],[k],mkTp(a,b),range(-20,30),90)) for k in range(3)]
            if not any(q): print('Tp',a,b)
