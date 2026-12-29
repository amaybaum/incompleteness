import re
src=open('BUILD/v.py').read().split("for L in range(3,12):")[0];exec(src)
for L in range(3,12):
    h=run(L,True,60,None);f=None
    for t,(N,P) in enumerate(h):
        if f is None and any(N[i][0] and N[i][L] for i in range(L)): f=t
    print("ring",L,"first tick at which one digit contains now_0 AND before_0:",f)
