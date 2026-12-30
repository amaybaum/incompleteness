import json,sys
d=json.load(open(sys.argv[1])); print(*d['a'],d['T'],d['n'],sys.argv[2]); f=lambda c:print(len(c),*[v for p in c for v in p]); f(d['incoming']); [f(w) for w in d['words']]
