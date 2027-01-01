"""Independent expansion over the four two-use paths at quadrature.
Only integer amplitudes and rational probabilities are used."""
from fractions import Fraction as F
from itertools import product
import json


def check():
    eta = F(4, 5)
    # Both arms open at phase 1, relative sign sigma.
    origin = [eta*F((5+sigma*3)**2 + 16, 100) for sigma in (1, -1)]
    assert origin == [F(16,25), F(4,25)]
    # After a missed detection in the doubled-arm case, public timeout
    # carries no sign. If a hidden port is restored, its Y-sort weights do.
    dump = [(1-eta)*F((5+sigma*4)**2+3**2,200) for sigma in (1,-1)]
    assert dump == [F(9,100),F(1,100)] and sum(dump) == F(1,10)
    # Two photons, unreset. Phases are i and h*i. For an observed pair
    # of signs x,y, multiply by 100 to clear the amplitude denominator.
    # Paths 00,10,01,11 give e0, i*x*R e0, i*h*y*R e0, -h*x*y*R² e0.
    out = {}
    for h in (1,-1):
        rows={}
        for x,y in product((1,-1),repeat=2):
            a,b = 25 + 7*h*x*y, 15*(x+h*y)
            c,d = -24*h*x*y, 20*(x+h*y)
            p = eta**2*F(a*a+b*b+c*c+d*d,10000)
            px = eta**2*F((a+c)**2+(b+d)**2,20000)
            assert p == (F(164,625) if h*x*y==1 else F(36,625))
            if (x,y,h)==(1,-1,1):
                assert px==F(882,15625) and px/p==F(49,50)
            rows[x,y]=p
        for k in (1,-1):
            rows[k,0]=rows[0,k]=eta*(1-eta)/2
        rows[0,0]=(1-eta)**2
        assert sum(rows.values()) == 1
        assert all(sum(rows[x,y] for y in (-1,0,1)) == (eta/2 if x else 1-eta)
                   for x in (-1,0,1))
        same=rows[1,1]+rows[-1,-1]
        assert same/eta**2==(F(41,50) if h==1 else F(9,50))
        out[str(h)]={'same_both_incident':str(same),
                     'same_given_two_clicks':str(same/eta**2)}
    return dict(reuse=out, reset_incident_same=str(eta**2/2),
                signed_origin=list(map(str,origin)),dump_plus_Yplus=list(map(str,dump)))


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Assertions required.")
    print(json.dumps(check(),sort_keys=True,indent=2))
