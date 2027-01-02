"""V4 check. Compiles the programs if needed. Ends 'all as expected'."""
import numpy as np,subprocess,re,math,time,os
from raw3d import bg,evolve,rule,ph
import maj
T0=time.time();ok=True
def say(s,c):
    global ok;ok&=bool(c);print(('ok   ' if c else 'FAIL ')+s,flush=True)
for p in ('life4','one','quiet','wr','box','mech','xchk'):
    if not os.path.exists(p): subprocess.run(['sh','c.sh',p])
sh=lambda s:subprocess.run(s.split(),capture_output=True,text=True).stdout
D='../U1/D8_3_H%d.bg'
Q,h,g,l=bg(D%16,130);z=np.zeros_like(g);x=evolve(g,z,z,60)
say('background D8_3 is exact under the raw 3-D rule (60 ticks)',not x[0].any() and not x[1].any())
core=z.copy();core[:,:,130:130+h]=l[:,:,130:130+h];X,Y,W=np.meshgrid(range(Q),range(Q),np.arange(g.shape[2])-130,indexing='ij')
m0=(core*((X*5+Y*11+W*7+X*W)%7<3)).astype(np.int8);m1=(core*((X*3+Y*2+W*13+Y*W)%9<4)).astype(np.int8);r=[]
evolve(g,m0,m1,120,each=lambda t,a,b:r.append(int(((a+b)*core).sum())) if t%8==0 else None)
say('full raw 3-D arrays and the fast program give the same number of wrong slots at 15 ticks: '+str(r[:6]),r==list(map(int,sh('./xchk '+D%16).split())))
for H in (256,384,512):
    Q,h,g,l=bg(D%H,4);like=[np.roll(g,s,a)==g for a in range(3) for s in (1,-1)];nl=[np.roll(l,s,a)==0 for a in range(3) for s in (1,-1)];c=slice(1,-1)
    a=sum((k&n).astype(int) for k,n in zip(like,nl));b=sum((~k&n).astype(int) for k,n in zip(like,nl));q=(l==0)
    lane=(l==1)[:,:,1:3];iso=all(sum(k.astype(int) for k in like[:4])[:,:,1:3][lane]==0) and all(sum((~n).astype(int) for n in nl[:4])[:,:,1:3][lane]==0)
    n=int(l[:,:,4:4+h].sum());say('H=%d: every quiet cell has 2 like + 2 unlike quiet neighbours; %d lanes below, isolated; live %d of %d device cells (%.1f %% assumed free of errors)'%(H,lane[:,:,0].sum(),n,Q*Q*h,100*(1-n/Q/Q/h)),(a>=2)[:,:,c][q[:,:,c]].all() and (b>=2)[:,:,c][q[:,:,c]].all() and iso)
c=2*math.log(2)/(math.log(2)-(-2/3*math.log(2/3)-1/3*math.log(1/3)));say('constant for "right in 2/3 of the cases for both bits": %.2f'%c,abs(c-24.5)<.05)
f=lambda s:float(re.search(r'rule10%: ([\d.]+)',s).group(1))
a=f(sh('./life4 %s 1e-5 1500000 1 11 300'%(D%256)));b=f(sh('./life4 %s 6e-6 4000000 1 11 300'%(D%384)));say('bit 1 from random filling: T*d = %.1f (H=256, d=1e-5, bound 10.2), %.1f (H=384, d=6e-6, bound 10.6)'%(a,b),9.3<a<11.7 and 15.5<b<21)
s=sh('./life4 %s 1e-5 100000 0 11 300'%(D%512))+'';a=f(s);say('bit 0 at H=512, d=1e-5 is lost at T*d = %.2f'%a,a<.5)
s=sh('./one %s 60 1000'%(D%16));v=list(map(int,re.findall(r'gone (\d+)',s)));say('single errors: live %d of %d leave, at most 4 wrong slots; quiet cells: %d of %d leave'%(v[0],v[0]+v[1],v[2],v[2]+v[3]),v[1]==0 and 'live' in s and re.search(r'at once (\d+)',s).group(1)=='4' and v[2]<20)
a=float(re.search(r'\(T=(\d+)\)',sh('./quiet %s 1e-5 1e-8 200000 0 3 24 200'%(D%256))).group(1));say('one thousandth of the error rate on quiet cells: bit 0 at H=256 lost after %.2f/d'%(a*1e-5),a<8e4)
w=[float(re.search(r'T\*d = ([\d.]+)',sh('./wr %s 1e-6 800000 5 %d 0.5'%(D%H,S))).group(1)) for H,S in ((64,200),(256,1000))];say('bit 1 written by a short train of signals: T*d = %.2f (H=64), %.2f (H=256)'%tuple(w),max(w)<.6)
last=lambda s:float(re.findall(r':([\d.]+)\(',s)[-1])
a=[last(sh('./box '+q)) for q in ('4 0.002 4000 1 5 0','4 0.002 4000 1 5 1','4 0.002 4000 1 5 0 3 100','4 0.002 4000 1 5 0 1 3000','4 0.002 7500 0 5 0')];say('4x4x2 box at tick 4,000: open space %.3f read 1; outflow right at the box %.3f; outside emptied every 100 ticks %.3f; box itself emptied at 3,000: %.3f; bit 0 misread at 7,500: %.3f'%tuple(a),a[0]>.95 and a[1]<.1 and a[2]<.1 and a[3]>.95 and a[4]<.12)
e=[sum(maj.run(16,u).values()) for u in ([(1,1,1)],[(1,1,1),(0,0,0)])];say('majority on stripes: use (111) leaves %d marks; a following use (000) should add one helper (9), found %d'%tuple(e),e==[8,32])
print('%.0f s'%(time.time()-T0));print('all as expected' if ok else 'NOT as expected')
