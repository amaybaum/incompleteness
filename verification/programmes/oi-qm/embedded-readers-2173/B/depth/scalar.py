"""Independent six-neighbour replay of both preparations. Standard library only."""
from itertools import product

B=50
places=list(product(range(-B,B+1),range(4),range(4)))
L=len(places)


def pos(w,i,j):
    if abs(w)>B:
        return L
    return (w+B)*16+4*(i%4)+j%4


A=pos(-3,1,3)
M=pos(-4,1,3)
N=pos(-2,1,3)
D=pos(-1,1,3)
adj=[(pos(w,i+1,j),pos(w,i-1,j),pos(w,i,j+1),pos(w,i,j-1),
      pos(w+1,i,j),pos(w-1,i,j)) for w,i,j in places]


def forward(h,v):
    z=[(round((v[i]+v[j]+v[k]+v[l]+v[m]+v[n])/3)-d)%8
       for d,(i,j,k,l,m,n) in zip(h,adj)]
    assert z[:16]==z[-16:]==[3]*16
    return z+[3]


def stripe(v,w,s):
    for i,j,a in ((0,0,s),(1,3,-s),(2,2,s),(3,1,-s)):
        k=pos(w,i,j)
        v[k]=(v[k]+a)%8


seed={
    29:([(-20,-2),(-16,-1)],[(-19,-2),(-17,2),(-15,1)]),
    33:([(-20,-2),(-18,-2),(-16,1),(-14,2),(-12,-2)],
        [(-21,1),(-19,-1),(-17,1),(-15,1),(-13,-2)]),
    41:([(-20,-1),(-18,-1),(-16,1),(-14,1)],[(-19,-2),(-15,-1)])}

# Entries in w,i,j,charge order. Include the contact last at its time.
early={
    29:{26:[(-3,0,1,1)],29:[(-3,1,3,4)]},
    33:{30:[(-1,1,2,-3)],31:[(-1,1,3,1)],32:[(-3,0,3,-1)],33:[(-3,1,3,4)]},
    41:{39:[(-2,0,3,-1),(-2,1,2,3)],
        40:[(-3,0,3,3),(-3,1,0,-3),(-3,1,2,-3),(-4,1,3,-2),(-3,2,3,3),(-2,1,3,-1)],
        41:[(-2,2,3,-1),(-2,1,2,2),(-3,1,3,4)]}}
late={
    29:[(-2,1,3,4),(-1,0,3,4),(-1,1,0,4),(0,1,3,4)],
    33:[(-2,1,3,4),(-1,0,3,-3),(-1,1,0,-2),(0,1,3,-1)],
    41:[(-2,1,3,3),(-1,1,2,3),(0,1,3,-2)]}
contact={29:'3434',33:'4334',41:'4433'}
terminal={29:('6322','0717'),33:('1044','3335'),41:('4225','1116')}


def ready(t,x,y,pulse):
    a,b=[3]*(L+1),[3]*(L+1)
    if pulse:
        for w,c in seed[t][0]:
            stripe(a,w,c)
        for w,c in seed[t][1]:
            stripe(b,w,c)
    h={-8:a,-7:b}
    for u in range(-6,49):
        z=forward(a,b)
        if u==-6:
            z[pos(0,2,2)]=2
        if u==-4:
            for w in (-4,-2,2,4):
                stripe(z,w,1)
        if u==-3:
            stripe(z,-3,1-x)
            stripe(z,3,1-y)
        if u==0:
            for w in (-4,2):
                stripe(z,w,1)
                stripe(z,w+2,-1)
        a,b=b,z
        h[u]=b
    return h


def audit(t,x,y,pulse):
    data=ready(t,x,y,pulse)
    i=x*2+y
    assert data[t][A]==int(contact[t][i])
    if pulse:
        for raw in (3,4):
            a,b=data[t-1],data[t].copy()
            b[A]=raw
            for _ in range(48-t):
                a,b=b,forward(a,b)
            assert b[M]==int(terminal[t][raw-3][i])
    a,b=data[t-5],data[t-4]
    for u in range(t-3,t+1):
        c=forward(a,b)
        assert c[A]==data[u][A]
        for w,i,j,z in early[t].get(u,[]):
            k=pos(w,i,j)
            c[k]=(c[k]+z)%8
        a,b=b,c
    assert a[N]==b[N]==3
    answer=[]
    for s in (None,3,4):
        k=b.copy()
        if s is not None:
            k[A]=(s+4)%8
        v=forward(a,k)
        for w,i,j,z in late[t]:
            q=pos(w,i,j)
            v[q]=(v[q]+z)%8
        four=(k[A]==0)
        assert v[N] in ((6,7) if four else (0,1))
        final=forward(k,v)[D]
        assert (final<4)==(four==(t==29))
        answer.append((v[N],final))
        for m in (0,1,6,7):
            k[A]=v[A]=3
            v[N]=m
            assert (forward(k,v)[D]<4)==((m>1)==(t==29))
    return answer


if __name__=='__main__':
    assert __debug__ and all(round(k/3)==(1+k)//3 for k in range(43))
    for t,pulse in product((29,33,41),(False,True)):
        print(t,'pulse',pulse,'natural, 3 and 4 exchanges')
        for x,y in product((0,1),repeat=2):
            print(x,y,audit(t,x,y,pulse))
