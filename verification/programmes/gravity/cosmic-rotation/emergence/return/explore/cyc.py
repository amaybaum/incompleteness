from dev import *
for D in (2604,2616,3000,3300):
  for A,B in((310,310),(514,310),(310,514),(514,514)):
    ser,sn,z=simulate([A,D],[B,2046],[],7000,Z0=2500,probes=(100,-101))
    print(D,A,B,'right',[x for x in decode(ser[100],100) if x[0]!='L'],'left',[x for x in decode(ser[-101],-101) if x[0]!='R'])
