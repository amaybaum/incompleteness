import sys;sys.path.insert(0,'my2')
from w import *;import pickle,random,collections
G,stand=pickle.load(open('my2/g.pkl','rb'))
f=lambda k:tuple({(x,y):a for x,y,a in part} for part in k)
g0=f(G[(8,8,(2,2))][0]);s=g0
for t in range(1,9):
    s=step(s)
    if t==4:print('after 4 ticks: shifted NEGATIVE',s==neg(shift(g0,(1,1))),'same sign',s==shift(g0,(1,1)))
GL={}
for k,v in G.items():
    for q in v:GL[q]=k[2]
def cluster(st):
    pts=set(st[0])|set(st[1]);out=[]
    while pts:
        q=[pts.pop()];c=set(q)
        while q:
            x,y=q.pop()
            for p in [p for p in pts if max(abs(p[0]-x),abs(p[1]-y))<=2]:pts.remove(p);c.add(p);q.append(p)
        out.append(tuple({k:a for k,a in z.items() if k in c} for z in st))
    return out
cyc=lambda o,T:[(lambda z:z)(o)]+[None]*0
def orbit(o):
    r=set();z=o
    while norm(z)[1] not in r:r.add(norm(z)[1]);z=step(z)
    return r
one=({(0,0):1},{});pair=({(0,0):1},{(1,0):1})
def outcome(s,orb,T=400):
    # run until objects + gliders only, well separated and gliders receding
    for t in range(T):
        s=step(s)
        if t%8==7:
            C=cluster(s);ob=[c for c in C if norm(c)[1] in orb];gl=[c for c in C if norm(c)[1] in GL]
            if len(ob)+len(gl)==len(C) and len(ob)==1:
                o=norm(ob[0])[0];far=True
                for c in gl:
                    p,q=norm(c);d=GL[q];far&=(p[0]-o[0])*d[0]+(p[1]-o[1])*d[1]>0 and max(abs(p[0]-o[0]),abs(p[1]-o[1]))>8
                if far:return t+1,len(gl),(o,norm(ob[0])[1]),s,[GL[norm(c)[1]] for c in gl]
            if max(len(s[0]),len(s[1]))>400:return t+1,'big',None,s,None
    return T,'none',None,s,None
if __name__=='__main__':
  for name,o in(('single',one),('pair',pair)):
    orb=orbit(o);res=collections.Counter();shiftc=collections.Counter();ref=collections.Counter();mx=0;phase=collections.Counter();inter=0
    for d in((2,2),(2,-2),(-2,2),(-2,-2)):
        for q in G[(8,8,d)]:
            for b in range(-9,10):
                p=(-10*d[0]//2+b,-10*d[1]//2) 
                g=shift(f(q),p);s=add(o,g)
                free_o=o;free_g=g;z=s;hit=False
                for t in range(80):
                    z=step(z);free_o=step(free_o);free_g=step(free_g)
                    if z!=add(free_o,free_g):hit=True;break
                if not hit:res['no contact']+=1;continue
                inter+=1;t,n,ob,s2,dirs=outcome(s,orb);res[n]+=1;mx=max(mx,t)
                if ob:shiftc[(ob[0][0]-norm(o)[0][0],ob[0][1]-norm(o)[0][1])]+=1;ref['same dir' if dirs==[d] else 'reversed' if dirs==[(-d[0],-d[1])] else 'turned']+=1
    print(name,'E',E(o),'contact cases',inter,'outcomes (number of carriers leaving)',dict(res),'object shift',dict(shiftc),'exit',dict(ref),'longest',mx,flush=True)
