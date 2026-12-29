from collections import Counter
def run(order,x,y,T=40):
    X,Y=x,y
    for t in range(T):
        for k in order:
            d,ox,oy=k&1,(k>>1)&3,k>>3
            u,v=(X,Y) if d==0 else (Y,X)
            if (v-oy)%2==0:
                if (u-ox)%4==0:u+=1
                elif (u-ox)%4==1:u-=1
            X,Y=(u,v) if d==0 else (v,u)
    return ((X-x)/T,(Y-y)/T)
for nm,o in (('0..15',range(16)),('5k+3',[(5*k+3)%16 for k in range(16)]),('15..0',range(15,-1,-1))):
    c=Counter(run(list(o),x,y) for x in range(4) for y in range(4)); print('lone atom, cells per tick, I1 order',nm,dict(c))
