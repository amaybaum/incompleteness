from probe import *
T=100
G=hist([],[],T+40)
# ideal periodic source: G hat(t mod 3, z) from late times
def Gh(t,z,_c={}):
    k=(t%3,z)
    if k not in _c:
        s=90+ (t%3); _c[k]=G[s][c+z] if abs(z)<80 else None
    return _c[k]
print([''.join('.#'[Gh(t,z)] for z in range(-12,13)) for t in range(3)])
for z0 in (31,33,35,37):
    H=hist([z0],[],T)
    print('z0',z0)
    for t in range(0,70):
        # inside cone: |z|<=t-3
        rng=range(-t+3 if t>z0//2+3 else -t-1,t-2)
        a=[z for z in range(-t+2,t-1) if H[t][c+z]!=Gh(t,z)]
        b=[z for z in range(-t+6,t-6) if H[t][c+z]!=Gh(t,z+1)]
        if a and b: print(t,'first old-mismatch',min(a),max(a),'new mismatch from',min(b),'| t-z:',t-max(a),t-min(b), ''.join('.#'[H[t][c+z]] for z in range(max(a)-8,max(a)+9)))
