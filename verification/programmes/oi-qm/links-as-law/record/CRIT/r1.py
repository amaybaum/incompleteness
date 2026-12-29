import random, itertools
from w import *
random.seed(3)
# every contact on every picture reachable, 1-3 cells
for n in(1,2,3):
    seen={}; st=[W(n)]; bad=0; tot=0; dup={}
    ops=[('t',a) for a in range(n)]+[('f',a) for a in range(n)]+[('c',a,b) for a in range(n) for b in range(n) if a!=b]
    seen[st[0].key()]=1
    while st:
        w=st.pop(); V=w.vec(); k=min(V); dup[tuple(sorted((x,round((v/V[k]).real),round((v/V[k]).imag)) for x,v in V.items()))]=1
        for o in ops:
            y=w.cp(); y.x=list(random.choice(list(V))) ; T=[random.randint(0,1),0]
            if o[0]=='t': y.turn(o[1],T); U=qturn(V,o[1])
            elif o[0]=='f': y.phase(o[1]); U=qphase(V,o[1])
            else: y.pair(o[1],o[2]); U=qpair(V,o[1],o[2])
            tot+=1; Y=y.vec(); bad+=not(same(U,Y) and tuple(y.x) in Y)
            if y.key() not in seen: seen[y.key()]=1; y2=y.cp(); y2.x=[0]*n; st.append(y2)
    print('cells',n,'pictures',len(seen),'different quantum states',len(dup),'contacts checked',tot,'wrong',bad)
# random plans: shown digits over all coins against quantum chances
bad=0; N=150
for _ in range(N):
    n=random.choice((3,4,5)); pl=[]; t=0
    for _ in range(14):
        k=random.random()
        if k<.35 and t<7: pl.append(('t',random.randrange(n))); t+=1
        elif k<.5: pl.append(('f',random.randrange(n)))
        else: pl.append(('c',*random.sample(range(n),2)))
    V={(0,)*n:1.0}
    for o in pl: V=qturn(V,o[1]) if o[0]=='t' else qphase(V,o[1]) if o[0]=='f' else qpair(V,o[1],o[2])
    C={}
    for co in itertools.product((0,1),repeat=t):
        w=W(n); i=0
        for o in pl:
            if o[0]=='t': w.turn(o[1],[co[i],0]); i+=1
            elif o[0]=='f': w.phase(o[1])
            else: w.pair(o[1],o[2])
        C[tuple(w.x)]=C.get(tuple(w.x),0)+2**-t
    bad+=any(abs(C.get(x,0)-abs(V.get(x,0))**2)>1e-9 for x in set(C)|set(V))
print('random plans',N,'different from quantum',bad)
