from extended import *
def diff(r,s):return {i:z for i,z in add(r,{i:-z for i,z in s.items()}).items()}
for T in range(4):
    A,B=[run(T,m,4,2,end=T+500) for m in (0,1)]
    L=[run(T,m,4,2,end=T+500,omit=2) for m in (0,1)]
    for m,R in enumerate([A,B]):
        print(T,m,'first query interaction',next(i-T for i in R if R[i]!=add(L[m][i],pulse(i-T,500))))
    holds=[]
    for k in range(350,501):
        t=T+k
        D=diff(B[t],A[t])
        if all(-12<=i<=40 for i in D): holds.append(k)
        if k in (380,390,400,410,420):
            print(T,k,D,'incoming query',pulse(k,500))
    print(T,'holds',holds)
