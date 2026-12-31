from field import *
H=field([0],[],lambda h:0,range(-20,30),95)
for t in range(len(H)-2):
    for z in range(-25,26):
        a,b,c,d,e=H[t][z],H[t+1][z-1],H[t+1][z],H[t+1][z+1],H[t+2][z]
        if e!=a^(b+d>c): print(t-20,z,a,b,c,d,e)
for i in range(16,26): print(i-20,''.join('.#'[H[i][z]] for z in range(-14,15)))
