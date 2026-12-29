from itertools import product
def run(q,power):
    # cells: b, target c, scratch: s (copy of b), w_2..w_power ; state x's and p's. scratch x known 0, all p arbitrary (sampled fully for q=2, for q=3 all b,c,pb,pc and 3 scratch-p patterns)
    n=2+1+max(0,power-2); bad=0;react=0;tot=0
    for b,c,pb,pc in product(range(q),repeat=4):
        for sp in (product(range(q),repeat=n-2) if q==2 else [(0,)*(n-2),(1,2,1,2)[:n-2],(2,2,1,0)[:n-2]]):
            x=[b,c]+[0]*(n-2);p=[pb,pc]+list(sp)
            def kap(i,j,e): x[j]=(x[j]+e*x[i])%q;p[i]=(p[i]-e*p[j])%q
            def prod(i,j,k,e): x[k]=(x[k]+e*x[i]*x[j])%q;p[i]=(p[i]-e*x[j]*p[k])%q;p[j]=(p[j]-e*x[i]*p[k])%q
            kap(0,2,1); chain=[];cur=2
            for r in range(2,power): prod(0,cur,r+1,1);chain.append((cur,r+1));cur=r+1
            if power>=2: prod(0,cur,1,1)
            else: kap(0,1,1)
            for a,d in reversed(chain): prod(0,a,d,-1)
            kap(0,2,-1)
            tot+=1; bad+= x!=[b,(c+b**power)%q]+[0]*(n-2); react+= p[0]!=pb
    return tot,bad,react
for q in(2,3): print("N2 q=%d power q: (states, wrong value, reaction on p_b)"%q,run(q,q)," control power q+1:",run(q,q+1)," control power 1:",run(q,1))
