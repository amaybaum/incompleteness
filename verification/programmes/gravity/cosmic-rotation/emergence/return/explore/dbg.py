from dev import *
for D in(2602,3002,3586,3590):
  for A,B in((310,310),(310,514)):
    ser,sn,z=simulate([A,D],[B,T+418],[],6512,Z0=2300,probes=(150,-151),snap=(3256,6512))
    for t in sn: 
        b=sn[t][1]; print(D,A,B,t,[(int(z[i]),int(b[i])) for i in np.flatnonzero(b) if abs(z[i])<=100])
    print(decode(ser[150],150),decode(ser[-151],-151))
