import csv,re
D='A3/'
t=open(D+'Graph.lean').read()
num={n:int(i) for i,n in re.findall(r'(\d+)=(\w+)',t.split('-/')[0])}
rows=list(csv.DictReader(open(D+'graph.csv')))
layers=[];[layers.append(r['layer']) for r in rows if r['layer'] not in layers]
print(layers,len(rows))
cum=set()
G={g:set(eval(re.search(r'def %s : List Edge := (\[.*?\])\n'%g,t).group(1))) for g in('papers','sizes','combined')}
by={l:{(num[r['from']],num[r['to']]) for r in rows if r['layer']==l} for l in layers}
for g in G:
  for k in range(1,1<<len(layers)):
    u=set().union(*[by[l] for i,l in enumerate(layers) if k>>i&1])
    if u==G[g]: print(g,len(G[g]),'=',[l for i,l in enumerate(layers) if k>>i&1])
nodes=[r['node'] for r in csv.DictReader(open(D+'nodes.csv'))]
print('nodes same order:',[num[n] for n in nodes]==list(range(len(nodes))),len(nodes))
def cyc(E):
  E=set(E)
  while 1:
    a={x for x,_ in E};b={y for _,y in E};F={e for e in E if e[0] in b and e[1] in a}
    if F==E:return bool(E)
    E=F
V=range(len(nodes)); C=G['combined']; w=lambda X:[e for e in C if e[0] not in X and e[1] not in X]
inv={v:k for k,v in num.items()}
print('papers loop',cyc(G['papers']),'pairs that cut combined:',[(inv[a],inv[b]) for a in V for b in V if a<b and not cyc(w({a,b}))],'singles',[v for v in V if not cyc(w({v}))])

ed=lambda *l:set().union(*[by[x] for x in l])
path=[39,40,21,22,29,31,42,46,47,39]
for a,b in zip(path,path[1:]): print(inv[a],'->',inv[b],[l for l in layers if (a,b) in by[l]])
print('papers+reading loop',cyc(ed('papers',layers[3])),'papers+combined without reading: loop',cyc(ed('papers','combined')),'reading edges',[(inv[a],inv[b]) for a,b in by[layers[3]]])
A=ed(*layers); r=lambda X:[e for e in A if e[0] not in X and e[1] not in X]
print('ALL layers: {EFE,G} cuts',not cyc(r({46,10})),'smallest pairs',[(inv[a],inv[b]) for a in V for b in V if a<b and not cyc(r({a,b}))])
import itertools
print('ALL layers: triples',[tuple(inv[i] for i in t) for t in itertools.combinations(sorted({x for e in A for x in e}),3) if not cyc(r(set(t)))][:12] if not any(not cyc(r({a,b})) for a in V for b in V) else '')
