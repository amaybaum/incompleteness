from itertools import product
F=lambda n:int(2<=n<=4)
print([o for o in range(6) if F(o)!=F(o+1)], all(F(n)==F(6-n) for n in range(7)))
ds=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
w={tuple(a+b for a,b in zip(p,q)) for p in ds for q in ds}-{(0,0,0)}
print(len(w))
# static sets of even cells in 3x3x3 box, all odd cells incl. outside checked
C=[c for c in product(range(3),repeat=3) if sum(c)%2==0]
bad=st=0
idx={c:i for i,c in enumerate(C)}
O={}
for c in C:
  for d in ds: O.setdefault(tuple(a+b for a,b in zip(c,d)),0); 
for y in O:
  O[y]=sum(1<<idx[c] for c in C if sum(abs(a-b) for a,b in zip(c,y))==1)
for S in range(1<<len(C)):
  k=[bin(S&m).count('1') for m in O.values()]
  if all(not F(n) for n in k):
    st+=1; bad+=max(k)>1
print(len(C),st,bad)
