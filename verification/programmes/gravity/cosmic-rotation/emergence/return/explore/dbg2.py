from full import *
import time
t=time.time()
ser,sn,z,h=device((1,1,1),a2=13706,b2=13784,snap=(4000,5000,t1,),site=(72,))
print(time.time()-t)
for s in sn:
    b=sn[s][1]; nz=np.flatnonzero(b); print(s,[(int(z[i]),int(b[i])) for i in nz])
