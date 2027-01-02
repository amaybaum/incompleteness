from dev import *
import sys
for D1,D2 in ((1376,int(sys.argv[1])),(1604,int(sys.argv[1]))):
  for A,B in((310,310),(514,310),(310,514),(514,514)):
    ser,sn,z=simulate([A,D1,D2],[B],[],7000,Z0=2500,probes=(100,-101))
    print(D1,D2,A,B,'right',[x for x in decode(ser[100],100) if x[0]=='R'],'left',[x for x in decode(ser[-101],-101) if x[0]=='L'])
