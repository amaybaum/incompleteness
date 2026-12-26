"""First-author replay, with occurrence and declared-output checks."""
import subprocess,sys
from pathlib import Path
from itertools import product
from assay import start,source,weight,trace,O,X,mul,state
from fractions import Fraction as F
from receiver import channel,diagonal,pair,companion,eq

for file in ['assay','receiver','controls']:
    r=subprocess.run([sys.executable,'-B',file+'.py'],check=True,capture_output=True)
    print(file, 'exit zero, no historical log check')

for q in (2,3):
    patterns=[start(q,*k) for k in product(range(2),repeat=4)]
    for h in [None,0,1]:
        p=source(q,h)
        g=sum(weight(a,q,h) for a in patterns)
        formula=2*weight(patterns[0],q,h)*(1+p[-1]/p[0])**3
        assert g==formula
        for a in patterns:
            x=state(a,q)
            for sign in [-1,1]:
                assert x(mul(4*sign),3)==1
    C=channel(diagonal(q,'N1'))
    P=pair(q,C,0)
    Q=pair(q,C,1)
    assert companion(P,P,q)==companion(P,P.copy(),q)
    assert eq(P)!=eq(Q)
    assert eq(companion(P,P,q))!=eq(companion(Q,P,q))
    print('q',q,'all occurrence, intermediary and response checks passed')
