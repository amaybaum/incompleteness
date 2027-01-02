from sp import *
p={(0,0,0),(0,1,1)};c={(0,0,1)}
H=[]
for t in range(0,140): H.append({(y,z) for x,y,z in c}); p,c=step(p,c)
# core periodicity 
for P in range(2,40):
    for s in range(-6,7):
        ok=all(((0,z) in H[t])==((0,z+s) in H[t+P]) and ((1,z) in H[t])==((1,z+s) in H[t+P]) for t in range(20,90) for z in range(-5,8)) 
        if ok: print('P',P,'shift',s)
for P in range(2,20):
    for r in range(-10,11):
        if all(((0,z) in H[t])==((1,r-z) in H[t+P]) and ((1,z) in H[t])==((0,r-z) in H[t+P]) for t in range(20,90) for z in range(-5,8)): print('glide P',P,'z->',r,'- z')
for y in (0,1):
    for c0 in range(-2,6):
        for sgn in (1,-1):
            # z=c0+sgn*k,k>=0 : depends on t-k?
            R={}
            good=True
            for t in range(30,130):
                for k in range(0,t-25):
                    v=(y,c0+sgn*k) in H[t]; g=R.setdefault((t-k)%6,v)
                    if g!=v: good=False
            if good: print('col',y,'from z=',c0,'dir',sgn,'residues (t-|z-c0|)%6:',[r for r in range(6) if R[r]])
# exact start of the train
for y in(0,1):
    print(y,'right front',[max(z for (a,z) in H[t] if a==y)-t for t in range(12,20)],'left',[min(z for (a,z) in H[t] if a==y)+t for t in range(12,20)])
for t in range(0,8): print(t+1,sorted(H[t]))
print([t for t in range(40) if (0,1) in H[t]]);print([t for t in range(40) if (1,1) in H[t]])
def F(t,y,z):
    if y==0: return (z==1 and t%2==0 and True) if z==1 else ((t-z)%6==5 and t>=z-1) if z>=2 else ((t+z)%6==5 and t+z>=5)
    return (z==1 and t%2==1) if z==1 else ((t-z)%6==2 and t>=z+2) if z>=2 else ((t+z)%6==2 and t+z>=2)
print(all((((y,z) in H[t])==F(t,y,z)) for t in range(100) for y in(0,1) for z in range(-110,112)))
