from selector import *
for T in range(4):
    A,B=[run(T,m,4,2,end=T+1650) for m in (0,1)]
    for k in [360,361]:
        t=T+k
        delta=add(B[t],{i:-z for i,z in A[t].items()})
        assert all(-12<=i<=40 for i in delta)
        print('sender cut',T,k,delta)
    for m,R in enumerate((A,B)):
        t=T+1650
        vv=[R[t-1].get(-327,0),R[t].get(-328,0),R[t].get(-326,0)]
        print('probe cut',T,m,vv)
        for h,(x,y,j) in product((0,1),bits):
            tr,act,g=drive(R,T,h,x,y,j,1,1)
            assert act==3+m and g==[3+m,3,3+y*j,3+x*(1-j),4-h,3]
            assert tr[1]==3+([x,y][j] if m==h else m)
print('all certified')
