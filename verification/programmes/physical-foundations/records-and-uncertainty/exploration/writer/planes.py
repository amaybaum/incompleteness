from itertools import permutations
from collections import Counter,deque
from explore import image
def plus(a,b):return frozenset((0,a,b,a^b))
def cols(A):return tuple((A[0] if v&1 else 0)^(A[1] if v&2 else 0)^(A[2] if v&4 else 0)^(A[3] if v&8 else 0) for v in range(16))
def q(v):return (v&1)&(v>>2&1) ^ ((v>>1)&(v>>3)&1)
def sym(M):return all((q(M[x]^M[y])^q(M[x])^q(M[y]))==(q(x^y)^q(x)^q(y)) for x,y in [(1,2),(1,4),(1,8),(2,4),(2,8),(4,8)])
S=plus(4,8)
dead=[plus(1,4),plus(2,8)]
allp=set(plus(i,j) for i in range(1,16) for j in range(1,i))
base={m:tuple(image(i,m,0) for i in range(16)) for m in 'HJCD'}
def apply(p,m):return frozenset(m[i] for i in p)
def reach(start,maps):
 a={start:''};todo=deque([start])
 while todo:
  p=todo.popleft()
  for name,m in maps.items():
   r=apply(p,m)
   if r not in a:a[r]=a[p]+name; todo.append(r)
 return a
if __name__=='__main__':
 o=reach(S,base);print('orbit',len(o),o)
 seen=set();print('base orbits')
 for p in allp:
  if p in seen:continue
  r=reach(p,base);seen.update(r);print(len(r),sum(q(v) for v in p),bool(set(dead)&r.keys()))
 c=Counter();bad=[]
 for A in permutations(range(1,16),4):
  M=cols(A)
  if len(set(M))<16:continue
  orbit=reach(S,dict(base,U=M));h=min([len(orbit[v]) for v in dead if v in orbit] or [99])
  c[sym(M),h,len(orbit)]+=1
  if h==99 and not sym(M):bad.append(A)
 print(c,len(bad),bad[:3])
