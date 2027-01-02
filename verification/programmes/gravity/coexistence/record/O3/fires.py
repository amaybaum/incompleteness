# O3: every firing (a cell with >=3 wrong side neighbours) in the undisturbed chain, bit 1; relative to the period (x+j, y+5j, tick-26j, height-(18j))
from w import *
def fires(bit,n=5):
    w=world(bit,n,NX=14,NY=36,NW=8,o=(9,32,130));o=[]
    while w.t<26*n+26:
        m=w.marks();from_=set()
        for x,y,z in m:
            for d in((1,0),(-1,0),(0,1),(0,-1)):from_.add((x+d[0],y+d[1],z))
        for x,y,z in from_:
            k=sum((x+a,y+b,z) in m for a,b in((1,0),(-1,0),(0,1),(0,-1)));q=((x,y,z-1) in m)+((x,y,z+1) in m)
            if k>=q+3:o.append((w.t,x,y,z))
        w.run(1)
    return o
if __name__=='__main__':
    print(fires(0))
    des={(c,t) for c,t in GATES.values()}
    for t,x,y,z in fires(1):
        j=[j for j in range(5) if ((x+j,y+5*j),t-26*j) in des]
        print((t,x,y,z),'designed, period %d'%(j[0]+1) if j else 'EXTRA: in period frame %s'%([(x+q,y+5*q,t-26*q,z-18*q) for q in range(5) if 0<=t-26*q<26],))
    # a lone clean carrier put into the running supply at the start of period 2 (no rubbish of period 1)
    A=world(0,5,NX=14,NY=36,NW=8,o=(9,32,130)).run(26);c,r,_=carrier(1);A.mover(c,r,1);print('lone carrier started at period 2:',[A.run(carrier(j)[2]-A.t).has(*carrier(j)[:2]) for j in(2,3,4,5)])
