from c1lib import *
# mover n2 along +z past a flipping cell at the origin: all offsets, phases; own dictionary program
A={(0,0,1):-2};B={(0,0,0):-1,(0,0,2):1};seen={}
for ph in range(10):
    if ph: A,B=step(A,B)
    for ox in range(0,4):
        for oy in range(0,ox+1):
            for z0 in(-9,-10):
                for f in range(4):
                    ta,tb=[({(0,0,0):1},{}),({},{(0,0,0):1}),({(0,0,0):-1},{}),({},{(0,0,0):-1})][f]
                    a=mv(A,(ox,oy,z0));b=mv(B,(ox,oy,z0)); fa,fb=dict(a),dict(b); a.update(ta);b.update(tb);hot=False
                    for t in range(100):
                        a,b=step(a,b);fa,fb=step(fa,fb)
                        if len(a)>40: hot=True;break
                    k='hot'
                    if not hot:
                        ra={p:v for p,v in a.items() if fa.get(p)!=v};rb={p:v for p,v in b.items() if fb.get(p)!=v}; sh=all(a.get(p)==v for p,v in fa.items()) and all(b.get(p)==v for p,v in fb.items())
                        k=('mover exactly on its free path; ' if sh else 'mover changed; ')+'rest at '+str(sorted(set(ra)|set(rb))[:4])
                    seen.setdefault((ox,oy,k),[0,(ph,z0,f)])[0]+=1
for k,v in sorted(seen.items(),key=str): print(k,v)
