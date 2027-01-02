# shared definitions, cut from switch.py
from fractions import Fraction as F
par=[bin(i).count('1')&1 for i in range(64)]
br=lambda a,b:par[(a&7)&(b>>3)]^par[(b&7)&(a>>3)]
def g(z): u,v,w=z&1,z>>1&1,z>>2&1; return v&w|(u&w)<<1|(u&v)<<2
def noise(V): return [(1+V[0]*(-1)**(e&1))*(1+V[1]*(-1)**(e>>1&1))*(1+V[2]*(-1)**(e>>2&1))/8 for e in range(8)]
