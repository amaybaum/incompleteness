"""Does the test (a) to (e) of #2125 without (f) let a mere coin toss through? Many pairs with S = 4. The first comparison of two halves adds a fresh
hidden digit to the digit of the other kind of the second half and marks the two; a marked pair of halves isn't changed again by comparing."""
import itertools
from collections import Counter
KIND={'XX':0,'PP':1}
def world(plan,s,t,l1,l2,h):
    d=[[l1,l1^s],[l2,l2^t]]; mark=0; out=[]
    for act in plan:
        k=KIND[act]; out.append(d[0][k]^d[1][k])
        if not mark: d[1][1-k]^=h; mark=1
    return tuple(out),d
ok=dict(a=True,b=True,c=True,silent=True,both_true_always=True,f=True)
for n in range(1,6):
    for plan in itertools.product(KIND,repeat=n):
        ref=None
        for s,t in itertools.product((0,1),repeat=2):
            C=Counter()
            for l1,l2,h in itertools.product((0,1),repeat=3):
                o,d=world(plan,s,t,l1,l2,h); C[o]+=1; T={'XX':l1^l2,'PP':l1^s^l2^t}
                if n==1 and o[0]!=T[plan[0]]: ok['a']=False
                seen={}
                for a,b in zip(plan,o):
                    if seen.setdefault(a,b)!=b: ok['b']=False
                for a,b in seen.items():
                    if d[0][KIND[a]]^d[1][KIND[a]]!=b: ok['c']=False
                if len(seen)==2 and any(seen[a]!=T[a] for a in seen): ok['both_true_always']=False
                if len(seen)==2 and o[plan.index('PP')]^l1^l2^s^t: ok['f']=False
            ref=ref or C
            if C!=ref: ok['silent']=False
print('S = 4 in every pair; checked: all plans of up to 5 comparisons, all starts'); print(ok)
