from lots import *
# control: note silent, kick by an even hidden digit s (sign on p-value 1 of B's half), as in CRIT section 1
for an,act in (('nothing',[]),('asks p',ask(0,1))):
    d=[]
    for s in (0,1):
        k=0
        for z,v in starts(P5,M):
            w=W(P5,z,v,M); w.do((3,)); r=w.z[3]
            if s: w.f=w.f.copy(); w.f[:,:,:,1]*=-1
            w.do((3,))
            for c in act: w.do(c)
            w.do((3,)); k+= w.z[3]!=r
        d.append(F(k,M))
    print('A',an,'notes differ, s=0:',d[0],'s=1:',d[1],'mean',sum(d)/2,' CRIT bound k(S-2)/8 =',F(24,29)/16)
