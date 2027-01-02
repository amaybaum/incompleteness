import re,random,itertools
src=open('m1.py').read().split('if __name__')[0]
# split step into C, B(order), H so that the inverse can be formed
src=src.replace("def step(s):","def step(s,do='CBH',rev=False,ctl=False):").replace("        for q in m.values():\n            if len(q)==2","        for q in (m.values() if 'C' in do else []):\n            if len(q)==2")
src=src.replace("for t,a,b,i,j in sorted(cl):","for t,a,b,i,j in (sorted(cl,reverse=rev) if 'B' in do else []):").replace("        F=s.F()\n        for i in range(n):\n            z=s.z[i];","        F=s.F()\n        for i in (range(n) if 'H' in do else []):\n            z=s.z[i];")
src=src.replace("h2) is None","h2) is None or ctl and 0==0 and g*Q!=0 and OK(ctl)") if 0 else src
exec(src)
def back(s):
    # undo H: y_old=2z-z'+F(z), z=y_now
    n=len(s.z);zn=s.z;s.z=[q[:] for q in s.y];F=s.F();s.y=[[2*s.z[i][d]-zn[i][d]+F[i][d] for d in(0,1)] for i in range(n)]
    s.step('B',True);s.step('C')
key=lambda s:(tuple(map(tuple,s.z)),tuple(map(tuple,s.y)),tuple(s.h),tuple(s.f),tuple(s.b),tuple(s.t))
def later(read,shift,v=1,x=-18):
    X=60
    t0=(X-x)//v
    p=[((x,0),(v,0)),((X,-t0-shift),(0,1)),((X+5,-t0-shift),(0,1))];b=[(1,2,0)]
    if read:
        p+=[((0,0),O),((0,5),O),((42,0),O),((42,5),O)]+[((u,5+k),O) for u in(1,2,3) for k in(0,1)]+[((42+u,0),O) for u in(1,2,3)]+[((u,-t),(0,1)) for u,t in((1,20),(2,11),(3,8))];b+=[(3,4,1),(5,6,1)]
    s=W(p,b)
    for _ in range(t0+20): s.step()
    return s.w(1),s.w(2),s.z[1]
for v,x in((1,-18),(2,-36),(3,-18)): print("v",v,"x",x,"free",later(0,0,v,x),"| after reading",later(1,0,v,x),"| after reading, body also 2 late",later(1,2,v,x))
