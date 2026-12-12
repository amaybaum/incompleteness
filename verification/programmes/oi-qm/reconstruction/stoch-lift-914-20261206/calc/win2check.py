# Exact check of the depth-2 window on 2Z^3: G_2 = F2[z^{+-2}]-span of u(0), u(-1), u(-2) labels.
# Claim [W]: A^t e1 in G_2  iff  t even or t = -1, because A^t e1 = (Q_t, Q_{t-1}),
# Q_even in F2[p^2] (inside F2[z^{+-2}]), Q_odd in p F2[p^2], and G_2 = R' x (R' + pR').
from window import Qall, split
def inG2(t):
    a,b=Qall(t),Qall(t-1)
    al,be=split(a)          # first slot must lie in R': no p-odd part
    return be==0
T=[t for t in range(-200,201) if inG2(t)]
assert T==[t for t in range(-200,201) if t%2==0 or t==-1]
print("depth-2 window time set on [-200,200]: even t and t=-1 (matches the parity argument)")
