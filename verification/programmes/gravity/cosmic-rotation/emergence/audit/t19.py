from core import *
C=np.array([2,1,1,0]); F=lambda v:(2*v-(v%4)+8*C[v%4])%48
# known analyser phase T0, source launched at 0; reader sees clicks on ticks -a..b-1 of one colour
def ok(a,b):
    t=np.arange(-a,b)
    H=lambda s,T,T0:((F(t-T0)+np.where((t-T>=0)&(t-T<48),-(t-T)-8*s,0))%48<24)
    for T0 in range(24):
        for s in(1,4):
            g=False
            for p in(0,1):
                m=(t%2)==p; x=H(s,0,T0)[m]
                if not any((H(s2,T,T0)[m]==x).all() for s2 in(0,2) for T in range(-a-49,b+1)): g=True;break
            if not g: return False
    return True
for a in (0,2,4,8,16): print(a,[b for b in range(1,49) if ok(a,b)][:1])
