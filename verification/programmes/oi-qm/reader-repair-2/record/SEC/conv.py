import json,sys
d=json.load(open(sys.argv[1])); f=open(sys.argv[2],'w'); A={c for c in map(tuple,d['CELL']) if all(c[i]<d['a'][i] for i in range(3))}
print('store in CELL',sorted(A),'list A',d['A']); p=lambda l:' '.join([str(len(l))]+[str(v) for c in l for v in c])
if d['A'] or d['B']:   # value A: the store's cells by list A
    d['CELL']=[c for c in d['CELL'] if tuple(c) not in A]+d['A']
print(*d['a'],d['o'],d['CR'][0],p(d['CELL']),p(d['B']),file=f)
