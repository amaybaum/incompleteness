import sys,copy,time;sys.path.insert(0,'../D12');sys.dont_write_bytecode=True
import io,contextlib
src=open('../D12/run2.py').read();src=src[:src.index("import g as gg")];exec(src) # their helper functions only
V=['A','B','o','r0','b1','b2','ra','u1','u2'];tau=Q(1,4)
def comb(w):return sorted(tuple(sorted(F['v'])) for F in w.F.values())
w=build();relax(w,[]);hist=[copy.deepcopy(w)];caps=[]
for t in range(60):
    n=tick(w,tau,V,[]);caps.append(n);hist.append(copy.deepcopy(w))
print("flips per tick",caps)
# undo with the rule itself, no list
ok=[]
for t in range(1,len(hist)):
    z=copy.deepcopy(hist[t]);tick(z,-tau,V,[]);ok.append(comb(z)==comb(hist[t-1]))
print("backwards without list: restored",sum(ok),"of",len(ok),"failed at ticks",[t+1 for t,o in enumerate(ok) if not o],flush=True)

# many-to-one: flip one side of a relaxed state, then one tick
raise_after=0;base=hist[3];r1=copy.deepcopy(base);tick(r1,tau,V,[]);same_n=0;tot=0
for f in sorted(base.F):
    for i in range(3):
        F=base.F[f]
        if F['n'][i] is None or F['n'][i][0]<=f:continue
        g,j=F['n'][i]
        if F['v'][(i+2)%3]==base.F[g]['v'][(j+2)%3]:continue
        z=copy.deepcopy(base);flip(z,f,i);tot+=1
        if comb(z)==comb(base) or not check(z)[0]:continue
        n=tick(z,tau,V,[]);same_n+=comb(z)==comb(r1);print("start differs by diagonal",(f,i),"spacelike",check(z)[1] if False else "","flips",n,"after one tick same triangles:",comb(z)==comb(r1))
