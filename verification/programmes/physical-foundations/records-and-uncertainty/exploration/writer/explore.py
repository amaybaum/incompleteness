from itertools import product
from collections import Counter,deque
from functools import reduce
def bits(i):return ((i>>0)&1,(i>>1)&1,(i>>2)&1,(i>>3)&1)
def word(a,b,p,r):return a+2*b+4*p+8*r
def image(i,m,t):
 a,b,p,r=bits(i)
 if m=='H':return word(p,b,a,r)
 if m=='J':return word(a,r,p,b)
 if m=='D':a,b,p,r=b,a,r,p
 f=t>>(a+2*b)&1
 g=t>>(a+2*b+4)&1
 s=(a,b^a,p^r^f,r^g)
 return word(*s) if m=='C' else word(s[1],s[0],s[3],s[2])
def bad(s):
 for targ in (0,1):
  for ext in (0,1):
   sub=[bits(i) for i in s if bits(i)[1-targ]==ext]
   if not sub:continue
   k=max(Counter((x[targ],x[targ+2]) for x in sub).values())
   if k*2>len(sub):return (targ,ext,k,len(sub))
def orbit(t):
 maps={m:[image(i,m,t) for i in range(16)] for m in 'HJCD'}
 todo=deque([(frozenset(a+j*4 for j in range(4)),a,'') for a in range(4)])
 seen=set()
 while todo:
  s,a,w=todo.popleft()
  if s in seen:continue
  seen.add(s)
  b=bad(s)
  if b:return (a,w,b,len(seen))
  for m,tab in maps.items():
   u=frozenset(tab[i] for i in s)
   if u not in seen:todo.append((u,a,w+m))
 return len(seen)
def conserved(t):
 charge=lambda i:(bits(i)[0]&bits(i)[2])^(bits(i)[1]&bits(i)[3])
 return all(charge(image(i,'C',t))==charge(i) for i in range(16))
if __name__=='__main__':
 obs={t:orbit(t) for t in range(256)}
 print('survive',[(hex(t),o) for t,o in obs.items() if type(o)==int])
 print('charge',[(hex(t),o) for t,o in obs.items() if conserved(t)])
 print(Counter((len(o[1]),o[2][2:]) for o in obs.values() if isinstance(o,tuple)))
