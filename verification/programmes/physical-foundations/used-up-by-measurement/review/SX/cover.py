# do all survivors of the line's first family (case HK) obey the full condition Ok of OneBit.lean? then all are silent for any number of carriers
import sys
def cols(k): return [tuple(k>>(4*b+c)&1 for b in range(4)) for c in range(4)]
Z0=(0,0,0,0); E=[tuple(int(i==b) for i in range(4)) for b in range(4)]
def ok(a,b): return a==Z0 or b==Z0 or (a,b) in ((E[0],E[1]),(E[1],E[0]),(E[2],E[3]),(E[3],E[2]))
S={k for k in range(65536) if (c:=cols(k)) and ok(c[0],c[1]) and ok(c[2],c[3])}
for f in sys.argv[1:]:
    T={int(l.split()[0]) for l in open(f)}; print(f.split('/')[-1],'survivors',len(T),'obey Ok',len(T&S),'; laws that obey Ok but are no survivors',len(S-T))
