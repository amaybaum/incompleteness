from extended import *
def off(r0,r1):
    return add(r1,{i:-z for i,z in r0.items()})
def hybrid(T,m,n):
    l=OUT[2*(T//2)+m][:2]+OUT[2*(T//2)+n][2:]
    R={t:add(dev(t),mirror(t,4,2),*(pulse(t-T,c,0,-1) for c in l)) for t in (740,741)}
    for t in range(742,2002):
        r=step(R[t-2],R[t-1])
        if not valid(r): break
        R[t]=r
    return R
for T in range(4):
    for n in (0,1):
        A,B=[hybrid(T,m,n) for m in (0,1)]
        for m,R in enumerate([A,B]):
            print('Tmn',T,m,n,'end',max(R),'tail',[read(R,T,u,k) for u,k in [(-4,626),(26,716),(-4,848)]], 'reset',idle(R,2000,4,2) if 2001 in R else None)
        if n:
            for k in [520,539,540,550,570]:
                t=T+k+900
                if t not in A or t not in B:break
                print(k,'near A B',near(A[t]),near(B[t]),'diff',{-(i+300):z for i,z in off(A[t],B[t]).items()})
