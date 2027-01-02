"""Finite pilot wave: are the three even mixtures alike for EVERY plan of contacts, of any length? Records: the pointers present at the end."""
from pilot import *
memo={}
def act(a,w):
    if (a,w) not in memo: memo[a,w]=acts[a](w)
    return memo[a,w]
W={}
def wt(w):
    if w not in W: W[w]=weights(w)
    return W[w]
s=tuple((start(c),start(c+3)) for c in range(3)); seen={s}; todo=[s]; bad=0
while todo:
    x=todo.pop(); t=[{z:wt(u)[z]+wt(v)[z] for z in wt(u)} for u,v in x]; bad+=not(t[0]==t[1]==t[2])
    for a in acts:
        y=tuple((act(a,u),act(a,v)) for u,v in x)
        if y not in seen: seen.add(y); todo.append(y)
print("situations reached by plans of any length:",len(seen),"; with different pointer chances for the three mixtures:",bad)
