from reg import *
def tst(cu,cd,TU,TD,t0=-14,t1=22,W=24):
    f={(t,z):reps(cu,cd,TU,TD,t,z) for t in range(t0,t1+2) for z in range(-W-4,W+2)}
    u={};far=0
    for t in range(t0,t1+2):
        for z in range(-W-1,W+2):
            for b in range(4):
                r=f[t,z-b]
                if r: break
            far=max(far,b)
            u[t,z]=r[0][3] if r else 9
    am=sum(len(v)>1 for v in f.values())
    B=[]
    for t in range(t0,t1-1):
        for z in range(-W,W+1):
            if u[t+2,z]!=u[t,z]^(u[t+1,z-1]+u[t+1,z+1]>u[t+1,z]): B.append((t,z,[u[k] for k in((t,z),(t+1,z-1),(t+1,z),(t+1,z+1),(t+2,z))],[f[k][0][:3] if f[k] else () for k in((t,z),(t+1,z-1),(t+1,z),(t+1,z+1),(t+2,z))]))
    return B,am,far
if __name__=='__main__':
    r=random.Random(2)
    for un in TUs:
      for dn in TDs:
        s=[]
        for (cu,cd) in (([0],[]),([],[0]),([0],[0]),([0],[3]),([0],[-3]),([0],[9]),([0],[-6]),([9],[-15]),([0,3,6],[0,3,6]),([0,6],[3,12])):
            B,am,no=tst(cu,cd,TUs[un],TDs[dn]);s.append((len(B),am,no))
        print(un,dn,s,B[:3])
