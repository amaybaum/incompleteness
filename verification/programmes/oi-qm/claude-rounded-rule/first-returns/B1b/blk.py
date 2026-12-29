import numpy as np
L=128;V=L**3;h=2048
def e(p):
  d=np.fromfile(p,dtype=np.uint16).reshape(2,L,L,L).astype(np.float32)-h; u,v=d
  S=sum(np.roll(v,s,a) for s in(1,-1) for a in(0,1,2)); return u*u+v*v-u*S/3
E=[e('d%d.bin'%i) for i in range(3)]
wave=4*np.sin(2*np.pi/221.717)**2
print('wave energy density %.4g (B=2), one period heat %.4g'%(wave,222*2/27))
for b in (1,2,4,8,16,32,64):
  n=L//b; B=[x.reshape(n,b,n,b,n,b).mean((1,3,5)) for x in E]
  D=B[2]-B[1]
  print('block %3d: heat per cell in period 2: mean %.4f scatter %.4g  scatter/mean %.4g ; energy at 1 period mean %.4f scatter/mean %.4g'%(b,D.mean(),D.std(),D.std()/D.mean(),B[1].mean(),B[1].std()/B[1].mean()))
