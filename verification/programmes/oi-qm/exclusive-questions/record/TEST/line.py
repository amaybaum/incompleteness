# x - u_2(0) = u_3 - u_-1 + v_-2 - v_4 after three steps on a line (closed, 31 cells)
import random
for q in (2,3,5,6,7):
    for s in range(200):
        u=[random.randrange(q) for _ in range(31)]; v=[random.randrange(q) for _ in range(31)]; u0=u[:]
        for _ in range(3): u,v=[(u[i-1]+u[(i+1)%31]-v[i])%q for i in range(31)],u
        c=15; assert (u[c+3]-u[c-1]+v[c-2]-v[c+4]-(u0[c]-u0[c+2]))%q==0
print("line identity holds")
