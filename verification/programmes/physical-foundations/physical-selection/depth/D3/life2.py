from life import *
t0=time.time()
for n,Ts in((.38,{4:400000,5:800000,6:1500000,7:1000000}),(.40,{4:200000,5:200000,6:400000,8:400000})):
    for R,T in Ts.items():
        print('gas',n,'side',R,'ticks',T,[tuple(round(v,3) for v in life(R,n,T,100*R+s)) for s in(1,2)],round(time.time()-t0),flush=True)
