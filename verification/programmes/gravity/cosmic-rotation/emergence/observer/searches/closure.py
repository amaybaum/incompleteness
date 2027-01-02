"""closure of the crossing table for prepared trains with period P = 4 or 8 mod 12"""
from lag import *
def table(P,n=7):
  seen={}
  for T in (0,1):
    for w in itertools.product((0,1),repeat=n):
      ech=[]
      for i,o in enumerate(w):
        I=[2*T+i*P+x for x in (0,GO if o else GE,GQ)]
        for m in range(i):
          I2,E2=pairs(I,ech[m]); 
          key=(tuple(x-ech[m][0] for x in ech[m]),(I[1]-I[0],I[2]-I[0]),(I[0]-ech[m][0])%12)
          val=(tuple(x-y for x,y in zip(I2,I)),tuple(x-y for x,y in zip(E2,ech[m])))
          assert seen.setdefault(key,val)==val
          I,ech[m]=I2,E2
        ech.append(device(I)[0])
  return seen
if __name__=="__main__":
  for P in (908,904):
    s=table(P); print('P',P,len(s)); 
    for k,v in sorted(s.items()): print(k,v)
