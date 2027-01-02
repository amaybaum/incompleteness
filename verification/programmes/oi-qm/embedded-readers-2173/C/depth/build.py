"""Translate a logical path into one common set of physical contacts."""
from model import X,Y,Z,P,menus,neg,gate
from itertools import product

PAIRS=tuple(product(range(2),repeat=2))


def directed(path):
    d={}
    for i,r in enumerate(path):
        t=11+i
        d[t]={z:r[z] for z in range(t%2,5,2)}
        if t%2==0:
            for z,k in ((-2,X),(6,Y)):
                d[t][z]=neg(k) if t%4==0 else k
    d[10]={-2:X,6:Y}
    d[32]={-2:neg(X),0:neg(X),4:neg(Y),6:neg(Y)}
    d[33]={}
    return d


def bases(d):
    h={10:{}}
    for t in range(11,33):
        def legal(z,left,right):
            # The outer copies can be changed independently of the records.
            r=(1+left+right)%3
            l=d[t].get(z-1,Z)
            u=d[t].get(z+1,Z)
            if z in (-1,5):
                return all((r+a+b)//3==0 for a,b in product((0,)+l,(0,)+u))
            old=d[t-1].get(z,Z)
            new=d[t+1].get(z,Z)
            return gate(l,u,r)==tuple(a+b for a,b in zip(old,new))
        table={0:(0,())}
        zone=range(-6+t%2,11,2)
        for z in zone:
            options=range(-3,4) if -4<=z<=8 else [0]
            req={(21,1):0,(21,3):1,(22,2):0}
            if (t,z) in req:
                options=[req[t,z]]
            nxt={}
            for x in options:
                if any(abs(x+a)>3 for a in (0,)+d[t].get(z,Z)):
                    continue
                vals=[(n+abs(x),seq+(x,)) for y,(n,seq) in table.items()
                      if legal(z-1,y,x)]
                if vals:
                    nxt[x]=min(vals)
            if not nxt:
                raise ValueError('no baseline',t,z)
            table=nxt
        h[t]={z:v for z,v in zip(zone,table[0][1]) if v}
    return h


def prepare(path):
    d=directed(path)
    h=bases(d)
    h[9]={3:1}
    h[33]={-1:2,5:2}
    h[34]={-2:-1,0:1,4:-1,6:1}
    drive={
        6:{-2:-1,0:2,2:1,6:1},
        7:{-1:-1,3:-1},
        8:{-2:-1,2:1,6:-2},
        9:{-1:1,5:2},
    }
    for t in range(11,35):
        c=h[t-1]
        row={z:h[t].get(z,0)+h[t-2].get(z,0)-(1+c.get(z-1,0)+c.get(z+1,0))//3
             for z in range(-12,13)}
        drive[t]={z:x for z,x in row.items() if x}
    return drive,d,h


if __name__=='__main__':
    for path in menus():
        drive,d,h=prepare(path)
        for t in range(11,35):
            print(t,h[t],drive[t])
