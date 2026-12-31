from reg import *
TU,TD=TUs['U1'],TDs['A']
def true(cu,cd,t0,T,W):
    R=W+T+6
    def u(t,z):
        for b in range(4):
            r=reps(cu,cd,TU,TD,t,z-b)
            if r:return r[0][3]
    o={z:u(t0,z) for z in range(-R,R+1)};n={z:u(t0+1,z) for z in o};H={t0:o,t0+1:n}
    for t in range(t0+2,t0+T):
        m={z:o[z]^(n[z-1]+n[z+1]>n[z]) for z in n if z-1 in n and z+1 in n};o,n=n,m;H[t]=m
    return H,u
for hs in range(-6,7):
    H,u=true([0],[3*hs],-22,50,20)
    dif=[(t,z,H[t][z]) for t in H for z in range(-20,21) if H[t][z]!=u(t,z)]
    t0=TU(hs);print(hs,'delta',[(t-t0,z-hs,v) for t,z,v in dif],'rows',[''.join('.#'[H[t0+d][hs+e]] for e in range(-4,5)) for d in range(-1,4)])
