from field import *
import field as F
from two import TA,TB,TU
def g(cu,cd,d):
    H=field(cu,cd,d,range(-15,16),160)
    if H is None: return 'N'
    try: return bad(H,25)
    except KeyError: return 'K'
al=[3*k for k in range(-50,50)]
for un,u in TU.items():
  F.T=u
  for dn,d in(('A',TA),('B',TB)):
    print(un,dn,'up dense',g(al,[],d),'dn dense',g([],al,d),'every 6',g(al[::2],[],d),g([],al[::2],d),'9',g(al[::3],[],d),g([],al[::3],d),'one-one',[g([0],[3*k],d) for k in range(-6,7)])
