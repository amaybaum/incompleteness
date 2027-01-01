"""Small exploratory controls of single-slot transfer, three through six sites.
Masks 1,2 are the input pair and 4,8,... are independent nuisance directions.
Codes 0,1,2 fix current, previous or equality. Off-site spans use all exterior
positions. Report only the first hit per category through 2*n+1 ticks.
Order: X current span, Y current span, both at separate cuts, both with
full pairs at one cut, direct opposite slots, then direct X after Y span.
Bounds here are exploratory and are not used for impossibility claims.
"""
from itertools import product
def span(rows):
    S={0}
    for x in rows:
        S|={a^x for a in S}
    return S
def run(n):
    found=[None]*6
    for z in product(range(3),repeat=n-1):
        # orientations 0=q known,1=p known,2=q=p
        p=[2]+[(4<<i) if o!=1 else 0 for i,o in enumerate(z)]
        q=[1]+[(4<<i) if o!=0 else 0 for i,o in enumerate(z)]
        prior={}
        for t in range(1,2*n+2):
            p,q=q,[p[i]^q[(i+1)%n]^q[i-1] for i in range(n)]
            S=span(p[1:]+q[1:]);sq=span(q[1:])
            for i,a in enumerate((1,2)):
                if a in sq and not found[i]: found[i]=(z,t,p,q)
                if a in sq and 3-a in prior and not found[2]: found[2]=(z,prior[3-a],t,p,q)
                if a in sq: prior[a]=t
                if 1 in S and 2 in S and not found[3]:found[3]=(z,t,p,q)
                if a in q[1:] and 3-a in p[1:] and not found[4]:found[4]=(z,t,p,q)
                if 1 in q[1:] and 2 in prior and not found[5]: found[5]=(z,prior[2],t,p,q)
    return found
for n in (3,4,5,6):print(n,run(n))
