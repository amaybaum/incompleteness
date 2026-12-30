import subprocess
from gun import RING
base=[]
for r in RING: base+=[1,*r,-1]
tot=bad=0;ex=[]
for x in range(-4,5):
  for y in range(-4,5):
    for z in range(-4,5):
      if (x,y,z)in RING: continue
      sl=1 if (x+y+z)%2 else 0
      for s in(1,-1):
        o=subprocess.run(['./pair','100','0','0',*map(str,base+[sl,x,y,z,s])],capture_output=True,text=True).stdout.splitlines()[-1]
        n=int(o.split('cells=')[1].split()[0]);tot+=1
        if n>167: bad+=1
        elif n not in(166,167): ex.append(((x,y,z),s,n))
print('one extra unit error in the 9-cube round the gun:',tot,'spoil (chaos by tick 100):',bad,'other',ex[:10],len(ex))
