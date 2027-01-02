"""The same contacts, but with roles: only ball 0 (bodies) is ever read, the others only serve as devices. Is a dangerous combination still shown?"""
from orbit import *
from collections import Counter
def orb(im,n,nb):
    T=[table(g,n) for g in gates(im,n) if g[0]<nb<=g[1]]
    seen={1<<(4*b+i) for b in range(n) for i in range(3)}; todo=list(seen)
    while todo:
        F=todo.pop()
        for t in T:
            x=t(F)
            if x not in seen: seen.add(x); todo.append(x)
    return seen
if __name__=="__main__":
    for qt in(0,1):
        ok,S=extensions(qt)
        for n,nb in((2,1),(3,1),(3,2),(4,1),(4,2)):
            c=Counter(); G=[]
            for im in S:
                o=orb(im,n,nb); b=sum(bad(F,n) for F in o); c[len(o),b]+=1
                if not b: G.append(im)
            print("Q(t)",qt,nb,"bodies",n-nb,"devices:",dict(c),"safe:",len(G),flush=True); S=G
            if not S: break
