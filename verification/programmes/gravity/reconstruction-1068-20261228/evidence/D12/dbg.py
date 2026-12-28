from g import *
w=build();V=['A','B','o','r0','b1','b2','ra','u1','u2'];log=[]
def det(w):
    for f,F in w.F.items():
        if add(add(F['E'][0],F['E'][1]),F['E'][2])!=[0,0,0]:print(" closure",f,F['v'])
        for i in range(3):
            if F['n'][i]:
                g,j=F['n'][i]
                if w.F[g]['n'][j]!=(f,i):print(" link",f,i,g,j)
                if mv(F['M'][i],F['E'][i])!=[-x for x in w.F[g]['E'][j]]:print(" glue",f,i,g,j,F['v'],w.F[g]['v'])
    for v in('A','B','o'):
        s,cl,H=star(w,v);print(v,len(s),cl,H and float(tr(H)),end="; ")
    print()
for t in range(1,8):
    for v in V:
        f,p=axis(w,v) if v in w.sin else w.u[v]
        if not push(w,v,[Q(1,4)*c for c in p],f):print("push",t,v)
    print(t,"after push");det(w)
    for k in range(10):
        c=[(f,i) for f in sorted(w.F) for i in range(3) if bad(w,f,i)]
        if not c:break
        f,i=c[0];print("flip",f,i,w.F[f]['v'],w.F[w.F[f]['n'][i][0]]['v']);flip(w,f,i);det(w)
