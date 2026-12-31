# message in column (0,0); one flip in the neighbouring column (1,0) (same sublattice), every place near the message
from g2 import *
from collections import Counter,defaultdict
n=8;T=80
W=[b for b in itertools.product((0,1),repeat=n) if not any(b[i]&b[i+1] for i in range(n-1))]
cnt=Counter();seen=defaultdict(set);seen_in=defaultdict(set)
for b in W:
    chk=sum((j+1)*b[j] for j in range(n))%(n+1)
    P0,C0=place([((0,0),-2*j,1) for j in range(n) if b[j]])
    for col in((0,0),(1,0)):
      for z in range(-2*n-9,10):
        if (col[0]+z)%2: continue
        P,C=evolve(P0,C0,T,{0:[(*col,z)]})
        r=tuple(int((0,0,-2*j+T) in C) for j in range(-3,n+6))
        x=[0]*3+list(b)+[0]*6
        ins=any(x[:i]+[s]+x[i:-1]==list(r) for i in range(len(x)) for s in(0,1))
        big=len(C)>sum(b)+4
        if col==(0,0): cnt['own column','one insertion' if ins else 'other','grows' if big else 'free']+=1; seen_in[chk,r].add(b)
        else:
            cnt['beside','unchanged' if list(r)==x else 'one insertion' if ins else 'other','grows' if big else 'free']+=1; seen[chk,r].add(b)
print(len(W),'words');
for k,v in sorted(cnt.items()): print(k,v)
print('own column: outcomes shared by two words of equal checksum',sum(len(s)>1 for s in seen_in.values()))
bad=[(k,s) for k,s in seen.items() if len(s)>1]
print('beside: such outcomes',len(bad),bad[:2])
