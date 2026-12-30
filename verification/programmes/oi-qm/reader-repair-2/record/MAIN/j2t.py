import json,sys
d=json.load(open(sys.argv[1])); print(*d['a'],d['T'],d['o'],d['K'],*d['CR']); [print(len(c),*[v for p in c for v in p]) for c in(d['E'],d['A'],d['B'],d['CELL'])]
