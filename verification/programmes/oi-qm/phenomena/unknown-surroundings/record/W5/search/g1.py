from gate import *
# 1: reads only, no counts: x word of 5 bits
w,m=worlds(5)
for Q in(4,6,12):
    t1=20;T=t1+Q*5+40;W=run(lanes(t1,Q,m),T,T+t1+Q*5+5)
    H=(W[0].shape[2]-1)//2
    for k in(1,31,21):
        print(Q,w[k],[t for t in range(T) if bit(W[t][OX-1,OY,H],k)],'C elsewhere',sum(bit(W[t][OX-1,OY,z],k) for t in range(T) for z in range(H-60,H+60) if z!=H))
# 2: p ups early, then one read at t1
print('one read after p counts')
for t1 in range(80,86):
    row=[]
    for p in range(-6,7):
        cs=[(0,1,-(5+4*i),1,-1&(2**64-1)) for i in range(-p)] if p<0 else [(0,0,4+4*i,-1,2**64-1) for i in range(p)]
        T=t1+60;W=run(cs+lanes(t1,6,[2**64-2]),T,T+t1+5);H=(W[0].shape[2]-1)//2
        f=[t-t1 for t in range(t1-3,T) if bit(W[t][OX-1,OY,H],1)]
        # final position of the source: compare with world 0 (no read)
        dif=[(x-OX,y-OY) for x in range(NX) for y in range(NY) if any(bit(W[T-1][x,y,z],1)!=bit(W[T-1][x,y,z],0) for z in range(H-20,H+21))]
        row.append((p,f,'d'if dif else '='))
    print(t1,row)
