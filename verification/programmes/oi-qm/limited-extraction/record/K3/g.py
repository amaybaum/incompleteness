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
# exact restoration: two crosswise chains of 3 (2+2 steps late), one pair along the lane (4 places ahead at v=1)
def run(x,read,inl=True,v=1):
    p=[((x,0),(v,0)),((120,-(120-x)//v),(0,1)),((125,-(120-x)//v),(0,1))];b=[(1,2,0)]
    if read:
        k=len(p);p+=[((0,5*i),O) for i in range(3)]+[((42,5*i),O) for i in range(3)]+[((50,0),O),((55,0),O)]
        b+=[(k,k+1,1),(k+1,k+2,1),(k+3,k+4,1),(k+4,k+5,1)]+([(k+6,k+7,0)] if inl else [])
        p+=[((1,10),O),((1,11),O),((42+v,0),O)]+([((55+v,0),O)] if inl else [])+[((1,-20),(0,1))]
    s=W(p,b);fz=None
    for t in range((120-x)//v+20):
        s.step()
        if t==(110-x)//v: fz=((x+v*(t+1),0),(v,0)) in [(tuple(q),tuple(s.w(i))) for i,q in enumerate(s.z)]
    return "chain1",(s.z[3:6],s.w(3)) if read else None,"on free track",fz,"later body",s.w(1),s.w(2),s.z[1]
print("CONTROL no in-lane pair",run(-18,1,False))
for x in(-18,-36):
    print(x,"free",run(x,0));print(x,"read",run(x,1))
