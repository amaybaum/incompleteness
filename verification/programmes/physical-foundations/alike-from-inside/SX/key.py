# Recoil held jointly: X1 shows Z2&Z3 xor a key w kept by body 2. Questions: body 2 is asked X, or Z together with w.
from itertools import product
W=[dict(Z1=a,Z2=b,Z3=c,w=k,X1=(b&c)^k,X2=a&c,X3=a&b) for a,b,c,k in product((0,1),repeat=4)]
asks={1:[('X1',),('Z1',)],2:[('X2',),('Z2','w')],3:[('X3',),('Z3',)]}
def exposed(asks):
    out=[]
    for i in (1,2,3):
        o=[j for j in (1,2,3) if j!=i]
        for p in product(*(asks[j] for j in o)):
            g={}
            for c in W: g.setdefault(tuple(c[q] for s in p for q in s),[]).append(c)
            for r,l in g.items():
                if len({c[f'Z{i}'] for c in l})==1 and len({c[f'X{i}'] for c in l})==1: out.append((i,p,r))
    return out
print("recoil readable from X1 and (Z2,w) together:",all(c['X1']^c['w']==c['Z2']&c['Z3'] for c in W))
print("key read only with Z: exposed records",len(exposed(asks)))
asks[2].append(('X2','w')); e=exposed(asks); print("key readable with X as well: exposed records",len(e),", first:",e[0] if e else None)
# Toy Toffoli that acts on the Z bits only, used as a switch: turn body 3, z3 += z1 z2, turn back. Blanks: x = 0.
def toy(z1,z2,z3):
    z,x=[z1,z2,z3],[0,0,0]; z[2],x[2]=x[2],z[2]; z[2]^=z[0]&z[1]; z[2],x[2]=x[2],z[2]
    return dict(Z1=z[0],Z2=z[1],Z3=z[2],X1=x[0],X2=x[1],X3=x[2])
W=[toy(*t) for t in product((0,1),repeat=3)]
asks={i:[(f'X{i}',),(f'Z{i}',)] for i in (1,2,3)}
print("toy Toffoli as switch: X3=Z1&Z2",all(c['X3']==c['Z1']&c['Z2'] for c in W),"; X2=Z1&Z3",all(c['X2']==c['Z1']&c['Z3'] for c in W),"; X1=Z2&Z3",all(c['X1']==c['Z2']&c['Z3'] for c in W),"; X1 and X2 ever minus",any(c['X1']|c['X2'] for c in W))
e=exposed(asks); print("   exposed records",len(e),"; one of them:",next(r for r in e if r[0]==2 and r[1][1]==('X3',)))
