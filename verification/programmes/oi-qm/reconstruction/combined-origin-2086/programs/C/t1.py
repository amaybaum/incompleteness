from cross import *
loc=list(product((0,1),repeat=5)); im={collide(c) for c in loc}; print("local map one-to-one:",len(im)==32)
V=lambda c:(c[1],c[0],c[3],c[2],c[4])
print("time-reversal VCVC=1:",all(V(collide(V(collide(c))))==c for c in loc))
print("degree>1 (superposition fails):",any(tuple(x^y^z^w for x,y,z,w in zip(collide(a),collide(b),collide(tuple(i^j for i,j in zip(a,b))),collide((0,)*5)))!=(0,)*5 for a in loc for b in loc))
B=list(product((0,1),repeat=3))
for D_ in (2,3,4,5,7): print("D",D_,"single run all 8:",sum(good([x],1,D_) for x in B))
for P in range(1,24):
    ok=0
    for x in product(B,repeat=2): 
        try: g=good(list(x),P)
        except AssertionError: g=False
        if not g: break
        ok+=1
    print("P",P,"pairs ok before first failure",ok)
