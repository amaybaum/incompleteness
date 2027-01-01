from extended import *
def ok(r,t):
    return all(r.get(w,0)==z for w,z in add(dev(t),mirror(t,4,2)).items()) and sum((-12<=w<=40 or -340<=w<=-288) for w in r)==8
A={s:run(*s,4,2,end=4400) for s in L}
for s,R in A.items(): print(s,max(R))
quiet=[all(t in R and ok(R[t],t) for R in A.values()) for t in range(4401)]
good=[t for t in range(1815,4400) if quiet[t] and quiet[t+1]]
print('runs',[(t,quiet[t]) for t in range(1815,4400) if quiet[t]!=quiet[t-1]])
for D in range(1851,2102,2):
    if D-41 not in good:continue
    t=next((t for t in good if t-D in good),None)
    if t:
        print(D,t)
        break
