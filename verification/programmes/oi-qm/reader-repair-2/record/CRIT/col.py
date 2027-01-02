exec(open('CRIT/mine.py').read().split("print(len(cases)")[0].replace("print(","(lambda *a:None)("))
import time
# every flip in the columns x,y in -1..2, z in -24..24, ticks 0..3: does it make the central store wrong at a round end 2..12?
t00=time.time(); res={}; big=0; n=0; quiet=0
for x in range(2):
 for y in range(2):
  for z in range(-26,27):
   for t in range(4):
    p=(x,y,z)
    if (sum(p)+t+o)%2: continue
    D={p}; bad=[]; mx=0
    for s in range(t,44):
        D=step(D,s); mx=max(mx,len(D))
        if (s+1)%4==0 and s>=7 and any(b in D for b in box): bad.append((s+1)//4)
        if len(D)>60: break
    n+=1; quiet+=len(D)<=8
    if bad: res[p,t]=(bad,len(D))
print('flips',n,'end small',quiet,'wrong',len(res)); 
for k,v in sorted(res.items(),key=lambda a:(a[0][0][2],a[0])): print(k,v)
