# two faults: first in round 1, second in round 3, design with R=4; box asked at the end of rounds 2 and 4 (and 3 only if second not yet)
import json,itertools,sys
d=json.load(open(sys.argv[1])); dim=d['a'];T=d['T'];o=d['o']; box=set(itertools.product(*map(range,dim)))
def step(s,t,lim):
    n={}
    for x,y,z in s:
        for q in((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)): n[q]=n.get(q,0)+1
    return frozenset(c for c in s^{c for c,k in n.items() if 2<=k<=4 and (sum(c)+t+o)%2} if sum(max(0,-c[i],c[i]-dim[i]+1) for i in range(3))<=lim)
def go(s,a,b):
    for t in range(a,b): s=step(s,t,4*T-t)
    return s
E=set(map(tuple,d['E'])); ok2=ok4=tot=0
for X in (d['A'],d['B']):
    X=set(map(tuple,X)); s0=frozenset(E|X)
    for t in range(T):
        st=go(s0,0,t)
        for c in box:
            if (sum(c)+t+o)%2: continue
            m=go(st^{c},t,2*T); ok2+=(m&box)==X; s=m
            for u in range(2*T,3*T):
                for e in box:
                    if (sum(e)+u+o)%2==0: tot+=1; ok4+=(go(s^{e},u,4*T)&box)==X
                s=step(s,u,4*T-u)
print('first fault repaired',ok2,'second repaired',ok4,'of',tot)
