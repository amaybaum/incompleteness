from gate import *
w,m=worlds(5)
Q=12;t1=20;T=100;W=run(lanes(t1,Q,m),T,220);H=220;k=31
for t in range(T):
    for z in range(-100,101):
        for x in range(NX):
            for y in range(NY):
                if (x-OX,y-OY) in((0,0),(0,1),(-2,0),(-1,-1)) : continue
                if bit(W[t][x,y,z+H],k): print(t,z,(x-OX,y-OY),end=' | ')
print()
for t in range(30,54):
    print(t,*[''.join('.#'[bit(W[t][x+OX,y+OY,z+H],k)] for z in range(-14,15)) for x,y in((0,0),(0,1),(-2,0),(-1,-1),(-1,0))])
