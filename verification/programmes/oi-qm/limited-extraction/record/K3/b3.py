exec(open('m1.py').read().split('if __name__')[0])
ok=0;names={};late=set()
for v in(1,2,3):
    for x in range(-30,0):
        p=[];b=[];ch=[]
        for k in range(6):
            ch.append(len(p));p+=[((7*k,5*i),O) for i in range(7-k)];b+=[(ch[k]+i,ch[k]+i+1,1) for i in range(6-k)]
        n0=[p[i][0][0] for i in ch];p+=[((7*k+u,5*(6-k)),O) for k in range(6) for u in(1,2,3)]+[((x,0),(v,0))]
        s=W(p,b);T=100;e=s.E4();fl=sum(s.step() for _ in range(T))
        mv=[(k,s.z[i][0]-n0[k]) for k,i in enumerate(ch) if s.z[i][0]!=n0[k]]
        run=[(s.z[i],s.w(i)) for i in range(len(p)) if s.w(i)!=[0,0]]
        good=len(mv)==1 and mv[0][1]==v and len(run)==1 and run[0][1]==[v,0] and fl==0 and s.E4()==e and run[0][0][1]==5*(6-mv[0][0])
        if good: ok+=1;k=mv[0][0];lag=(x+v*T-run[0][0][0])/v;late.add((k,lag));names.setdefault((k,v),set()).add(x%v)
print("B3 cases right",ok,"of 90; lateness by chain",sorted(late));print("place mod v named uniquely:",all(len(q)==1 for q in names.values()),len(names))
