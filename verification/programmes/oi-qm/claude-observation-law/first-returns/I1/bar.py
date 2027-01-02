from deep import *
C=Counter();disp=Counter();edge=set();waits=Counter();bad=[]
tu,tv=targets['bar'];cyc=cycset(tu,tv)
for sgx in(1,-1):
  for sgy in (1,-1):
    for off in range(-7,8):
      for ph in range(8):
        for m in (1,-1):
          for D in (20,21):
            if (D+off)%2: continue
            a0=(D+off)//2;g=gliderdir(-sgx*a0,-sgy*(D-a0),sgx,sgy,m,ph)
            if not even(g): continue
            a,b=add(tu,g[0]),add(tv,g[1]); assert energy(a,b,2)==11
            f=g;t=0;a,b=run(a,b,120);f=run(*g,120);t=120
            if a==add(f[0],tu) and b==add(f[1],tv): C['no contact']+=1;continue
            edge.add(off)
            while t<=600:
                ng,rest=classify(a,b,cyc)
                if ng==1 and len(rest)==1 and rest[0][2]: break
                a,b=run(a,b,20);t+=20
            a2,b2=run(a,b,200);n2,r2=classify(a2,b2,cyc);C['still so 200 ticks later']+=(n2==1 and len(r2)==1 and r2[0][2] and r2[0][0]==rest[0][0] and r2[0][1]==rest[0][1])
            if t<=600:
                C['restored']+=1;waits[t]+=1;p=next(iter(rest[0][0]));disp[p]+=1
            else: C['NOT restored']+=1;bad.append((sgx,sgy,off,ph,m,D))
print('13a',dict(C),'contact offsets',sorted(edge),'displacements',dict(disp),'waits',dict(waits),bad[:3])
